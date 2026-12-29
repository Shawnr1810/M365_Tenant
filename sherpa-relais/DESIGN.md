# DESIGN — Relais Sherpa

Un seul écran, sur tablette, pour une seule question : **qui a la main ?** Le navigateur occupe tout ; l'interface se limite à une barre et à un cadre. Valeurs appliquées dans `porte/public/style.css`.

Direction établie d'après l'usage, sans comparaison de sites réels (outils UXKIN injoignables).

## Couleur
| Jeton | Valeur | Rôle |
|---|---|---|
| `--encre` | `#14181f` | Fond ; s'efface derrière le navigateur |
| `--encre-2` | `#232a35` | Champs, zone en chargement |
| `--trait` | `#6f7b8d` | Bord des champs |
| `--texte` / `--texte-2` | `#f4f6f8` / `#b9c2ce` | Texte principal / secondaire |
| `--humain` | `#ffb454` | Vous avez la main : cadre, titre, bouton |
| `--claude` | `#5cd6c0` | Claude a la main : cadre, titre, bouton |
| `--erreur` | `#ff9c8f` | Messages d'erreur |

L'ambre et le turquoise ne servent qu'à indiquer qui a la main. La couleur double toujours un texte, jamais seule. Thème sombre unique.

## Typographie
Police du système (aucun téléchargement). 32 px titre de connexion, 18 px état, 16 px texte et boutons, 15 px détail. Graisses 400, 600, 650, 700.

## Espacement et forme
4, 8, 16, 24, 40 px. Rayon 6 px. Aucune ombre, aucun dégradé. Cadre d'état de 4 px. Cible tactile : 48 px minimum.

## Composants
- **Barre** : état à gauche, une seule action à droite. Sous 520 px, le bouton passe en pleine largeur.
- **Bouton** : prend la couleur de l'état ; dit ce qui va se passer (« Reprendre la main »).
- **Focus** : contour blanc de 3 px.
- **Icône** : deux sommets, un ambre et un turquoise. Pas de logo Sherpa ni Pocket FM.

## Ton
Vouvoiement, phrases courtes. Dire ce que Claude peut faire ou non en ce moment.
