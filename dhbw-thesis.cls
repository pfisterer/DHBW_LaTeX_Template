%% dhbw-thesis.cls -- LaTeX-Klasse für Projekt-, Studien-, Bachelor- und Masterarbeiten an der DHBW
%%
%% Copyright 2015-2026 Bernhard Drabant, Dennis Pfisterer, Julian Reichwald und Mitwirkende (siehe NOTICE)
%% Lizenz: Apache License 2.0 (siehe LICENSE)
%%
%% Diese Datei muss normalerweise NICHT geändert werden. Die Angaben zur Arbeit gehören in metadata.tex, die Texte in chapters/. Die Optionen der Klasse stehen in der Zeile \documentclass in main.tex, z. B.:
%%
%%   \documentclass[lang=de, type=bachelorarbeit, sperrvermerk=false]{dhbw-thesis}
%%
%% Optionen (Standardwert in Klammern):
%%   lang=de|en                  Sprache von Titelseite, Erklärung, Verzeichnisnamen und Silbentrennung (de)
%%   type=projektarbeit|studienarbeit|bachelorarbeit|masterarbeit   Art der Arbeit (bachelorarbeit)
%%   sperrvermerk=true|false     Sperrvermerk ausgeben (false)
%%   font=sans|serif             Grundschrift ohne oder mit Serifen (sans)
%%   citestyle=<biblatex-Stil>   Zitierstil, z. B. numeric, ieee, alphabetic, authoryear, apa (numeric)
%%   autocite=inline|footnote    Wie \autocite zitiert (inline)
%%   markdown=auto|true|false    Markdown-Dateien über \dhbwmarkdown einbinden; auto = nur wenn LuaLaTeX oder Shell-Escape verfügbar ist (auto)
%%   index=true|false            Stichwortverzeichnis erzeugen (false)
%% Alle anderen Optionen gehen an die KOMA-Script-Klasse scrreprt, z. B. fontsize=11pt, twoside oder BCOR=8mm.

\NeedsTeXFormat{LaTeX2e}[2022-11-01]
\ProvidesClass{dhbw-thesis}[2026/12/11 v2.0.0-dev Vorlage fuer wissenschaftliche Arbeiten an der DHBW]

