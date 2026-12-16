<#
.SYNOPSIS
    Départ d'un ou plusieurs utilisateurs : sauvegardes, Active Directory et Microsoft 365.

.DESCRIPTION
    Pour chaque samAccountName, dans cet ordre :
      1. Sauvegardes (optionnelles) :
         - copie du profil du poste (C:\Users\<compte>, sans AppData) vers un partage de sauvegarde
         - archivage du dossier personnel (lecteur H:) vers le dossier des départs
         - lancement du job Veeam Backup for Microsoft 365 qui couvre la boîte mail et OneDrive
      2. Active Directory :
         - désactive le compte et fixe la date d'expiration
         - vide Office, téléphone, EmployeeID et Manager, masque le compte de la liste d'adresses
         - retire tous les groupes (le groupe principal Domain Users reste)
      3. Microsoft 365 (Microsoft Graph et Exchange Online) :
         - révoque les sessions et retire toutes les licences
         - en option, convertit la boîte en boîte partagée et donne l'accès complet au manager
      4. Déplace le compte dans l'OU des départs, exclue de la synchronisation Entra Connect.

    Chaque étape a son try/catch. Le résultat (OK, SKIP ou FAIL) est écrit à l'écran
    et dans un journal CSV : C:\Temp\Logs\Offboarding_<date>.csv

    Aucun mot de passe dans le script : connexion interactive à Microsoft Graph et Exchange Online.

.PARAMETER SamAccountName
    Un ou plusieurs comptes. Sans ce paramètre ni -ListPath, le script les demande (séparés par des virgules).

.PARAMETER ListPath
    Fichier texte avec un samAccountName par ligne.

.PARAMETER ComputerName
    Poste de l'utilisateur, nécessaire pour copier le profil (-BackupProfile).
    Pour plusieurs comptes, utiliser un fichier CSV avec les colonnes SamAccountName,ComputerName (-ListPath).

.PARAMETER SyncServer
    Serveur Entra Connect. Si indiqué, une synchronisation delta est lancée après la désactivation AD,
    pour que le compte soit aussi bloqué dans Entra ID sans attendre le cycle normal.

.EXAMPLE
    .\Invoke-UserOffboarding.ps1 -SamAccountName jdupont -WhatIf
    Simulation : affiche tout ce qui serait fait, sans rien modifier.

.EXAMPLE
    .\Invoke-UserOffboarding.ps1 -SamAccountName jdupont -ComputerName PC-0421 -BackupProfile -ArchiveHomeFolder -VeeamM365Job 'Terminated users'

.EXAMPLE
    .\Invoke-UserOffboarding.ps1 -ListPath C:\Temp\Departs.csv -BackupProfile -ConvertToShared -ManagerAccess manager@<domaine>

.NOTES
    Prérequis : module ActiveDirectory (RSAT), Microsoft.Graph, ExchangeOnlineManagement.
    Pour -VeeamM365Job : console Veeam Backup for Microsoft 365 installée sur le poste qui lance le script,
    et l'utilisateur déjà inclus dans le périmètre du job (par exemple via un groupe dédié).
    Si une sauvegarde demandée échoue, le compte n'est pas touché : il est signalé FAIL et le script passe au suivant.
    Le dossier des journaux est réservé aux administrateurs (il contient des noms et des adresses).
    Les valeurs entre <...> sont à adapter à votre environnement.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string[]]$SamAccountName,
    [string]$ListPath,
    [string]$ComputerName,
    [switch]$BackupProfile,
    [switch]$ArchiveHomeFolder,
    [string]$VeeamM365Job,
    [switch]$ConvertToShared,
    [string]$ManagerAccess,
    [string]$SyncServer
)

#region Variables à adapter
$TerminationsOU    = 'OU=User Terminations,DC=<domaine>,DC=<tld>'   # OU exclue de la synchro Entra Connect
$ProfileBackupRoot = '\\<serveur>\<partage>\Profils'                # destination des profils de poste
$HomeRoot          = '\\<serveur>\home$'                            # dossiers personnels (lecteur H:)
$HomeArchiveRoot   = '\\<serveur>\<archives>\Terminations'          # archives des départs
$LogFolder         = 'C:\Temp\Logs'
#endregion

#region Préparation : liste des comptes et journal
$targets = @()
if ($ListPath) {
    if ($ListPath -like '*.csv') {
        $targets = Import-Csv $ListPath | ForEach-Object { [pscustomobject]@{ Sam = $_.SamAccountName.Trim(); Computer = $_.ComputerName } }
    } else {
        $targets = Get-Content $ListPath | Where-Object { $_.Trim() } | ForEach-Object { [pscustomobject]@{ Sam = $_.Trim(); Computer = $ComputerName } }
    }
} else {
    if (-not $SamAccountName) {
        $SamAccountName = (Read-Host 'samAccountName à traiter (séparés par des virgules)') -split ',' |
            ForEach-Object { $_.Trim() } | Where-Object { $_ }
    }
    $targets = $SamAccountName | ForEach-Object { [pscustomobject]@{ Sam = $_; Computer = $ComputerName } }
}
if (-not $targets) { Write-Warning 'Aucun compte à traiter.'; return }

