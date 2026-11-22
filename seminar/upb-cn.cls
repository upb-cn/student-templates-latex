\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{upb-cn}[2026/11/22 Document class for UPB-CN student templates]

% ---------------------------------------------------------------------------
% Class options
% ---------------------------------------------------------------------------
% Font: times (default), source, roboto, or lmodern
\newif\ifupbcn@source
\newif\ifupbcn@roboto
\newif\ifupbcn@times
\newif\ifupbcn@fontsizeprovided
\upbcn@timestrue
\DeclareOption{source}{\upbcn@sourcetrue\upbcn@robotofalse\upbcn@timesfalse}
\DeclareOption{roboto}{\upbcn@sourcefalse\upbcn@robototrue\upbcn@timesfalse}
\DeclareOption{times}{\upbcn@sourcefalse\upbcn@robotofalse\upbcn@timestrue}
\DeclareOption{lmodern}{\upbcn@sourcefalse\upbcn@robotofalse\upbcn@timesfalse}

% Font size: default to 11pt unless explicitly set in \documentclass
\DeclareOption{10pt}{\PassOptionsToClass{10pt}{report}\upbcn@fontsizeprovidedtrue}
\DeclareOption{11pt}{\PassOptionsToClass{11pt}{report}\upbcn@fontsizeprovidedtrue}
\DeclareOption{12pt}{\PassOptionsToClass{12pt}{report}\upbcn@fontsizeprovidedtrue}

% Document mode: plain document (default) or thesis
\newif\ifupbcn@thesis
\DeclareOption{thesis}{\upbcn@thesistrue}

% Language: English (default) or German (ngerman)
\newif\ifupbcn@german
\DeclareOption{ngerman}{\upbcn@germantrue}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

\ifupbcn@fontsizeprovided
    \LoadClass[a4paper,twoside]{report}
\else
    \LoadClass[a4paper,twoside,11pt]{report}
\fi
\raggedbottom
% With \raggedbottom, footnotes would follow right after the text on short
% pages; keep them at the bottom of the page (loaded before hyperref)
\RequirePackage[bottom]{footmisc}