%% ---------------------------------------------------------------------------
%% Hilfsmakros
%% ---------------------------------------------------------------------------
% \dhbw@ifempty{\makro}{wenn leer}{sonst}
\newcommand\dhbw@ifempty[1]{\expandafter\ifx\expandafter\relax\detokenize\expandafter{#1}\relax\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}
% \dhbw@ifequal{\makro}{Text}{wenn gleich}{sonst}
\newcommand\dhbw@ifequal[2]{\edef\dhbw@tempa{\detokenize\expandafter{#1}}\edef\dhbw@tempb{\detokenize{#2}}\ifx\dhbw@tempa\dhbw@tempb\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}

%% ---------------------------------------------------------------------------
%% Klassenoptionen
%% ---------------------------------------------------------------------------
\newcommand*\dhbw@lang{de}
\newcommand*\dhbw@type{bachelorarbeit}
\newcommand*\dhbw@font{sans}
\newcommand*\dhbw@citestyle{numeric}
\newcommand*\dhbw@autocite{inline}
\newcommand*\dhbw@markdownmode{auto}
\newcommand*\dhbw@komaoptions{}
\newif\ifdhbw@sperrvermerk
\newif\ifdhbw@index

\DeclareKeys[dhbw]{
  lang.store           = \dhbw@lang,
  type.store           = \dhbw@type,
  sperrvermerk.if      = dhbw@sperrvermerk,
  font.store           = \dhbw@font,
  citestyle.store      = \dhbw@citestyle,
  autocite.store       = \dhbw@autocite,
  markdown.store       = \dhbw@markdownmode,
  index.if             = dhbw@index,
}
% Unbekannte Optionen werden an scrreprt durchgereicht.
\DeclareUnknownKeyHandler[dhbw]{\edef\dhbw@komaoptions{\dhbw@komaoptions,\CurrentOption}}
\ProcessKeyOptions[dhbw]
\dhbw@ifempty{\dhbw@markdownmode}{\def\dhbw@markdownmode{true}}{}

\dhbw@ifequal{\dhbw@lang}{de}{}{\dhbw@ifequal{\dhbw@lang}{en}{}{\ClassError{dhbw-thesis}{Unbekannte Sprache `\dhbw@lang'}{Erlaubt sind lang=de oder lang=en.}\def\dhbw@lang{de}}}
\dhbw@ifequal{\dhbw@font}{sans}{}{\dhbw@ifequal{\dhbw@font}{serif}{}{\ClassError{dhbw-thesis}{Unbekannte Schrift `\dhbw@font'}{Erlaubt sind font=sans oder font=serif.}}}

%% ---------------------------------------------------------------------------
%% Basisklasse KOMA-Script scrreprt
%% ---------------------------------------------------------------------------
% TODO(DHBW-Richtlinien): Schriftgröße 12pt und halbzeiliger Absatzabstand stammen aus der bisherigen Vorlage. Bitte mit den aktuellen Vorgaben abgleichen.
\edef\dhbw@tempa{\noexpand\LoadClass[fontsize=12pt,parskip=half,listof=totoc,toc=bibliography,numbers=noenddot\dhbw@komaoptions]{scrreprt}}
\dhbw@tempa

% Satzspiegel: Die bisherige Vorlage setzte die Ränder hart (Textblock 159 mm x 251 mm). Hier wird derselbe Textblock über typearea gesetzt, Kopf- und Fußzeile liegen außerhalb.
% TODO(DHBW-Richtlinien): Seitenränder prüfen.
\areaset{159mm}{251mm}
\setlength{\headheight}{18pt}% Platz für die Kopfzeile, sonst warnt scrlayer-scrpage

%% ---------------------------------------------------------------------------
%% Sprache und Schrift
%% ---------------------------------------------------------------------------
\RequirePackage{iftex}
\RequirePackage{shellesc}
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \RequirePackage{lmodern}
\else
  \RequirePackage{fontspec}% Latin Modern ist bei LuaLaTeX und XeLaTeX voreingestellt
\fi
% TODO(DHBW-Richtlinien): Schriftart. Die bisherige Vorlage setzte eine serifenlose Schrift; font=serif schaltet auf eine Serifenschrift um.
\dhbw@ifequal{\dhbw@font}{sans}{\renewcommand*\familydefault{\sfdefault}}{}
% Die serifenlose Latin Modern hat keine Kapitälchen; statt einer Warnung wird still die normale Form verwendet.
\dhbw@ifequal{\dhbw@font}{sans}{\AtBeginDocument{\DeclareFontShape{\encodingdefault}{lmss}{m}{sc}{<->ssub*lmss/m/n}{}\DeclareFontShape{\encodingdefault}{lmss}{bx}{sc}{<->ssub*lmss/bx/n}{}}}{}
\RequirePackage{microtype}

\dhbw@ifequal{\dhbw@lang}{en}%
  {\def\dhbw@babel{ngerman,english}\def\dhbw@mainlang{english}}%
  {\def\dhbw@babel{english,ngerman}\def\dhbw@mainlang{ngerman}}
\edef\dhbw@tempa{\noexpand\RequirePackage[\dhbw@babel]{babel}}\dhbw@tempa
\RequirePackage[autostyle]{csquotes}

%% ---------------------------------------------------------------------------
%% Pakete für Inhalte
%% ---------------------------------------------------------------------------
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{graphicx}
\graphicspath{{images/}}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{caption}
\RequirePackage{setspace}
\RequirePackage{xcolor}
\RequirePackage{listings}
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
\dhbw@ifequal{\dhbw@font}{sans}{\algrenewcommand\textproc{\textsf}}{}% die serifenlose Latin Modern hat keine Kapitälchen
\RequirePackage{scrhack}% verbindet float (algorithm) und listings mit den Verzeichnissen von KOMA-Script
\RequirePackage[printonlyused]{acronym}

% Literaturverzeichnis mit biblatex und biber
% TODO(DHBW-Richtlinien): Zitierstil (bisher numeric, inline) mit der Betreuung abstimmen; umschalten mit der Option citestyle.
\edef\dhbw@tempa{\noexpand\RequirePackage[backend=biber,style=\dhbw@citestyle,autocite=\dhbw@autocite]{biblatex}}\dhbw@tempa
\DefineBibliographyStrings{ngerman}{andothers={{et\,al\adddot}},bibliography={Literaturverzeichnis},references={Literaturverzeichnis}}
\setlength{\bibparsep}{0.5\parskip}

\ifdhbw@index
  \RequirePackage{imakeidx}
  \makeindex[intoc]
\else
  \providecommand*\printindex{}
\fi

\edef\dhbw@tempa{\noexpand\RequirePackage[\dhbw@mainlang]{varioref}}\dhbw@tempa
\RequirePackage[hidelinks,bookmarksnumbered]{hyperref}

%% ---------------------------------------------------------------------------
%% Markdown (optional)
%% ---------------------------------------------------------------------------
\newif\ifdhbw@markdown
\dhbw@ifequal{\dhbw@markdownmode}{false}{}{%
  \ifLuaTeX
    \dhbw@markdowntrue
  \else
    \ifnum\ShellEscapeStatus=1
      \dhbw@markdowntrue
    \else
      \dhbw@ifequal{\dhbw@markdownmode}{auto}%
        {\ClassWarningNoLine{dhbw-thesis}{Markdown-Dateien werden übersprungen. Mit pdfLaTeX braucht das Paket markdown Shell-Escape (-shell-escape), mit LuaLaTeX nicht}}%
        {\ClassError{dhbw-thesis}{Option markdown=true braucht LuaLaTeX oder pdfLaTeX mit -shell-escape}{Abhilfe: mit LuaLaTeX kompilieren (latexmk ohne -pdf) oder Shell-Escape aktivieren. Auf Overleaf ist Shell-Escape aktiv.}}%
    \fi
  \fi
}
\ifdhbw@markdown
  \RequirePackage[citations,pipeTables,tableCaptions,fencedCode,notes,inlineNotes,smartEllipses,headerAttributes,rawAttribute,tightLists=false]{markdown}% tightLists=false: Listen wie in LaTeX setzen (enge Listen bräuchten enumitem und scheitern mit \DocumentMetadata)
  % Codeblöcke mit Sprachangabe (```python) werden wie andere Quelltexte mit listings gesetzt.
  \newcommand*\dhbw@mdcode[2]{\def\dhbw@tempb{#2}\ifx\dhbw@tempb\@empty\lstinputlisting{#1}\else\lstinputlisting[language=#2]{#1}\fi}
  \markdownSetup{renderers={inputFencedCode={\dhbw@mdcode{#1}{#2}}}}
  \newcommand*\dhbwmarkdown[1]{\markdownInput{#1}}
\else
  \newcommand*\dhbwmarkdown[1]{\ClassWarningNoLine{dhbw-thesis}{Markdown-Datei #1 übersprungen (siehe Option markdown)}}
\fi

%% ---------------------------------------------------------------------------
%% Angaben zur Arbeit: \dhbwset{Schlüssel=Wert, ...} in metadata.tex
%% ---------------------------------------------------------------------------
\newcommand*\dhbw@art{}
\newcommand*\dhbw@titel{}
\newcommand*\dhbw@untertitel{}
\newcommand*\dhbw@autor{}
\newcommand*\dhbw@matrikelnummer{}
\newcommand*\dhbw@kurs{}
\newcommand*\dhbw@standort{}
\newcommand*\dhbw@studiengang{}
\newcommand*\dhbw@studienrichtung{}
\newcommand*\dhbw@studiengangsleitung{}
\newcommand*\dhbw@firma{}
\newcommand*\dhbw@abteilung{}
\newcommand*\dhbw@firmenbetreuer{}
\newcommand*\dhbw@betreuer{}
\newcommand*\dhbw@gutachter{}
\newcommand*\dhbw@bearbeitungszeitraum{}
\newcommand*\dhbw@abgabedatum{}
\newcommand*\dhbw@firmenlogo{firmenlogo.jpg}
\newcommand*\dhbw@hochschullogo{dhbw-logo.pdf}
\DeclareKeys[dhbwmeta]{
  art.store                  = \dhbw@art,
  titel.store                = \dhbw@titel,
  title.store                = \dhbw@titel,
  untertitel.store           = \dhbw@untertitel,
  subtitle.store             = \dhbw@untertitel,
  autor.store                = \dhbw@autor,
  author.store               = \dhbw@autor,
  matrikelnummer.store       = \dhbw@matrikelnummer,
  kurs.store                 = \dhbw@kurs,
  standort.store             = \dhbw@standort,
  location.store             = \dhbw@standort,
  studiengang.store          = \dhbw@studiengang,
  studienrichtung.store      = \dhbw@studienrichtung,
  studiengangsleitung.store  = \dhbw@studiengangsleitung,
  firma.store                = \dhbw@firma,
  company.store              = \dhbw@firma,
  abteilung.store            = \dhbw@abteilung,
  firmenbetreuer.store       = \dhbw@firmenbetreuer,
  betreuer.store             = \dhbw@betreuer,
  gutachter.store            = \dhbw@gutachter,
  bearbeitungszeitraum.store = \dhbw@bearbeitungszeitraum,
  abgabedatum.store          = \dhbw@abgabedatum,
  firmenlogo.store           = \dhbw@firmenlogo,
  hochschullogo.store        = \dhbw@hochschullogo,
}
\newcommand\dhbwset[1]{\SetKeys[dhbwmeta]{#1}}
% Zum Weiterverwenden im eigenen Text
\newcommand*\dhbwtitel{\dhbw@titel}
\newcommand*\dhbwautor{\dhbw@autor}
\newcommand*\dhbwlang{\dhbw@lang}% de oder en, z. B. für \input{chapters/\dhbwlang/...}
% Titel, Autor und Sprache für die PDF-Eigenschaften (mit \DocumentMetadata auch in den XMP-Metadaten für PDF/A). pdflang braucht einen expandierbaren Wert; \dhbw@lang ist oben auf de oder en geprüft.
\AtBeginDocument{\hypersetup{pdftitle={\dhbw@titel},pdfauthor={\dhbw@autor},pdfsubject={\dhbw@typename},pdflang={\dhbw@lang}}}

%% ---------------------------------------------------------------------------
%% Sprachabhängige Texte aus lang/de.tex bzw. lang/en.tex
%% ---------------------------------------------------------------------------
\input{lang/\dhbw@lang.tex}
\ifcsname dhbw@typename@\dhbw@type\endcsname\else
  \ClassError{dhbw-thesis}{Unbekannte Art der Arbeit `\dhbw@type'}{Erlaubt sind type=projektarbeit, studienarbeit, bachelorarbeit oder masterarbeit. Eine abweichende Bezeichnung lässt sich in metadata.tex mit art={...} setzen.}
  \def\dhbw@type{bachelorarbeit}
\fi
\newcommand*\dhbw@typename{\dhbw@ifempty{\dhbw@art}{\csname dhbw@typename@\dhbw@type\endcsname}{\dhbw@art}}

\renewcommand*\lstlistingname{\dhbw@lstlistingname}
\renewcommand*\lstlistlistingname{\dhbw@lstlistlistingname}
\floatname{algorithm}{\dhbw@algorithmname}
\renewcommand*\listalgorithmname{\dhbw@listalgorithmname}
\newcommand*\algorithmautorefname{\dhbw@algorithmname}
\providecommand*\lstlistingautorefname{\lstlistingname}
\newcommand*\acronymsname{\dhbw@acronymsname}
\newcommand*\dhbwabstractname{\dhbw@abstractname}
\newcommand*\dhbwdanksagungname{\dhbw@danksagungname}

%% ---------------------------------------------------------------------------
%% Kopf- und Fußzeilen, Verzeichnisse, Quelltexte
%% ---------------------------------------------------------------------------
\RequirePackage[automark]{scrlayer-scrpage}
\clearpairofpagestyles
\renewcommand*\chaptermarkformat{}
\ohead{\headmark}
\ofoot*{\pagemark}
\RedeclareSectionCommand[beforeskip=0pt]{chapter}

\setuptoc{lol}{totoc}
\setuptoc{loa}{totoc}

\lstset{
  numbers=left,
  numberstyle=\tiny,
  captionpos=b,
  basicstyle=\ttfamily\small,
  keywordstyle=\bfseries,
  commentstyle=\itshape\color{black!60},
  breaklines=true,
  columns=fullflexible,
  keepspaces=true,
  showstringspaces=false,
  frame=tb,
  upquote=true,
  literate={ä}{{\"a}}1 {ö}{{\"o}}1 {ü}{{\"u}}1 {Ä}{{\"A}}1 {Ö}{{\"O}}1 {Ü}{{\"U}}1 {ß}{{\ss}}1,
}

%% ---------------------------------------------------------------------------
%% Gliederung: \frontmatter, \mainmatter, \appendix, \backmatter
%% ---------------------------------------------------------------------------
\newcommand*\frontmatter{\cleardoublepage\pagenumbering{roman}\ihead{}}
\newcommand*\mainmatter{\cleardoublepage\pagenumbering{arabic}\ihead{\chaptername~\thechapter}}
\g@addto@macro\appendix{\ihead{}\addtocontents{toc}{\protect\addvspace{1.5em}{\protect\usekomafont{chapterentry}\appendixname\par}}}
\newcommand*\backmatter{\cleardoublepage\ihead{}}

%% ---------------------------------------------------------------------------
%% Titelseite, Ehrenwörtliche Erklärung, Sperrvermerk
%% ---------------------------------------------------------------------------
% Eine Zeile im Angabenblock der Titelseite; leere Angaben werden weggelassen.
\newcommand\dhbw@row[2]{\dhbw@ifempty{#2}{}{#1: & #2\\[1.5mm]}}
\newcommand\dhbw@logo[2]{\dhbw@ifempty{#2}{}{\includegraphics[#1]{#2}}}

% TODO(DHBW-Richtlinien): Aufbau, Pflichtangaben und Logos der Titelseite stammen aus der bisherigen Vorlage. Mit den Vorgaben des Studiengangs abgleichen.
\renewcommand*\maketitle{%
  \pagenumbering{Alph}% eigene Seitennamen für die Titelseite, damit hyperref sie nicht mit Seite 1 verwechselt
  \begin{titlepage}
    \sffamily
    \noindent\dhbw@logo{height=22mm}{\dhbw@firmenlogo}\hfill\dhbw@logo{height=24mm}{\dhbw@hochschullogo}\par
    \vspace{1em}
    \begin{center}
      {\large\dhbw@university\dhbw@ifempty{\dhbw@standort}{}{\ \dhbw@standort}\par}
      \vspace{4em}
      {\large\bfseries\dhbw@typename\par}
      \vspace{6mm}
      {\Large\bfseries\dhbw@titel\par}
      \dhbw@ifempty{\dhbw@untertitel}{}{\vspace{3mm}{\large\dhbw@untertitel\par}}
      \vspace{1.5cm}
      \dhbw@ifempty{\dhbw@studiengang}{}{{\large\bfseries\dhbw@label@studiengang\ \dhbw@studiengang\par}\vspace{6mm}}
      \dhbw@ifempty{\dhbw@studienrichtung}{}{{\bfseries\dhbw@label@studienrichtung\ \dhbw@studienrichtung\par}}
      \vfill
      \begin{minipage}{\textwidth}
        \noindent\begin{tabular}{@{}l@{\hspace{0.85cm}}l@{}}
          \dhbw@row{\dhbw@label@autor}{\dhbw@autor}
          \dhbw@row{\dhbw@label@matrikelnummer}{\dhbw@matrikelnummer}
          \dhbw@row{\dhbw@label@firma}{\dhbw@firma}
          \dhbw@row{\dhbw@label@abteilung}{\dhbw@abteilung}
          \dhbw@row{\dhbw@label@kurs}{\dhbw@kurs}
          \dhbw@row{\dhbw@label@studiengangsleitung}{\dhbw@studiengangsleitung}
          \dhbw@row{\dhbw@label@betreuer}{\dhbw@betreuer}
          \dhbw@row{\dhbw@label@firmenbetreuer}{\dhbw@firmenbetreuer}
          \dhbw@row{\dhbw@label@gutachter}{\dhbw@gutachter}
          \dhbw@row{\dhbw@label@bearbeitungszeitraum}{\dhbw@bearbeitungszeitraum}
          \dhbw@row{\dhbw@label@abgabedatum}{\dhbw@abgabedatum}
        \end{tabular}
      \end{minipage}
    \end{center}
  \end{titlepage}%
}

% Ehrenwörtliche Erklärung. Der Wortlaut steht in lang/de.tex bzw. lang/en.tex.
\newcommand*\dhbwerklaerung{%
  \chapter*{\dhbw@erklaerungname}
  \dhbw@erklaerungtext
  \par\vspace{3cm}
  \noindent\dhbw@label@ortdatum\hfill\dhbw@autor
  \cleardoublepage
}

% Sperrvermerk, nur mit der Klassenoption sperrvermerk=true. Der Wortlaut steht in lang/de.tex bzw. lang/en.tex.
\newcommand*\dhbwsperrvermerk{%
  \ifdhbw@sperrvermerk
    \chapter*{\dhbw@sperrvermerkname}
    \dhbw@sperrvermerktext
    \cleardoublepage
  \fi
}

\endinput
