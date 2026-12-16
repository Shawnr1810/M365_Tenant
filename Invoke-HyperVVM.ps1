<#
.SYNOPSIS
    Crée, ajuste, sauvegarde et restaure des machines virtuelles Hyper-V : serveurs et bureaux virtuels.

.DESCRIPTION
    Un seul script, quatre actions :

      New      Crée une ou plusieurs VM à partir d'un profil (Serveur ou Bureau).
               Tout reste modifiable par paramètre : vCPU, mémoire fixe ou dynamique (min, démarrage, max),
               taille du disque système, disques de données, commutateur, VLAN, ISO, Secure Boot, TPM.
               Un bureau virtuel peut démarrer sur un disque de différenciation (-ParentVhd) :
               une image de référence préparée avec sysprep, et un petit disque par utilisateur.

      Set      Augmente ou diminue les ressources d'une VM existante :
               vCPU, mémoire, taille d'un disque (agrandir ou réduire), ajout ou retrait de disque de données,
               ajout ou retrait de carte réseau, VLAN, démarrage automatique.
               Si un changement exige la VM éteinte (vCPU, mémoire fixe), le script l'arrête proprement
               seulement avec -AllowRestart, puis la redémarre.

      Backup   Exporte la VM à chaud vers un partage (Export-VM, cohérent grâce au point de contrôle
               de production), puis supprime les exports plus vieux que -RetentionDays.
               Option : lance aussi le job Veeam Backup & Replication qui protège la VM (-VeeamJob).

      Restore  Réimporte la VM depuis son dernier export (ou une date donnée) sous un nouveau nom,
               sans toucher à la VM d'origine. Avec -Replace, l'import se fait d'abord sous un nom temporaire,
               et l'ancienne VM n'est retirée qu'une fois l'import réussi.

    Chaque étape a son try/catch. Résultat à l'écran et dans C:\Temp\Logs\HyperV_<date>.csv.
    -WhatIf affiche ce qui serait fait sans rien modifier.

.PARAMETER Action
    New, Set, Backup ou Restore.

.PARAMETER Name
    Nom d'une ou plusieurs VM. Sans ce paramètre ni -CsvPath, le script les demande (séparées par des virgules).

.PARAMETER CsvPath
    Création en lot. Colonnes possibles (toutes facultatives sauf Name) :
    Name,Profil,CPU,MemoryGB,MinMemoryGB,MaxMemoryGB,DiskGB,DataDiskGB,Switch,VlanId,IsoPath,ParentVhd

.PARAMETER Profil
    Serveur : 2 vCPU, 4 Go fixes, disque de 80 Go, démarrage automatique, Secure Boot Windows.
    Bureau  : 2 vCPU, mémoire dynamique 2 à 8 Go, disque de 64 Go, TPM activé (Windows 11).
    Option -Linux : Secure Boot avec le modèle UEFI CA, pour les invités Linux.
    Chaque valeur du profil est remplacée par le paramètre correspondant s'il est fourni.

.EXAMPLE
    .\Invoke-HyperVVM.ps1 -Action New -Name SRV-APP01 -Profil Serveur -CPU 4 -MemoryGB 16 -DiskGB 120 -IsoPath D:\ISO\WS2025.iso -WhatIf

.EXAMPLE
    .\Invoke-HyperVVM.ps1 -Action New -Name VDI-01,VDI-02,VDI-03 -Profil Bureau -ParentVhd D:\Gold\Win11-Gold.vhdx

.EXAMPLE
    .\Invoke-HyperVVM.ps1 -Action Set -Name SRV-APP01 -CPU 8 -MemoryGB 32 -AllowRestart
    .\Invoke-HyperVVM.ps1 -Action Set -Name SRV-APP01 -DiskNumber 0 -DiskGB 200
    .\Invoke-HyperVVM.ps1 -Action Set -Name VDI-01 -MinMemoryGB 1 -MaxMemoryGB 4 -RemoveNetworkAdapter 'Carte 2'

.EXAMPLE
    .\Invoke-HyperVVM.ps1 -Action Backup -Name SRV-APP01,SRV-SQL01 -RetentionDays 14
    .\Invoke-HyperVVM.ps1 -Action Restore -Name SRV-APP01 -NewName SRV-APP01-TEST