\ifupbcn@thesis
    % Creative Commons icons (\ccbyncndeu) for the thesis copyright page
    \RequirePackage{ccicons}
    % Thesis metadata, shown on the thesis title page
    \DeclareRobustCommand*{\thesisdegree}[1]{\gdef\@thesisdegree{#1}}
    \DeclareRobustCommand*{\secondreviewer}[1]{\gdef\@secondreviewer{#1}}
    \DeclareRobustCommand*{\supervisors}[1]{\gdef\@supervisors{#1}}
    \DeclareRobustCommand*{\submissiondate}[1]{\gdef\@submissiondate{#1}}
\fi

% ---------------------------------------------------------------------------
% Page geometry and fonts
% ---------------------------------------------------------------------------

\RequirePackage[
  a4paper,
  margin=2cm,
  headheight=14pt,
  includeheadfoot
]{geometry}

\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\ifupbcn@source
    % Source Serif, Source Sans, and Source Code Pro for the text; math takes
    % its letters and digits from Source Serif (mathastext) and the remaining
    % symbols from newtxmath, whose weight matches Source Serif
    \RequirePackage{newtxmath}
    \RequirePackage{sourceserifpro}
    \RequirePackage{sourcesanspro}
    \RequirePackage{sourcecodepro}
    \RequirePackage[italic]{mathastext}
\else\ifupbcn@roboto
    % Roboto throughout, sans-serif: body text in Roboto Light (the light
    % option makes it the normal weight), bold and thus the headings in
    % Roboto Bold, and code in Roboto Mono; math takes its letters and
    % digits from Roboto Light (mathastext) and the remaining symbols from
    % newtxmath
    \RequirePackage{newtxmath}
    % The serif family is Roboto too (set before loading roboto, which
    % switches to the light weight while loading), so that nothing falls back
    % to a serif font, which has no light weight
    \renewcommand{\rmdefault}{Roboto-LF}
    \RequirePackage[sfdefault,light]{roboto}
    \RequirePackage[scaled=0.95]{roboto-mono}
    \RequirePackage[italic]{mathastext}
\else\ifupbcn@times
    \RequirePackage{newtxtext}
    \renewcommand{\ttdefault}{lmtt}
    \RequirePackage{newtxmath}
\else
    \RequirePackage{lmodern}
\fi\fi\fi

% ---------------------------------------------------------------------------
% Language
% ---------------------------------------------------------------------------
% German sets the hyphenation, the date, and the bibliography strings via
% babel
\ifupbcn@german
    \RequirePackage[ngerman]{babel}
    \RequirePackage{csquotes}
\fi

% ---------------------------------------------------------------------------
% Colors
% ---------------------------------------------------------------------------
\RequirePackage{graphicx,xcolor}
\RequirePackage{tikz}
\RequirePackage{titlesec}
% UPB blue is the only color the class defines; it is the accent for the
% title, links, and code keywords. Everything else is black or a gray
\definecolor{upb}{RGB}{26,34,164}
\newcommand{\headlinecolor}{\color{upb}}

% ---------------------------------------------------------------------------
% Bibliography
% ---------------------------------------------------------------------------
\RequirePackage[maxnames=999,minnames=999]{biblatex}
\ifupbcn@thesis
    \renewcommand{\bibsetup}{\thispagestyle{empty}\pagestyle{fancy}}
\else
    % \refname is "References" in English and "Literatur" in German
    \defbibheading{bibliography}[\refname]{%
        \section*{#1}%
        \markboth{#1}{#1}%
    }
\fi

% ---------------------------------------------------------------------------
% Hyperlinks
% ---------------------------------------------------------------------------
\RequirePackage{hyperref}
\urlstyle{tt}
\hypersetup{
    colorlinks=true,
    linkcolor=black,
    filecolor=black,
    citecolor=black,
    anchorcolor=upb,
    menucolor=black,
    runcolor=black,
    urlcolor=upb
}

% ---------------------------------------------------------------------------
% Headers and footers
% ---------------------------------------------------------------------------
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\pagestyle{fancy}
\fancyhf{}

\DeclareRobustCommand*{\lheader}[1]{\gdef\@lheader{#1}}
\DeclareRobustCommand*{\rheader}[1]{\gdef\@rheader{#1}}
\gdef\@lheader{}
\gdef\@rheader{}

\ifupbcn@thesis
    \renewcommand{\chaptermark}[1]{\markboth{\MakeUppercase{\thechapter.\ #1}}{}}
    \fancyhead[LE]{\leftmark}
    \fancyhead[RO]{\rightmark}
    \fancyfoot[LE,RO]{\normalsize\thepage}
\else
    \fancypagestyle{plain}{
        \fancyhf{}
        \fancyfoot[R]{\normalsize\thepage/\pageref{LastPage}}
        \renewcommand{\headrulewidth}{0pt}
    }
    \thispagestyle{plain}
    \fancyhead[LE,LO]{\@lheader}
    \fancyhead[RE,RO]{\@rheader}
    \fancyfoot[RE,RO]{\normalsize\thepage/\pageref{LastPage}}
\fi

% ---------------------------------------------------------------------------
% Title
% ---------------------------------------------------------------------------
% titling provides \thetitle, \theauthor, and \thedate, used e.g. on the
% thesis title and copyright pages; load it before \maketitle is redefined
\RequirePackage{titling}
% The inline title is about twice the body size (\huge, 20.7pt at 11pt) and
% clearly above the section headings (\Large); the author line follows in
% \large, all in the sans-serif heading font
\renewcommand{\maketitle}{%
    \par
    \begingroup
        \raggedright\sffamily
        {\huge\bfseries\headlinecolor\@title\par}%
        \vspace{10pt}%
        {\large\@author\par}%
    \endgroup
    % Little space here: a following \section adds its own space above
    \vspace{6pt}%
}

% ---------------------------------------------------------------------------
% Paragraph and line spacing
% ---------------------------------------------------------------------------
\setlength{\parindent}{0pt}
% Paragraphs that cannot be broken without overfull lines (e.g., with long
% \verb or \texttt items, or in a wider font) may stretch their interword
% spaces a little further; paragraphs that already fit are not affected
\setlength{\emergencystretch}{1.5em}
\linespread{1.1}
\setlength{\parskip}{5pt plus 2pt minus 2pt}
\setlength{\bigskipamount}{10pt}

% ---------------------------------------------------------------------------
% Sectioning
% ---------------------------------------------------------------------------
% Keep pages inserted by \cleardoublepage empty
\renewcommand{\cleardoublepage}{%
    \if@twoside
        \ifodd\c@page\else
            \thispagestyle{empty}\hbox{}\newpage
        \fi
    \fi
}

\titleformat{\chapter}[display]
{\cleardoublepage\Huge\color{black}\sffamily\bfseries\thispagestyle{empty}}
{
    \flushright%
    \begin{tikzpicture}%
        \draw[fill,color=upb] (0,0) rectangle (2cm, 2cm);%
        \draw[color=white] (1cm,1cm) node {\thechapter};%
    \end{tikzpicture}%
}
{0pt}
{\huge\flushright\color{upb}}
\titlespacing*{\chapter}{0pt}{0pt}{40pt}

% Headings step down from \Large (14.4pt at 11pt) over \large to the body
% size, never below it, with more space above a heading than below it so
% that it binds to its text; \parskip is added below each heading
\setcounter{secnumdepth}{3}
\renewcommand{\section}{%
    \@startsection{section}{1}{0pt}{3ex plus 1ex minus .2ex}%
    {1ex plus .2ex}{\sffamily\Large\bfseries}%
}
% Sections are numbered without a chapter prefix outside a thesis
\ifupbcn@thesis\else
    \renewcommand{\thesection}{\arabic{section}}
\fi

\renewcommand{\subsection}{%
    \@startsection{subsection}{2}{0pt}{2.5ex plus 1ex minus .2ex}%
    {.5ex plus .2ex}{\sffamily\large\bfseries}%
}

\renewcommand{\subsubsection}{%
    \@startsection{subsubsection}{3}{0pt}{2ex plus .5ex minus .2ex}%
    {.2ex plus .1ex}{\sffamily\normalsize\bfseries}%
}

% ---------------------------------------------------------------------------
% Lists, boxes, captions, and tables
% ---------------------------------------------------------------------------
\RequirePackage{booktabs}

\RequirePackage{enumitem}
\setlist[itemize,1]{nosep,label=\textbullet,left=1em}
\setlist[itemize,2]{nosep,label=-,left=1em}
\setlist[enumerate,1]{nosep,label=\arabic*.,left=1em}
\setlist[enumerate,2]{nosep,label=\alph*.,left=1em}

\RequirePackage{tcolorbox}
\newtcolorbox{notebox}[1][]{
  sharp corners,
  colback=gray!5!white,
  boxrule=0.5pt,
  #1
}

\RequirePackage[labelsep=colon,font=normal,labelfont=bf]{caption}

% ---------------------------------------------------------------------------
% Code listings
% ---------------------------------------------------------------------------
\RequirePackage{listings}
\RequirePackage{upquote}

\lstset{
    backgroundcolor=\color{gray!5},
    basicstyle=\small\ttfamily\linespread{1}\selectfont,
    breaklines=true,
    columns=fullflexible,
    upquote=true,
    keepspaces=true,
    showstringspaces=false,
    keywordstyle=\color{upb},
    identifierstyle=\color{black},
    commentstyle=\color{gray}\itshape,
    escapeinside={(*@}{@*)},
    % listings reads its input byte by byte; map the German umlauts so they
    % may appear in code, e.g., in comments or LaTeX examples
    literate={ä}{{\"a}}1 {ö}{{\"o}}1 {ü}{{\"u}}1
             {Ä}{{\"A}}1 {Ö}{{\"O}}1 {Ü}{{\"U}}1 {ß}{{\ss}}1
}
