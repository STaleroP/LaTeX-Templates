\ProvidesClass{UDarticle}[2025/10/14 Clase para reportes de laboratorio - UD]
\LoadClass{article}

% ======================================================
% ================ ENCODING AND FONTS ==================
% ======================================================
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{lmodern}

% ======================================================
% ====================== MATH ==========================
% ======================================================
\RequirePackage{amsfonts, amsmath, amssymb, amsthm}
\RequirePackage{mathrsfs}
\RequirePackage{xfrac}

% ======================================================
% ===================== TABLES =========================
% ======================================================
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{colortbl}
\RequirePackage{longtable}
\RequirePackage{makecell}
\RequirePackage{multicol, multirow}
\RequirePackage{tabularx}

% ======================================================
% ==================== LANGUAGE ========================
% ======================================================
\RequirePackage[spanish, es-noshorthands, english]{babel}
\RequirePackage{csquotes}

% ======================================================
% ================ LAYOUT AND GEOMETRY =================
% ======================================================
\RequirePackage{geometry}
\RequirePackage{parskip}
\RequirePackage{ragged2e}
\RequirePackage{titlesec}

% ======================================================
% ============= HEADERS AND FOOTERS ====================
% ======================================================
\RequirePackage{fancyhdr}

% ======================================================
% ============= FIGURES AND FLOATS =====================
% ======================================================
\RequirePackage{caption}
\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage{subcaption}
\RequirePackage{wrapfig}

% ======================================================
% ===================== COLOR ==========================
% ======================================================
\RequirePackage{xcolor}

% ======================================================
% ================ LISTS AND ENUMERATIONS ==============
% ======================================================
\RequirePackage{enumitem}

% ======================================================
% ================ UNITS AND SYMBOLS ===================
% ======================================================
\RequirePackage{gensymb}
\RequirePackage{siunitx}

% ======================================================
% ====================== TIKZ ==========================
% ======================================================
\RequirePackage{tikz}
    \usetikzlibrary{babel}

% ======================================================
% ================ PROGRAMMING TOOLS ===================
% ======================================================
\RequirePackage{etoolbox}
\RequirePackage{xparse}

% ======================================================
% ============= HYPERLINKS AND METADATA ================
% ======================================================
\RequirePackage[pdfusetitle, hidelinks, unicode]{hyperref}
\RequirePackage{hyperxmp}

% ======================================================
% ================ GENERAL CONFIGURATION ===============
% ======================================================

\usetikzlibrary{babel}
\pdfstringdefDisableCommands{
  \def\\{, }
  \def\thanks{}
}

% ======================================================
% ============== COLOR AND FONT OPTIONS ================
% ======================================================

\newbool{@color}
\newbool{@font}

\DeclareOption{color}{\booltrue{@color}}
\DeclareOption{mono}{\boolfalse{@color}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}

\ExecuteOptions{color}
\ProcessOptions\relax

% ======================================================
% ================ GRAPHICS CONFIGURATION ==============
% ======================================================

\graphicspath{{images/}}

% ======================================================
% ================= FONT CONFIGURATION =================
% ======================================================

\ifbool{@font}{
  \ClassInfo{UDarticle}{Using Cambria font}
  \setmainfont{Cambria}[
    Path = ./fonts/,
    Extension = .ttf,
    BoldFont = *-B,
    ItalicFont = *-I,
    BoldItalicFont = *-BI
  ]
}{
  \ClassInfo{UDarticle}{Using default LaTeX font}
}

% ======================================================
% ================= CUSTOM TITLE PAGE ==================
% ======================================================

\newbool{has@subject}
\boolfalse{has@subject}

\NewDocumentCommand{\subject}{ m }{
  \NewExpandableDocumentCommand{\@subject}{}{#1}
  \booltrue{has@subject}
}

\newlength{\shieldheight}
\setlength{\shieldheight}{2.2cm}
\newcommand{\@shield}{shields/horizontal.pdf}

\newcommand{\@maketitleappend}{}

\NewDocumentCommand{\appendtomaketitle}{ m }{
  \appto\@maketitleappend{\begingroup#1\endgroup}
}

\renewcommand{\@maketitle}{
  \begin{center}
    \vspace*{0.05\shieldheight}
    \raisebox{-0.5\shieldheight}{\includegraphics[height=1.1\shieldheight]{\@shield}}
    \notbool{has@subject}{}{
      \hspace{\shieldheight}
      \begin{tabular}{@{}>{\Large}l@{}}
        \textit{\large{\@subject}}\\
        \textit{\normalsize{Programa Académico de Física}}\\
        \textit{\small{Facultad de Ciencias Matemáticas y Naturales}}
      \end{tabular}
    }
    \\\vspace{0.15\shieldheight}
    \textbf{\huge \@title}\\[1em]
    \textit{\large{\@author}}\\[0.5em]
    \textit{\normalsize{\@date}}
  \end{center}
  \vspace{1em}
  \@maketitleappend
}

\renewcommand{\maketitle}{
  \@maketitle
  \@thanks
}

% ======================================================
% ================= SECTION FORMATTING =================
% ======================================================

\titleformat{\section}
  {\centering\normalfont\Large\bfseries}{\thesection.}{1ex}{\color{black}}

\titleformat{\subsection}
  {\normalfont\large\bfseries}{\thesubsection.}{1ex}{\color{black}}

\titleformat{\subsubsection}
  {\normalsize\bfseries}{\thesubsubsection.}{1ex}{\color{black}}

% ======================================================
% =================== BIBLIOGRAPHY =====================
% ======================================================

\RequirePackage{biblatex}
\addbibresource{biblio.bib}
