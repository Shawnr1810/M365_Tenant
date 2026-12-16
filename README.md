# Scripts PowerShell d'administration et de sécurité

Scripts que j'utilise pour administrer et auditer des environnements Microsoft : Active Directory, Entra ID, Microsoft 365 et Hyper-V. Ils viennent de neuf ans d'administration systèmes, réécrits et anonymisés pour être réutilisables.

Auteur : Luc Bruneaud TRAORE, administrateur systèmes Microsoft, titre Expert en cybersécurité (RNCP niveau 7).

## Contenu

| Script | Rôle | Modifie quelque chose ? |
|---|---|---|
| `Invoke-HyperVVM.ps1` | Crée, ajuste, sauvegarde et restaure des VM Hyper-V (serveurs et bureaux virtuels) | Oui, avec `-WhatIf` |
| `Invoke-UserOffboarding.ps1` | Départ d'un utilisateur : sauvegardes, AD, Microsoft 365 | Oui, avec `-WhatIf` |
| `Audit-Utilisateurs.ps1` | Comptes AD et Entra ID à risque : inactifs, mots de passe sans expiration, comptes à privilèges, invités | Non, lecture seule |
| `Audit-OU_AU.ps1` | Objets mal rangés dans les OU, unités administratives Entra ID | Non, lecture seule |
| `Find-DomainControllers.ps1` | Trouve les contrôleurs de domaine par le DNS (enregistrements SRV) | Non, lecture seule |
| `MonPC.ps1` | Contrôle les protections de sécurité d'un poste Windows et dit quoi corriger | Non, lecture seule |

## Règles communes

- Aucun mot de passe ni jeton dans le code. Les connexions à Microsoft Graph et Exchange Online sont interactives.
- Modules actuels uniquement : Microsoft Graph et ExchangeOnlineManagement. Jamais MSOnline ni AzureAD, retirés par Microsoft.
- Tout ce qui modifie accepte `-WhatIf` : lancez toujours une simulation avant la vraie exécution.
- Les variables propres à votre environnement sont en haut de chaque script, entre `<...>`.
- Chaque étape a son `try/catch` et son journal horodaté dans `C:\Temp\Logs`. Une simulation `-WhatIf` est notée WHATIF dans le journal, jamais OK.
- Les connexions Microsoft Graph demandent seulement les permissions minimales indiquées par Microsoft pour chaque opération.
- Les comptes ou VM se passent en paramètre, par une liste séparée par des virgules, ou par un fichier.

## Invoke-HyperVVM.ps1

Un script pour tout le cycle de vie d'une VM Hyper-V, en quatre actions.

**New : créer.** Deux profils de départ, que chaque paramètre peut remplacer.

| Profil | vCPU | Mémoire | Disque | Particularités |
|---|---|---|---|---|
| Serveur | 2 | 4 Go fixes | 80 Go | Démarrage automatique avec l'hôte |
| Bureau | 2 | dynamique, 2 à 8 Go | 64 Go | TPM virtuel pour Windows 11 |

Un bureau virtuel peut partir d'une image de référence préparée avec sysprep (`-ParentVhd`) : chaque VM n'a alors qu'un petit disque de différenciation. Secure Boot est activé partout, avec le modèle adapté à Linux grâce à `-Linux`. Sur un cluster, `-Cluster` rend la VM hautement disponible.

```powershell
# Simulation d'un serveur sur mesure
.\Invoke-HyperVVM.ps1 -Action New -Name SRV-APP01 -Profil Serveur -CPU 4 -MemoryGB 16 -DiskGB 120 -DataDiskGB 200 -IsoPath D:\ISO\WS2025.iso -WhatIf

# Trois bureaux virtuels sur la même image de référence
.\Invoke-HyperVVM.ps1 -Action New -Name VDI-01,VDI-02,VDI-03 -Profil Bureau -ParentVhd D:\Gold\Win11-Gold.vhdx

# Création en lot depuis un CSV
.\Invoke-HyperVVM.ps1 -Action New -CsvPath C:\Temp\NouvellesVM.csv
```

Colonnes du CSV, toutes facultatives sauf `Name` : `Name,Profil,CPU,MemoryGB,MinMemoryGB,MaxMemoryGB,DiskGB,DataDiskGB,Switch,VlanId,IsoPath,ParentVhd`. Plusieurs disques de données se séparent par un point-virgule (`100;200`).

**Set : augmenter ou diminuer.** vCPU, mémoire fixe ou dynamique, taille d'un disque, ajout ou retrait de disques et de cartes réseau, VLAN, démarrage automatique.

```powershell
.\Invoke-HyperVVM.ps1 -Action Set -Name SRV-APP01 -CPU 8 -MemoryGB 32 -AllowRestart
.\Invoke-HyperVVM.ps1 -Action Set -Name SRV-APP01 -DiskNumber 0 -DiskGB 200
.\Invoke-HyperVVM.ps1 -Action Set -Name VDI-01 -MinMemoryGB 1 -MaxMemoryGB 4 -RemoveNetworkAdapter 'Carte 2'
```

- Changer le nombre de vCPU ou la mémoire de démarrage exige une VM éteinte. Le script ne l'arrête que si vous ajoutez `-AllowRestart`, puis la redémarre.
- Après un agrandissement de disque, il reste à étendre la partition dans la VM.
- Pour réduire un disque, réduisez d'abord la partition dans la VM. Le script refuse de descendre sous la taille minimale du VHDX.
- Un disque retiré est seulement détaché : le fichier VHDX reste sur le disque de l'hôte.