New-Item -ItemType Directory -Path $LogFolder -Force -WhatIf:$false | Out-Null
# Journal réservé aux administrateurs et au système (RGPD : il contient des noms et des adresses)
icacls $LogFolder /inheritance:r /grant:r '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' | Out-Null
$log = Join-Path $LogFolder ("Offboarding_{0:yyyyMMdd_HHmm}.csv" -f (Get-Date))

function Write-Log($User, $Step, $Status, $Detail = '') {
    if ($WhatIfPreference -and $Status -eq 'OK') { $Status = 'WHATIF' }   # une simulation n'est jamais notée OK
    [pscustomobject]@{ Date = Get-Date -Format s; User = $User; Step = $Step; Status = $Status; Detail = $Detail } |
        Export-Csv $log -Append -NoTypeInformation -Encoding UTF8 -WhatIf:$false
    $color = switch ($Status) { 'OK' { 'Green' } 'SKIP' { 'Yellow' } 'WHATIF' { 'Cyan' } default { 'Red' } }
    Write-Host ("[{0,-4}] {1,-22} {2}" -f $Status, $Step, $Detail) -ForegroundColor $color
}

Import-Module ActiveDirectory -ErrorAction Stop
# Permissions minimales : lecture des comptes, révocation des sessions, retrait des licences
Connect-MgGraph -Scopes 'User.Read.All', 'User.RevokeSessions.All', 'LicenseAssignment.ReadWrite.All' -NoWelcome -ErrorAction Stop
if ($ConvertToShared -or $ManagerAccess) { Connect-ExchangeOnline -ShowBanner:$false }

$veeamJob = $null
if ($VeeamM365Job) {
    try {
        Import-Module Veeam.Archiver.PowerShell -ErrorAction Stop
        $veeamJob = Get-VBOJob -Name $VeeamM365Job -ErrorAction Stop
    } catch { throw "Job Veeam for M365 introuvable ($VeeamM365Job) : $($_.Exception.Message). Aucun compte n'a été modifié." }
}
#endregion