.NOTES
    Prérequis : rôle Hyper-V et module Hyper-V, à lancer en administrateur sur l'hôte.
    Sur un cluster, ajouter -Cluster pour rendre les nouvelles VM hautement disponibles (module FailoverClusters).
    Après l'agrandissement d'un disque, étendre la partition dans l'OS invité (Gestion des disques ou Resize-Partition).
    Avant de réduire un disque, réduire d'abord la partition dans l'invité : le script refuse de passer
    sous la taille minimale du VHDX.
    VM avec TPM virtuel (profil Bureau) : pour la restaurer sur un AUTRE hôte, importer d'abord sur cet hôte
    les certificats du gardien local (UntrustedGuardian) de l'hôte d'origine, sinon la VM ne démarre pas.
    Les exports contiennent les disques en clair : partage réservé aux administrateurs, chiffrement SMB activé.
    Les valeurs entre <...> sont à adapter.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][ValidateSet('New', 'Set', 'Backup', 'Restore')][string]$Action,
    [string[]]$Name,
    [string]$CsvPath,

    # Création
    [ValidateSet('Serveur', 'Bureau')][string]$Profil = 'Serveur',
    [switch]$Linux,
    [string]$IsoPath,
    [string]$ParentVhd,
    [switch]$Cluster,

    # Ressources (création et modification)
    [ValidateRange(1, 64)][int]$CPU,
    [double]$MemoryGB,
    [double]$MinMemoryGB,
    [double]$MaxMemoryGB,
    [ValidateSet('Fixe', 'Dynamique')][string]$MemoryMode,
    [int]$DiskGB,
    [int]$DiskNumber = 0,
    [int[]]$DataDiskGB,
    [string]$RemoveDisk,
    [string]$Switch,
    [ValidateRange(0, 4094)][int]$VlanId,
    [string]$AddNetworkAdapter,
    [string]$RemoveNetworkAdapter,
    [ValidateSet('Oui', 'Non')][string]$AutoStart,
    [switch]$AllowRestart,

    # Sauvegarde et restauration
    [ValidateRange(1, 365)][int]$RetentionDays = 14,
    [string]$VeeamJob,
    [string]$BackupDate,
    [string]$NewName,
    [switch]$Replace
)

#region Variables à adapter
$VMRoot        = 'D:\Hyper-V'                              # dossier des VM et de leurs disques
$BackupRoot    = '\\<serveur>\<partage>\HyperV-Exports'    # destination des exports
$DefaultSwitch = '<vSwitch-Production>'
$LogFolder     = 'C:\Temp\Logs'

$Profiles = @{
    Serveur = @{ CPU = 2; MemoryMode = 'Fixe';      MemoryGB = 4; MinMemoryGB = 4; MaxMemoryGB = 4; DiskGB = 80; TPM = $false; AutoStart = 'Oui' }
    Bureau  = @{ CPU = 2; MemoryMode = 'Dynamique'; MemoryGB = 4; MinMemoryGB = 2; MaxMemoryGB = 8; DiskGB = 64; TPM = $true;  AutoStart = 'Non' }
}
#endregion

#region Préparation
New-Item -ItemType Directory -Path $LogFolder -Force -WhatIf:$false | Out-Null
$log = Join-Path $LogFolder ("HyperV_{0}_{1:yyyyMMdd_HHmm}.csv" -f $Action, (Get-Date))

function Write-Log($VM, $Step, $Status, $Detail = '') {
    if ($WhatIfPreference -and $Status -eq 'OK') { $Status = 'WHATIF' }   # une simulation n'est jamais notée OK
    [pscustomobject]@{ Date = Get-Date -Format s; VM = $VM; Action = $Action; Step = $Step; Status = $Status; Detail = $Detail } |
        Export-Csv $log -Append -NoTypeInformation -Encoding UTF8 -WhatIf:$false
    $color = switch ($Status) { 'OK' { 'Green' } 'SKIP' { 'Yellow' } 'WHATIF' { 'Cyan' } default { 'Red' } }
    Write-Host ("[{0,-4}] {1,-24} {2}" -f $Status, $Step, $Detail) -ForegroundColor $color
}

function GB([double]$v) { [int64]($v * 1GB) }

# Éteint proprement la VM si nécessaire ; renvoie $true si elle tournait (pour la rallumer ensuite)
function Stop-VMIfAllowed($vmName, $reason) {
    $vm = Get-VM -Name $vmName
    if ($vm.State -ne 'Running') { return $false }
    if (-not $AllowRestart) { throw "VM allumée : $reason exige un arrêt. Relancer avec -AllowRestart." }
    if ($PSCmdlet.ShouldProcess($vmName, "Arrêt propre ($reason)")) { Stop-VM -Name $vmName -ErrorAction Stop }
    return $true
}

