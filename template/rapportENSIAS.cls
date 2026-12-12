% Classe ENSIAS (gabarit officiel PFA/PFE), adaptée : XeLaTeX,
% pied de page et année paramétrables, logo de l'organisme d'accueil optionnel.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{rapportENSIAS}
\LoadClass[a4paper,12pt]{report}

\RequirePackage{iftex}
\ifXeTeX
  \RequirePackage{fontspec}
  \RequirePackage[english,french]{babel}
\else
  \RequirePackage[english,french]{babel}
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
\fi

\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage[section]{placeins}
\RequirePackage{mathtools}
\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage[justification=centering]{caption}
\RequirePackage{subcaption}
\RequirePackage{tabularx} % tableaux à la largeur du texte : tabularx{\linewidth}{|l|X|}
\RequirePackage{fancyhdr}
\RequirePackage{url}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[left=2.5cm,right=2.5cm,top=2cm,bottom=3.5cm]{geometry}

\titleformat{\chapter}[display]
  {\normalfont\huge\bfseries}{\chaptertitlename\ \thechapter}{20pt}{\Huge}
\titlespacing*{\chapter}{0pt}{-10pt}{10pt}
\titleformat{\section}{\normalfont\Large\bfseries}{\thesection}{1em}{}

\addto\captionsfrench{%
  \renewcommand{\bibname}{Références bibliographiques}%
  \renewcommand{\listfigurename}{Liste des figures}%
  \renewcommand{\listtablename}{Liste des tableaux}%
  \renewcommand{\tablename}{Tableau}}

%-------------------- Informations du rapport ----------------------
\newcommand{\sujet}[1]{\renewcommand{\sujet}{#1}}            % ex. Rapport du Stage de première Année
\newcommand{\titre}[1]{\renewcommand{\titre}{#1}}
\newcommand{\enseignant}[1]{\renewcommand{\enseignant}{#1}}  % encadrement
\newcommand{\eleves}[1]{\renewcommand{\eleves}{#1}}
\newcommand{\jury}[1]{\renewcommand{\jury}{#1}}
\newcommand{\libelleEleves}{Élève :}                          % \renewcommand -> Élèves : si plusieurs
\newcommand{\piedgauche}{Rapport de Projet}                   % pied de page gauche
\newcommand{\annee}{2025-2026}
\newcommand{\logoorganisme}{}                                 % ex. logos/organisme.png

\newcommand{\fairemarges}{
    \fancyhf{}
    \fancyheadoffset{1cm}
    \setlength{\headheight}{1.5cm}
    \fancyfoot[C]{\thepage}
    \renewcommand{\headrulewidth}{1pt}
    \renewcommand{\footrulewidth}{1pt}
    \fancyfoot[L]{\piedgauche}
    \fancyfoot[R]{\annee}
    \fancyhead[L]{\nouppercase{\leftmark}}
    \fancyhead[R]{}
    \pagestyle{fancy}
    \fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thepage}%
      \fancyfoot[L]{\piedgauche}\fancyfoot[R]{\annee}}
}

\newcommand{\fairepagedegarde}{
\begin{titlepage}
    \centering
    \includegraphics[width=0.3\textwidth]{logos/ensias.png}\hfill
    \ifx\logoorganisme\empty
      \includegraphics[width=0.3\textwidth]{logos/um5logo.png}%
    \else
      \includegraphics[width=0.18\textwidth]{\logoorganisme}%
    \fi\par\vspace{1cm}
    {\scshape\LARGE École Nationale Supérieure d'Informatique et d'Analyse des Systèmes - Rabat \par}
    \vspace{1.5cm}
    {\scshape\Large \sujet \par}
    \vspace{1cm}
    \rule{\linewidth}{0.2 mm} \par \vspace{0.4cm}
    {\huge\bfseries \titre \par}
    \rule{\linewidth}{0.2 mm} \par \vspace{2.5cm}
    \begin{minipage}{0.5\textwidth}
        \begin{flushleft} \large \textbf{\libelleEleves}\par \eleves\par \end{flushleft}
    \end{minipage}
    ~
    \begin{minipage}{0.4\textwidth}
        \begin{flushright} \large \textbf{Encadrement :}\par \enseignant\par \end{flushright}
    \end{minipage}
    \par
    \begin{minipage}{0.4\textwidth}
        \begin{center} \large \textbf{Jury :}\par \jury\par \end{center}
    \end{minipage}
    \vfill
    {\large Année Universitaire \annee\par}
\end{titlepage}
}

% Pages liminaires non numérotées ; la numérotation démarre à l'introduction générale
% (hors sommaire : le sommaire commence à l'introduction générale)
\newcommand{\liminaire}[1]{\chapter*{#1}\markboth{#1}{}\thispagestyle{empty}}
\newcommand{\debutpagination}{\cleardoublepage\pagenumbering{arabic}\pagestyle{fancy}}
\newcommand{\finpagination}{\cleardoublepage\pagenumbering{gobble}}
\newcommand{\partienonnumerotee}[1]{\chapter*{#1}\addcontentsline{toc}{chapter}{#1}\markboth{#1}{}}

% Introduction / conclusion obligatoires de chaque chapitre (guide ENSIAS)
\newcommand{\chapintro}[1]{\section*{Introduction}#1}
\newcommand{\chapconclusion}[1]{\section*{Conclusion}#1}

\newcommand{\todo}[1]{\textcolor{red}{[À COMPLÉTER : #1]}}
\RequirePackage{xcolor}
