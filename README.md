# /rapportensias — skill Claude Code pour les rapports ENSIAS

Skill [Claude Code](https://claude.com/claude-code) qui rédige un rapport de projet (PFE, PFA, stage, projet de module) en LaTeX :
- à partir du **gabarit officiel ENSIAS** (`rapportENSIAS.cls`, logos ENSIAS / UM5) ;
- en respectant le **guide de rédaction PFE ENSIAS** : ordre des éléments, pagination qui commence à l'introduction générale, introduction et conclusion dans chaque chapitre, conclusion générale en 3 temps, références en BibTeX, pas de point d'exclamation, présent de l'indicatif.

## Installation

Cloner le dépôt directement dans le dossier des skills personnels de Claude Code :

**Windows (PowerShell)**
```powershell
git clone https://github.com/mohamedbouaidoun/rapportensias-skill.git "$env:USERPROFILE\.claude\skills\rapportensias"
```

**macOS / Linux**
```bash
git clone https://github.com/mohamedbouaidoun/rapportensias-skill.git ~/.claude/skills/rapportensias
```

Ouvrir ensuite une **nouvelle** session Claude Code. Mise à jour : `git pull` dans ce dossier.

## Prérequis

- Une distribution LaTeX avec **XeLaTeX** et **BibTeX** : MiKTeX (Windows), TeX Live ou MacTeX.
- Windows : `compiler.ps1` cherche MiKTeX dans `%LOCALAPPDATA%\Programs\MiKTeX`. Ailleurs : `latexmk -xelatex main.tex`.

## Utilisation

Dans Claude Code, depuis le dossier de votre projet :

```
/rapportensias .
```

ou avec un sujet : `/rapportensias rapport de stage sur une application de gestion de stock`.

Claude parcourt le projet, pose en une fois les questions manquantes (type de rapport, encadrants, jury, organisme, année), génère `rapport/` (copie du modèle remplie), compile le PDF et vérifie la conformité au guide. Les informations inconnues restent en rouge `[À COMPLÉTER : ...]` : rien n'est inventé. Les figures à fournir sont listées dans `rapport/FIGURES-A-AJOUTER.md`.

## Contenu

| Fichier | Rôle |
|---|---|
| `SKILL.md` | Instructions suivies par Claude |
| `template/main.tex` | Squelette du rapport (ordre imposé par le guide) |
| `template/rapportENSIAS.cls` | Gabarit officiel adapté (XeLaTeX, pied de page et année paramétrables) |
| `template/Chapters/` | Pages liminaires, introduction, 4 chapitres, conclusion, annexes |
| `template/compiler.ps1` | Compilation XeLaTeX + BibTeX en 3 passes |

## Personnaliser

- Logo de l'organisme d'accueil : le placer dans `logos/` du rapport et décommenter `\renewcommand{\logoorganisme}{logos/organisme.png}` dans `main.tex`.
- Plusieurs élèves : `\renewcommand{\libelleEleves}{Élèves :}`.