Import-Module Hyper-V -ErrorAction Stop
$VlanSet = $PSBoundParameters.ContainsKey('VlanId')

# Liste des VM à traiter : CSV, paramètre ou saisie
$items = @()
if ($CsvPath) {
    $items = Import-Csv $CsvPath
} else {
    if (-not $Name) {
        $Name = (Read-Host 'Nom des VM (séparés par des virgules)') -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ }
    }
    $items = $Name | ForEach-Object { [pscustomobject]@{ Name = $_ } }
}
if (-not $items) { Write-Warning 'Aucune VM à traiter.'; return }

# Les noms servent à construire des chemins : lettres, chiffres, tiret, point et souligné uniquement
$allNames = @($items.Name) + @($NewName | Where-Object { $_ })
$bad = $allNames | Where-Object { $_ -notmatch '^[\w.-]{1,64}$' -or $_ -match '^\.+$' }
if ($bad) { throw "Nom de VM refusé : $($bad -join ', ')" }
#endregion

#region Action New : création
function New-LabVM($item) {
    $n = $item.Name
    # Valeur finale = colonne CSV, sinon paramètre, sinon profil
    $p = $Profiles[$(if ($item.Profil) { $item.Profil } else { $Profil })]
    $pick = { param($csv, $param, $default) if ($csv) { $csv } elseif ($param) { $param } else { $default } }
    $cpu    = [int](& $pick $item.CPU $CPU $p.CPU)
    $mode   = & $pick $null $MemoryMode $p.MemoryMode
    $mem    = [double](& $pick $item.MemoryGB $MemoryGB $p.MemoryGB)
    $memMin = [double](& $pick $item.MinMemoryGB $MinMemoryGB $p.MinMemoryGB)
    $memMax = [double](& $pick $item.MaxMemoryGB $MaxMemoryGB $p.MaxMemoryGB)
    $disk   = [int](& $pick $item.DiskGB $DiskGB $p.DiskGB)
    $sw     = & $pick $item.Switch $Switch $DefaultSwitch
    $iso    = & $pick $item.IsoPath $IsoPath $null
    $parent = & $pick $item.ParentVhd $ParentVhd $null
    $vlan   = & $pick $item.VlanId $(if ($VlanSet) { $VlanId }) $null
    $data   = if ($item.DataDiskGB) { $item.DataDiskGB -split ';' | ForEach-Object { [int]$_ } } else { $DataDiskGB }

    if (Get-VM -Name $n -ErrorAction SilentlyContinue) { Write-Log $n 'Création' 'SKIP' 'existe déjà'; return }

    $vmPath  = Join-Path $VMRoot $n
    $vhdPath = Join-Path $vmPath "Virtual Hard Disks\$n-OS.vhdx"
    try {
        if (-not $PSCmdlet.ShouldProcess($n, "Créer la VM ($cpu vCPU, mémoire $mode, $disk Go)")) { return }
        New-Item -ItemType Directory -Path (Split-Path $vhdPath) -Force | Out-Null
        if ($parent) {
            New-VHD -Path $vhdPath -ParentPath $parent -Differencing -ErrorAction Stop | Out-Null
        } else {
            New-VHD -Path $vhdPath -SizeBytes (GB $disk) -Dynamic -ErrorAction Stop | Out-Null
        }
        New-VM -Name $n -Generation 2 -Path $VMRoot -MemoryStartupBytes (GB $mem) -VHDPath $vhdPath -SwitchName $sw -ErrorAction Stop | Out-Null
        Write-Log $n 'Création' 'OK' $(if ($parent) { "disque de différenciation sur $parent" } else { "$disk Go" })
    } catch { Write-Log $n 'Création' 'FAIL' $_.Exception.Message; return }

    try {
        Set-VMProcessor -VMName $n -Count $cpu -ErrorAction Stop
        if ($mode -eq 'Dynamique') {
            Set-VMMemory -VMName $n -DynamicMemoryEnabled $true -MinimumBytes (GB $memMin) -StartupBytes (GB $mem) -MaximumBytes (GB $memMax) -ErrorAction Stop
        } else {
            Set-VMMemory -VMName $n -DynamicMemoryEnabled $false -StartupBytes (GB $mem) -ErrorAction Stop
        }
        Write-Log $n 'CPU et mémoire' 'OK' "$cpu vCPU, $mode $memMin-$mem-$memMax Go"
    } catch { Write-Log $n 'CPU et mémoire' 'FAIL' $_.Exception.Message }

    try {
        $tpl = if ($Linux) { 'MicrosoftUEFICertificateAuthority' } else { 'MicrosoftWindows' }
        Set-VMFirmware -VMName $n -EnableSecureBoot On -SecureBootTemplate $tpl -ErrorAction Stop
        if ($p.TPM) {
            Set-VMKeyProtector -VMName $n -NewLocalKeyProtector -ErrorAction Stop
            Enable-VMTPM -VMName $n -ErrorAction Stop
        }
        Set-VM -Name $n -CheckpointType Production -AutomaticStopAction ShutDown `
            -AutomaticStartAction $(if ($p.AutoStart -eq 'Oui') { 'Start' } else { 'Nothing' }) -ErrorAction Stop
        Write-Log $n 'Sécurité et démarrage' 'OK' $(if ($p.TPM) { 'Secure Boot + TPM' } else { 'Secure Boot' })
    } catch { Write-Log $n 'Sécurité et démarrage' 'FAIL' $_.Exception.Message }

    if ($null -ne $vlan -and "$vlan" -ne '') {
        try { Set-VMNetworkAdapterVlan -VMName $n -Access -VlanId ([int]$vlan) -ErrorAction Stop; Write-Log $n 'VLAN' 'OK' $vlan }
        catch { Write-Log $n 'VLAN' 'FAIL' $_.Exception.Message }
    }

    $i = 1
    foreach ($size in $data) {
        $dPath = Join-Path $vmPath "Virtual Hard Disks\$n-DATA$i.vhdx"
        try {
            New-VHD -Path $dPath -SizeBytes (GB $size) -Dynamic -ErrorAction Stop | Out-Null
            Add-VMHardDiskDrive -VMName $n -Path $dPath -ErrorAction Stop
            Write-Log $n "Disque de données $i" 'OK' "$size Go"
        } catch { Write-Log $n "Disque de données $i" 'FAIL' $_.Exception.Message }
        $i++
    }

    if ($iso) {
        try {
            $dvd = Add-VMDvdDrive -VMName $n -Path $iso -Passthru -ErrorAction Stop
            Set-VMFirmware -VMName $n -FirstBootDevice $dvd -ErrorAction Stop
            Write-Log $n 'ISO' 'OK' $iso
        } catch { Write-Log $n 'ISO' 'FAIL' $_.Exception.Message }
    }

    if ($Cluster) {
        try { Add-ClusterVirtualMachineRole -VMName $n -ErrorAction Stop | Out-Null; Write-Log $n 'Cluster' 'OK' 'VM hautement disponible' }
        catch { Write-Log $n 'Cluster' 'FAIL' $_.Exception.Message }
    }
}
#endregion

#region Action Set : augmenter ou diminuer les ressources
function Set-LabVM($n) {
    if (-not (Get-VM -Name $n -ErrorAction SilentlyContinue)) { Write-Log $n 'Recherche' 'FAIL' 'VM introuvable'; return }
    $restart = $false

    if ($CPU) {
        try {
            $restart = (Stop-VMIfAllowed $n 'le changement de vCPU') -or $restart
            if ($PSCmdlet.ShouldProcess($n, "Passer à $CPU vCPU")) { Set-VMProcessor -VMName $n -Count $CPU -ErrorAction Stop }
            Write-Log $n 'vCPU' 'OK' $CPU
        } catch { Write-Log $n 'vCPU' 'FAIL' $_.Exception.Message }
    }

    if ($MemoryGB -or $MinMemoryGB -or $MaxMemoryGB -or $MemoryMode) {
        try {
            $cur = Get-VMMemory -VMName $n
            $dyn = if ($MemoryMode) { $MemoryMode -eq 'Dynamique' } else { $cur.DynamicMemoryEnabled }
            # Le passage fixe/dynamique et la mémoire de démarrage exigent la VM éteinte
            if ($MemoryMode -or $MemoryGB) { $restart = (Stop-VMIfAllowed $n 'le changement de mémoire') -or $restart }
            $memArgs = @{ VMName = $n; DynamicMemoryEnabled = $dyn; ErrorAction = 'Stop' }
            if ($MemoryGB)    { $memArgs.StartupBytes = GB $MemoryGB }
            if ($dyn -and $MinMemoryGB) { $memArgs.MinimumBytes = GB $MinMemoryGB }
            if ($dyn -and $MaxMemoryGB) { $memArgs.MaximumBytes = GB $MaxMemoryGB }
            if ($PSCmdlet.ShouldProcess($n, 'Modifier la mémoire')) { Set-VMMemory @memArgs }
            Write-Log $n 'Mémoire' 'OK' $(if ($dyn) { "dynamique $MinMemoryGB-$MemoryGB-$MaxMemoryGB Go" } else { "fixe $MemoryGB Go" })
        } catch { Write-Log $n 'Mémoire' 'FAIL' $_.Exception.Message }
    }

    if ($DiskGB) {
        try {
            $drives = @(Get-VMHardDiskDrive -VMName $n)
            if ($DiskNumber -ge $drives.Count) { throw "disque n°$DiskNumber absent (la VM en a $($drives.Count))" }
            $vhd = Get-VHD -Path $drives[$DiskNumber].Path
            $target = GB $DiskGB
            if ($target -lt $vhd.MinimumSize) {
                throw ("réduction impossible sous {0:N0} Go : réduire d'abord la partition dans la VM" -f ($vhd.MinimumSize / 1GB))
            }
            $sens = if ($target -gt $vhd.Size) { 'Agrandir' } else { 'Réduire' }
            if ($PSCmdlet.ShouldProcess($vhd.Path, "$sens à $DiskGB Go")) { Resize-VHD -Path $vhd.Path -SizeBytes $target -ErrorAction Stop }
            Write-Log $n "Disque n°$DiskNumber" 'OK' ("{0} : {1:N0} -> {2} Go" -f $sens, ($vhd.Size / 1GB), $DiskGB)
            if ($sens -eq 'Agrandir') { Write-Host '      Pensez à étendre la partition dans la VM.' -ForegroundColor Yellow }
        } catch { Write-Log $n "Disque n°$DiskNumber" 'FAIL' $_.Exception.Message }
    }

    $i = (@(Get-VMHardDiskDrive -VMName $n)).Count
    foreach ($size in $DataDiskGB) {
        $dPath = Join-Path (Get-VM -Name $n).Path "Virtual Hard Disks\$n-DATA$i.vhdx"
        while (Test-Path $dPath) { $i++; $dPath = Join-Path (Get-VM -Name $n).Path "Virtual Hard Disks\$n-DATA$i.vhdx" }
        try {
            if ($PSCmdlet.ShouldProcess($n, "Ajouter un disque de $size Go")) {
                New-VHD -Path $dPath -SizeBytes (GB $size) -Dynamic -ErrorAction Stop | Out-Null
                Add-VMHardDiskDrive -VMName $n -Path $dPath -ErrorAction Stop
            }
            Write-Log $n 'Ajout disque' 'OK' "$size Go"
        } catch { Write-Log $n 'Ajout disque' 'FAIL' $_.Exception.Message }
        $i++
    }

    if ($RemoveDisk) {
        try {
            $d = Get-VMHardDiskDrive -VMName $n | Where-Object { $_.Path -like "*$RemoveDisk*" } | Select-Object -First 1
            if (-not $d) { throw "aucun disque ne correspond à « $RemoveDisk »" }
            # Le fichier VHDX est seulement détaché, jamais supprimé
            if ($PSCmdlet.ShouldProcess($d.Path, 'Détacher le disque')) { Remove-VMHardDiskDrive -VMHardDiskDrive $d -ErrorAction Stop }
            Write-Log $n 'Retrait disque' 'OK' "$($d.Path) (fichier conservé)"
        } catch { Write-Log $n 'Retrait disque' 'FAIL' $_.Exception.Message }
    }

    if ($AddNetworkAdapter) {
        try {
            $sw = if ($Switch) { $Switch } else { $DefaultSwitch }
            if ($PSCmdlet.ShouldProcess($n, "Ajouter la carte $AddNetworkAdapter sur $sw")) {
                Add-VMNetworkAdapter -VMName $n -Name $AddNetworkAdapter -SwitchName $sw -ErrorAction Stop
                if ($VlanSet) {
                    Set-VMNetworkAdapterVlan -VMName $n -VMNetworkAdapterName $AddNetworkAdapter -Access -VlanId $VlanId -ErrorAction Stop
                }
            }
            Write-Log $n 'Ajout carte réseau' 'OK' $AddNetworkAdapter
        } catch { Write-Log $n 'Ajout carte réseau' 'FAIL' $_.Exception.Message }
    } elseif ($VlanSet) {
        try {
            if ($PSCmdlet.ShouldProcess($n, "VLAN $VlanId")) { Set-VMNetworkAdapterVlan -VMName $n -Access -VlanId $VlanId -ErrorAction Stop }
            Write-Log $n 'VLAN' 'OK' $VlanId
        } catch { Write-Log $n 'VLAN' 'FAIL' $_.Exception.Message }
    }

    if ($RemoveNetworkAdapter) {
        try {
            if ($PSCmdlet.ShouldProcess($n, "Retirer la carte $RemoveNetworkAdapter")) {
                Remove-VMNetworkAdapter -VMName $n -Name $RemoveNetworkAdapter -ErrorAction Stop
            }
            Write-Log $n 'Retrait carte réseau' 'OK' $RemoveNetworkAdapter
        } catch { Write-Log $n 'Retrait carte réseau' 'FAIL' $_.Exception.Message }
    }

    if ($AutoStart) {
        try {
            if ($PSCmdlet.ShouldProcess($n, "Démarrage automatique : $AutoStart")) {
                Set-VM -Name $n -AutomaticStartAction $(if ($AutoStart -eq 'Oui') { 'Start' } else { 'Nothing' }) -ErrorAction Stop
            }
            Write-Log $n 'Démarrage auto' 'OK' $AutoStart
        } catch { Write-Log $n 'Démarrage auto' 'FAIL' $_.Exception.Message }
    }

    if ($restart -and $PSCmdlet.ShouldProcess($n, 'Redémarrer la VM')) {
        try { Start-VM -Name $n -ErrorAction Stop; Write-Log $n 'Redémarrage' 'OK' }
        catch { Write-Log $n 'Redémarrage' 'FAIL' $_.Exception.Message }
    }
}
#endregion

#region Action Backup : export à chaud et rétention
function Backup-LabVM($n) {
    if (-not (Get-VM -Name $n -ErrorAction SilentlyContinue)) { Write-Log $n 'Recherche' 'FAIL' 'VM introuvable'; return }
    $dest = Join-Path $BackupRoot ("{0}\{1:yyyyMMdd_HHmm}" -f $n, (Get-Date))
    try {
        if ($PSCmdlet.ShouldProcess($n, "Exporter vers $dest")) {
            New-Item -ItemType Directory -Path $dest -Force | Out-Null
            Export-VM -Name $n -Path $dest -ErrorAction Stop
            $size = (Get-ChildItem $dest -Recurse -File | Measure-Object Length -Sum).Sum / 1GB
            Write-Log $n 'Export' 'OK' ("{0} ({1:N1} Go)" -f $dest, $size)
        }
    } catch { Write-Log $n 'Export' 'FAIL' $_.Exception.Message; return }

    # Rétention : on ne supprime les anciens exports qu'après un export réussi
    try {
        # Le plus récent export est toujours gardé, quel que soit son âge
        $old = Get-ChildItem (Join-Path $BackupRoot $n) -Directory | Sort-Object Name -Descending |
            Select-Object -Skip 1 | Where-Object { $_.CreationTime -lt (Get-Date).AddDays(-$RetentionDays) }
        foreach ($o in $old) {
            if ($PSCmdlet.ShouldProcess($o.FullName, 'Supprimer l''export expiré')) { Remove-Item $o.FullName -Recurse -Force -ErrorAction Stop }
        }
        Write-Log $n 'Rétention' 'OK' ("{0} export(s) de plus de {1} jours supprimé(s)" -f @($old).Count, $RetentionDays)
    } catch { Write-Log $n 'Rétention' 'FAIL' $_.Exception.Message }
}

function Start-VeeamJobIfAsked {
    if (-not $VeeamJob) { return }
    try {
        Import-Module Veeam.Backup.PowerShell -ErrorAction Stop
        $job = Get-VBRJob -Name $VeeamJob -ErrorAction Stop
        if (-not $job) { throw "job « $VeeamJob » introuvable" }
        if ($PSCmdlet.ShouldProcess($VeeamJob, 'Lancer le job Veeam Backup & Replication')) { Start-VBRJob -Job $job -RunAsync | Out-Null }
        Write-Log '-' 'Job Veeam' 'OK' "« $VeeamJob » lancé"
    } catch { Write-Log '-' 'Job Veeam' 'FAIL' $_.Exception.Message }
}
#endregion

#region Action Restore : réimport depuis un export
function Restore-LabVM($n) {
    try {
        $folder = Join-Path $BackupRoot $n
        $exports = Get-ChildItem $folder -Directory -ErrorAction Stop | Sort-Object Name -Descending
        $pickExp = if ($BackupDate) { $exports | Where-Object Name -like "$BackupDate*" | Select-Object -First 1 } else { $exports | Select-Object -First 1 }
        if (-not $pickExp) { throw "aucun export trouvé dans $folder" }
        $vmcx = Get-ChildItem $pickExp.FullName -Recurse -Filter *.vmcx | Select-Object -First 1
        if (-not $vmcx) { throw "fichier de configuration .vmcx absent de $($pickExp.FullName)" }
    } catch { Write-Log $n 'Recherche export' 'FAIL' $_.Exception.Message; return }

    $target = if ($NewName) { $NewName } elseif ($Replace) { $n } else { "$n-RESTORE" }
    $existing = Get-VM -Name $target -ErrorAction SilentlyContinue
    if ($existing -and -not $Replace) { Write-Log $n 'Restauration' 'FAIL' "une VM « $target » existe déjà : utiliser -NewName ou -Replace"; return }

    # 1. Import sous un nom temporaire : la VM en place n'est touchée qu'une fois l'import réussi
    $tmpName = "$target-IMPORT-{0:HHmmss}" -f (Get-Date)
    $dstPath = Join-Path $VMRoot ("{0}_{1:yyyyMMdd_HHmm}" -f $target, (Get-Date))
    try {
        if (-not $PSCmdlet.ShouldProcess($target, "Importer l'export du $($pickExp.Name)")) { Write-Log $n 'Restauration' 'OK' "simulation $($pickExp.Name)"; return }
        $vm = Import-VM -Path $vmcx.FullName -Copy -GenerateNewId -VirtualMachinePath $dstPath `
            -VhdDestinationPath (Join-Path $dstPath 'Virtual Hard Disks') -ErrorAction Stop
        Rename-VM -VM $vm -NewName $tmpName -ErrorAction Stop
        # La copie démarre déconnectée du réseau, pour ne pas entrer en conflit avec l'originale
        Get-VMNetworkAdapter -VMName $tmpName | Disconnect-VMNetworkAdapter -ErrorAction Stop
        Write-Log $n 'Import' 'OK' "$tmpName depuis $($pickExp.Name)"
    } catch { Write-Log $n 'Import' 'FAIL' "$($_.Exception.Message) (VM en place non modifiée)"; return }

    # 2. Bascule : retrait de l'ancienne VM (fichiers conservés) puis renommage
    try {
        if ($existing) {
            if ($existing.State -ne 'Off') { Stop-VM -Name $target -Force -ErrorAction Stop }
            Remove-VM -Name $target -Force -ErrorAction Stop
            Write-Log $n 'Retrait ancienne VM' 'OK' "fichiers conservés dans $($existing.Path)"
        }
        Rename-VM -Name $tmpName -NewName $target -ErrorAction Stop
        if ($Replace) {
            # Remplacement : la VM reprend sa place sur le réseau
            $sw = if ($Switch) { $Switch } else { $DefaultSwitch }
            Get-VMNetworkAdapter -VMName $target | Connect-VMNetworkAdapter -SwitchName $sw -ErrorAction Stop
        }
        Write-Log $n 'Restauration' 'OK' ("{0} restaurée depuis {1}{2}" -f $target, $pickExp.Name, $(if (-not $Replace) { ', réseau déconnecté' }))
    } catch { Write-Log $n 'Restauration' 'FAIL' "$($_.Exception.Message) ; la copie importée reste disponible sous $tmpName" }
}
#endregion

#region Exécution
foreach ($item in $items) {
    Write-Host "`n===== $($item.Name) : $Action =====" -ForegroundColor Cyan
    switch ($Action) {
        'New'     { New-LabVM $item }
        'Set'     { Set-LabVM $item.Name }
        'Backup'  { Backup-LabVM $item.Name }
        'Restore' { Restore-LabVM $item.Name }
    }
}
if ($Action -eq 'Backup') { Start-VeeamJobIfAsked }

Write-Host "`nJournal : $log"
Write-Host '------------------------- Fin de session'
#endregion
