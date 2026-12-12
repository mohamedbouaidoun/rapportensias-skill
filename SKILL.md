---
name: rapportensias
description: Rédige un rapport de projet (PFE, PFA, stage, projet de module) au format ENSIAS en LaTeX, à partir du gabarit officiel rapportENSIAS.cls et en respectant strictement le guide de rédaction PFE ENSIAS (ordre des éléments, pagination, intro/conclusion de chapitre, BibTeX, style). Utiliser quand l'utilisateur tape /rapportensias ou demande un rapport ENSIAS.
argument-hint: "[chemin du projet ou sujet du rapport]"
---

# /rapportensias — Rapport de projet ENSIAS

Argument reçu : `$ARGUMENTS`. Le modèle prêt à compiler est dans `template/` à côté de ce fichier :
`rapportENSIAS.cls` (gabarit officiel adapté), `main.tex`, `Chapters/`, `logos/` (ensias, um5), `images/`, `refs.bib`, `compiler.ps1`.

**Rendu attendu** : page de garde du gabarit officiel, en-têtes/pieds de page, chapitres `Chapters/chapterN.tex`, figures `[H]` avec `\caption` + `\label`, captures dans `images/`, extraits de code avec `listings`, ton rédigé et concret (chiffres mesurés, choix techniques justifiés). Le modèle applique déjà les exigences de forme du guide (ordre des pages liminaires, sommaire commençant à l'introduction générale, pagination, références en BibTeX).

## 1. Collecte

1. Si `$ARGUMENTS` est un dossier de projet : parcours-le par extraits (README, arborescence, stack, scripts, docs, tests, captures) pour extraire contexte, objectifs, architecture, technologies et résultats mesurés.
2. Demande en UNE seule fois ce qui manque : type (PFE, PFA, stage 1A/2A, projet de module), titre et sous-titre, élève(s), encadrants (organisme + ENSIAS), jury, organisme d'accueil (+ logo éventuel), année universitaire, dédicaces oui/non, dossier de sortie (défaut : `rapport/` dans le projet).
3. N'invente jamais noms, dates, chiffres, résultats ni références : mets `\todo{...}`.

## 2. Génération

Copie `template/` vers le dossier de sortie, puis :
- `main.tex` : remplis `\titre`, `\sujet`, `\enseignant`, `\eleves`, `\jury`, `\piedgauche`, `\annee`, et selon le cas `\libelleEleves` (Élèves :) et `\logoorganisme` (logo copié dans `logos/`).
- `Chapters/` : remplis remerciements, abréviations (liste alphabétique `SIGLE : Développement (traduction)`), résumé FR + abstract EN (même contenu, un paragraphe dense + mots-clés ; pas de résumé arabe), introduction, chapitres, conclusion, annexes. Plan type (adapter, ajouter `chapter5.tex` si besoin dans `main.tex`) :
  1. Présentation de l'organisme d'accueil (statut, missions, organisation, service d'accueil)
  2. Contexte, problématique, objectifs et planification (existant, besoins, démarche, Gantt)
  3. Analyse et conception (besoins fonctionnels / non fonctionnels, cas d'utilisation, architecture, modèle de données, diagrammes UML)
  4. Réalisation et résultats (environnement, technologies justifiées, implémentation, captures de l'application, tests et évaluation chiffrée)
- Liste des figures / des tableaux : commente la ligne correspondante dans `main.tex` si le rapport n'en contient aucun (pas de page vide).
- Tableaux : `tabularx{\linewidth}{|l|X|}` dès qu'une cellule est longue (jamais de débordement de marge).
- `refs.bib` : protège les majuscules des noms propres dans les titres par des accolades (`{PostgreSQL}`), sinon le style `plain` les met en minuscules.
- `images/` : diagrammes et captures (crée un fichier `FIGURES-A-AJOUTER.md` listant celles à fournir par l'utilisateur et commente les `\includegraphics` absents pour que le document compile).
- `refs.bib` : toutes les sources en BibTeX, citées par `\cite{}` dans le texte. Pas de liste manuelle de références.

## 3. Règles OBLIGATOIRES du guide ENSIAS

**Ordre exact** (déjà câblé dans `main.tex`, ne pas modifier) : page de garde → dédicaces (facultatif) → remerciements → abréviations (selon besoin) → Résumé / Abstract → sommaire → liste des figures → liste des tableaux (selon besoin) → **introduction générale (début de pagination, page 1)** → chapitres → conclusion générale → **références bibliographiques (fin de pagination)** → annexes (non paginées).
Pages liminaires : `\liminaire{...}` (absentes du sommaire, qui commence par l'introduction générale) ; introduction et conclusion générales : `\partienonnumerotee{...}`.

**Introduction générale** en paragraphes (pas de listes), dans l'ordre : thématique (accroche) → présentation du sujet, intérêt et objectif pour l'organisme → problématique formulée en question → annonce du plan chapitre par chapitre.

**Chaque chapitre** : commence par `\chapintro{...}` (annonce du contenu) et finit par `\chapconclusion{...}` (récapitulatif + transition vers le chapitre suivant ; le dernier chapitre fait la transition vers la conclusion générale).

**Conclusion générale** : rappel des objectifs initiaux → résultats obtenus → limites et perspectives (un paragraphe d'apport personnel est permis pour un stage).

**Style** :
- Aucun point d'exclamation ; ton neutre et objectif.
- Présent de l'indicatif ; conditionnel présent pour les hypothèses.
- Chaque figure, tableau et code : `\caption`, `\label`, et renvoi `\ref` dans le texte.
- Acronymes présents dans la liste des abréviations.

## 4. Vérification avant de rendre

1. Compile dans le dossier de sortie : `.\compiler.ps1` (XeLaTeX + BibTeX, 3 passes, MiKTeX installe les paquets manquants). Corrige toute erreur.
2. Contrôles :
   - aucun `!` dans le texte rédigé des `Chapters/*.tex` (hors commandes LaTeX) ;
   - chaque `chapterN.tex` contient `\chapintro` et `\chapconclusion` ;
   - chaque `figure`/`table`/`lstlisting` a `\caption` + `\label`, et chaque label est référencé ;
   - toutes les clés de `refs.bib` sont citées, aucune citation indéfinie ;
   - liste des `\todo{}` restants.
3. Réponse courte : chemin du PDF, nombre de pages, plan, `\todo` restants, figures à fournir.