**Backup : sauvegarder.** Export à chaud vers un partage, puis suppression des exports plus vieux que `-RetentionDays` (14 jours par défaut, 1 jour minimum). Les anciens exports ne sont supprimés qu'après un export réussi, et le plus récent est toujours gardé. `-VeeamJob` lance aussi le job Veeam Backup & Replication qui protège ces VM.

```powershell
.\Invoke-HyperVVM.ps1 -Action Backup -Name SRV-APP01,SRV-SQL01 -RetentionDays 30 -VeeamJob 'Serveurs applicatifs'
```

**Restore : restaurer.** Réimport du dernier export, ou de celui d'une date donnée avec `-BackupDate 20261215`. Par défaut, la VM revient sous le nom `<nom>-RESTORE`, réseau débranché, pour vérifier son contenu sans gêner la VM d'origine. `-Replace` remplace l'originale, dans cet ordre : import sous un nom temporaire, puis retrait de l'ancienne VM (ses fichiers restent sur le disque), puis renommage. Si l'import échoue, la VM en place n'est pas touchée.

```powershell
.\Invoke-HyperVVM.ps1 -Action Restore -Name SRV-APP01
.\Invoke-HyperVVM.ps1 -Action Restore -Name SRV-APP01 -NewName SRV-APP01-TEST -BackupDate 20261215
```

Prérequis : rôle et module Hyper-V, console lancée en administrateur sur l'hôte. Module FailoverClusters pour `-Cluster`, console Veeam Backup & Replication pour `-VeeamJob`.

À savoir avant un plan de reprise :
- Les exports contiennent les disques des VM en clair. Réservez le partage aux administrateurs et activez le chiffrement SMB.
- Une VM avec TPM virtuel (profil Bureau) restaurée sur un autre hôte ne démarre pas tant que cet hôte n'a pas les certificats du gardien local de l'hôte d'origine. Exportez-les avec leur clé privée et gardez-les avec vos sauvegardes.
- Les noms de VM n'acceptent que lettres, chiffres, tiret, point et souligné, car ils servent à construire des chemins.

## Invoke-UserOffboarding.ps1

Le départ d'un utilisateur, dans l'ordre qui évite de perdre des données : on sauvegarde d'abord, on coupe ensuite. Si une sauvegarde demandée échoue, le compte est laissé intact et signalé dans le journal.

1. **Sauvegardes, en option :**
   - copie du profil du poste sans AppData (`-BackupProfile -ComputerName`) ;
   - archivage du dossier personnel vers le dossier des départs (`-ArchiveHomeFolder`) ;
   - lancement du job Veeam Backup for Microsoft 365 qui couvre la boîte mail et OneDrive (`-VeeamM365Job`).
2. **Active Directory :** désactivation, date d'expiration, attributs vidés, compte masqué de la liste d'adresses, retrait des groupes. Avec `-SyncServer`, une synchronisation delta Entra Connect suit tout de suite, pour que le compte soit aussi bloqué dans Entra ID.
3. **Microsoft 365 :** révocation des sessions, retrait des licences, et en option conversion en boîte partagée avec accès au manager.
4. **Déplacement** dans l'OU des départs, exclue de la synchronisation Entra Connect.

```powershell
.\Invoke-UserOffboarding.ps1 -SamAccountName jdupont -WhatIf
.\Invoke-UserOffboarding.ps1 -SamAccountName jdupont -ComputerName PC-0421 -BackupProfile -ArchiveHomeFolder -VeeamM365Job 'Terminated users' -SyncServer <serveur-entra-connect>
.\Invoke-UserOffboarding.ps1 -ListPath C:\Temp\Departs.csv -ConvertToShared -ManagerAccess manager@<domaine>
```

Le fichier CSV contient les colonnes `SamAccountName,ComputerName`. Pour le job Veeam, l'utilisateur doit déjà être dans son périmètre, par exemple via un groupe dédié.

Prérequis : module ActiveDirectory (RSAT), Microsoft.Graph, ExchangeOnlineManagement. Rôle Entra minimal pour le compte qui lance le script : Administrateur des utilisateurs, plus Administrateur Exchange pour la boîte partagée.

Le journal contient des noms et des adresses : le script réserve le dossier `C:\Temp\Logs` aux administrateurs. Supprimez les journaux selon la durée de conservation de votre politique RGPD.

## Scripts d'audit

Les quatre scripts d'audit ne modifient rien et ne demandent pas de droits administrateur sur le poste. Ils lisent l'annuaire avec `[adsisearcher]`, intégré à Windows, sans module RSAT.

```powershell
Unblock-File .\Audit-Utilisateurs.ps1
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
.\Audit-Utilisateurs.ps1
```

## Licence

MIT : réutilisation libre, sans garantie. Voir le fichier `LICENSE`.

## Avertissement

Ces scripts sont à utiliser sur des systèmes que vous administrez ou pour lesquels vous avez une autorisation écrite. Testez-les d'abord avec `-WhatIf` sur un environnement de test. Les noms de serveurs, de domaines et de partages sont des exemples à remplacer.