foreach ($t in $targets) {
    $sam = $t.Sam
    Write-Host "`n===== $sam =====" -ForegroundColor Cyan
    try {
        $u = Get-ADUser -Identity $sam -Properties MemberOf, UserPrincipalName -ErrorAction Stop
    } catch { Write-Log $sam 'Recherche AD' 'FAIL' $_.Exception.Message; continue }
    $upn = $u.UserPrincipalName
    $sam = $u.SamAccountName      # nom réel du compte : les chemins ne reposent jamais sur la saisie
    $backupOK = $true

    #region 1. Sauvegardes (avant toute modification du compte)
    if ($BackupProfile) {
        if (-not $t.Computer) {
            Write-Log $sam 'Profil du poste' 'FAIL' 'aucun poste indiqué'; $backupOK = $false
        } else {
            $src  = "\\$($t.Computer)\C$\Users\$sam"
            $dest = Join-Path $ProfileBackupRoot ("{0}_{1:yyyyMMdd}" -f $sam, (Get-Date))
            try {
                if (-not (Test-Path $src)) { throw "profil introuvable : $src" }
                if ($PSCmdlet.ShouldProcess($src, "Copier le profil vers $dest")) {
                    robocopy $src $dest /E /XD AppData /XJ /R:1 /W:1 /NP /LOG+:"$LogFolder\Robocopy_$sam.txt" | Out-Null
                    if ($LASTEXITCODE -ge 8) { throw "robocopy a échoué (code $LASTEXITCODE)" }
                }
                Write-Log $sam 'Profil du poste' 'OK' $dest
            } catch { Write-Log $sam 'Profil du poste' 'FAIL' $_.Exception.Message; $backupOK = $false }
        }
    }

    if ($ArchiveHomeFolder) {
        $homeDir = Join-Path $HomeRoot $sam
        $arch = Join-Path $HomeArchiveRoot $sam
        try {
            if (-not (Test-Path $homeDir)) {
                Write-Log $sam 'Dossier personnel' 'SKIP' "absent : $homeDir"
            } elseif ($PSCmdlet.ShouldProcess($homeDir, "Archiver vers $arch")) {
                robocopy $homeDir $arch /E /MOVE /R:1 /W:1 /NP /LOG+:"$LogFolder\Robocopy_$sam.txt" | Out-Null
                if ($LASTEXITCODE -ge 8) { throw "robocopy a échoué (code $LASTEXITCODE)" }
                Write-Log $sam 'Dossier personnel' 'OK' $arch
            }
        } catch { Write-Log $sam 'Dossier personnel' 'FAIL' $_.Exception.Message; $backupOK = $false }
    }

    if ($veeamJob) {
        try {
            if ($PSCmdlet.ShouldProcess($VeeamM365Job, 'Lancer le job Veeam for M365')) {
                Start-VBOJob -Job $veeamJob -ErrorAction Stop | Out-Null
            }
            Write-Log $sam 'Veeam M365' 'OK' "job « $VeeamM365Job » lancé (mail et OneDrive)"
        } catch { Write-Log $sam 'Veeam M365' 'FAIL' $_.Exception.Message; $backupOK = $false }
    }

    # Garde-fou : pas de sauvegarde complète, pas de coupure
    if (-not $backupOK) {
        Write-Log $sam 'Arrêt' 'FAIL' 'sauvegarde incomplète : compte laissé intact, à reprendre à la main'
        continue
    }
    #endregion

    #region 2. Active Directory
    try {
        if ($PSCmdlet.ShouldProcess($sam, 'Désactiver le compte AD')) {
            Disable-ADAccount $u -ErrorAction Stop
            Set-ADAccountExpiration $u -DateTime (Get-Date) -ErrorAction Stop
        }
        Write-Log $sam 'Désactivation AD' 'OK'
    } catch { Write-Log $sam 'Désactivation AD' 'FAIL' $_.Exception.Message }

    try {
        if ($PSCmdlet.ShouldProcess($sam, 'Nettoyer les attributs')) {
            Set-ADUser $u -Office $null -EmployeeID $null -Manager $null -Clear telephoneNumber `
                -Replace @{ msExchHideFromAddressLists = $true } -ErrorAction Stop
        }
        Write-Log $sam 'Attributs AD' 'OK'
    } catch { Write-Log $sam 'Attributs AD' 'FAIL' $_.Exception.Message }

    foreach ($g in $u.MemberOf) {
        try {
            if ($PSCmdlet.ShouldProcess($g, "Retirer $sam du groupe")) {
                Remove-ADGroupMember -Identity $g -Members $u -Confirm:$false -ErrorAction Stop
            }
            Write-Log $sam 'Retrait groupe' 'OK' ($g -split ',')[0]
        } catch { Write-Log $sam 'Retrait groupe' 'FAIL' $_.Exception.Message }
    }

    # Synchronisation delta : le compte désactivé dans l'AD est aussi bloqué dans Entra ID
    if ($SyncServer) {
        try {
            if ($PSCmdlet.ShouldProcess($SyncServer, 'Synchronisation delta Entra Connect')) {
                Invoke-Command -ComputerName $SyncServer -ScriptBlock { Start-ADSyncSyncCycle -PolicyType Delta } -ErrorAction Stop | Out-Null
            }
            Write-Log $sam 'Synchro Entra' 'OK' $SyncServer
        } catch { Write-Log $sam 'Synchro Entra' 'FAIL' $_.Exception.Message }
    }
    #endregion

    #region 3. Microsoft 365 (avant le déplacement d'OU, qui supprimera l'objet cloud à la prochaine synchro)
    try {
        $mg = Get-MgUser -UserId $upn -Property Id, AssignedLicenses -ErrorAction Stop
        if ($PSCmdlet.ShouldProcess($upn, 'Révoquer les sessions')) { Revoke-MgUserSignInSession -UserId $mg.Id -ErrorAction Stop | Out-Null }
        Write-Log $sam 'Révocation sessions' 'OK'

        if ($ConvertToShared -and $PSCmdlet.ShouldProcess($upn, 'Convertir en boîte partagée')) {
            Set-Mailbox -Identity $upn -Type Shared -ErrorAction Stop
            Write-Log $sam 'Boîte partagée' 'OK'
        }
        if ($ManagerAccess -and $PSCmdlet.ShouldProcess($upn, "Accès complet pour $ManagerAccess")) {
            Add-MailboxPermission -Identity $upn -User $ManagerAccess -AccessRights FullAccess -AutoMapping $true -ErrorAction Stop | Out-Null
            Write-Log $sam 'Accès manager' 'OK' $ManagerAccess
        }

        if ($mg.AssignedLicenses) {
            if ($PSCmdlet.ShouldProcess($upn, 'Retirer les licences')) {
                Set-MgUserLicense -UserId $mg.Id -AddLicenses @() -RemoveLicenses ($mg.AssignedLicenses.SkuId) -ErrorAction Stop | Out-Null
            }
            Write-Log $sam 'Licences M365' 'OK' ("{0} licence(s)" -f $mg.AssignedLicenses.Count)
        } else { Write-Log $sam 'Licences M365' 'SKIP' 'aucune licence' }
    } catch { Write-Log $sam 'M365' 'FAIL' $_.Exception.Message }
    #endregion

    #region 4. Déplacement dans l'OU des départs
    try {
        if ($PSCmdlet.ShouldProcess($sam, "Déplacer vers $TerminationsOU")) { Move-ADObject $u -TargetPath $TerminationsOU -ErrorAction Stop }
        Write-Log $sam 'Déplacement OU' 'OK'
    } catch { Write-Log $sam 'Déplacement OU' 'FAIL' $_.Exception.Message }
    #endregion
}

Write-Host "`nJournal : $log"
Write-Host '------------------------- Fin de session'
