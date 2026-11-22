\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{upb-cn}[2026/11/22 Document class for UPB-CN student templates]

% ---------------------------------------------------------------------------
% Class options
% ---------------------------------------------------------------------------
% Font: times (default) or lmodern
\newif\ifupbcn@times
\newif\ifupbcn@fontsizeprovided
\upbcn@timestrue
\DeclareOption{times}{\upbcn@timestrue}
\DeclareOption{lmodern}{\upbcn@timesfalse}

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
\ifupbcn@times
    \RequirePackage{newtxtext}
    \renewcommand{\ttdefault}{lmtt}
    \RequirePackage{newtxmath}
\else
    \RequirePackage{lmodern}
\fi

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
\RequirePackage{titling}
\renewcommand{\maketitle}{%
    \par
    \begingroup
        \raggedright\sffamily
        {\huge\bfseries\headlinecolor\@title\par}%
        \vspace{10pt}%
        {\large\@author\par}%
    \endgroup
    \vspace{6pt}%
}

% ---------------------------------------------------------------------------
% Paragraph and line spacing
% ---------------------------------------------------------------------------
\setlength{\parindent}{0pt}
\setlength{\emergencystretch}{1.5em}
\linespread{1.1}
\setlength{\parskip}{5pt plus 2pt minus 2pt}
\setlength{\bigskipamount}{10pt}

% ---------------------------------------------------------------------------
% Sectioning
% ---------------------------------------------------------------------------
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

\setcounter{secnumdepth}{3}
\renewcommand{\section}{%
    \@startsection{section}{1}{0pt}{3ex plus 1ex minus .2ex}%
    {1ex plus .2ex}{\sffamily\Large\bfseries}%
}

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
    literate={ä}{{\"a}}1 {ö}{{\"o}}1 {ü}{{\"u}}1
        {Ä}{{\"A}}1 {Ö}{{\"O}}1 {Ü}{{\"U}}1 {ß}{{\ss}}1
}
