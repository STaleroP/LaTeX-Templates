\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{poster}[2024/10/02 Plantilla para la entrega de póster Semana de las Ciencias]
% Cargar la clase base
\LoadClass{article}
% Paquetes requeridos
\RequirePackage[spanish]{babel}
\RequirePackage[utf8]{inputenc}
\RequirePackage[papersize={84.1cm,118.9cm}, left=2cm, right=2cm, top=-0.5cm, bottom=3cm]{geometry}  % Tamaño de papel y márgenes
\RequirePackage{graphicx}  % Para incluir imágenes
\RequirePackage{fancyhdr}  % Para encabezado y pie de página
\RequirePackage{tikz}      % Para posicionamiento absoluto del pie de página
\RequirePackage{anyfontsize}  % Para permitir cualquier tamaño de fuente
\RequirePackage{multicol}   % Para columnas múltiples
\RequirePackage{titlesec}  % Para personalizar los títulos de sección
\RequirePackage{lipsum}    % Para texto de ejemplo
\RequirePackage{parskip}   % Para interlineado y sangría de párrafos
\RequirePackage{changepage}    % Para modificar fragmentos de la página
\RequirePackage{xcolor}    % Para manejo de colores
\RequirePackage{etoolbox}    % Manejo de condicionales
\RequirePackage{environ}    % Manejo de entornos
\RequirePackage[compatibility=false]{caption}    % Manejo de caption
% ==============================
% ENCABEZADO Y PIE DE PÁGINA
% ==============================
\newcommand{\varnumero}{}
\newcommand{\numero}[1]{\global\def\varnumero{#1}}
% Desactivar reglas en encabezado y pie de página
\renewcommand{\headrulewidth}{0pt}  % Sin línea en el encabezado
\renewcommand{\footrulewidth}{0pt}  % Sin línea en el pie de página
% Limpiar encabezado y pie de página por defecto
\fancyhf{}
% Configuración del encabezado
\fancyhead[C]{%
    \begin{tikzpicture}[remember picture, overlay]
        % Fondo púrpura pastel
        \fill[blue!60]
        ([yshift=-10.5cm]current page.north west)
        rectangle
        (current page.north east);
        % Nodo para el escudo de la UD
        \node[anchor=north east, xshift=-20cm, yshift=-1.5cm] at (current page.north) {\includegraphics[scale=0.675]{shields/ud/ud-vertical-bw.pdf}};
        % Nodo para el escudo de la PUJ
        \node[anchor=north, xshift=-10cm, yshift=-1.75cm] at (current page.north) {\includegraphics[scale=0.6]{shields/puj/puj-vertical-w.pdf}};
        % Nodo para el escudo del capitulo
        \node[anchor=north, xshift=5cm, yshift=-2.25cm] at (current page.north) {\includegraphics[scale=0.6]{shields/ud-chapter/ud-chapter-vertical-w.pdf}};
        % Nodo para el escudo del semillero
        \node[anchor=north, xshift=20cm, yshift=-1.7cm] at (current page.north) {\includegraphics[scale=0.35]{shields/FB-MSC-w.pdf}};
        % Nodo para el número de póster
        \node[anchor=north east, xshift=-4.5cm, yshift=-5cm] at (current page.north east) {\textcolor{white}{\fontsize{50pt}{60pt}\selectfont \varnumero}};
    \end{tikzpicture}
}
% Configuración del pie de página
\fancyfoot[C]{%
  \begin{tikzpicture}[remember picture, overlay]

    % Imagen 1
    \node[anchor=south east, xshift=-20cm, yshift=1.25cm]
    at (current page.south)
    {\includegraphics[height=3.5cm]{shields/acolfisica.pdf}};

    % Imagen 2
    \node[anchor=south, xshift=-5.5cm, yshift=1.25cm]
    at (current page.south)
    {\includegraphics[height=3.5cm]{shields/png/USB.jpeg}};

    % Imagen 3
    \node[anchor=south, xshift=15cm, yshift=1.25cm]
    at (current page.south)
    {\includegraphics[height=3.5cm]{shields/png/RCO.jpeg}};

    % Imagen 4
    \node[anchor=south west, xshift=25cm, yshift=1.25cm]
    at (current page.south)
    {\includegraphics[height=5cm]{shields/png/Congreso.jpeg}};

  \end{tikzpicture}%
}
% Activar el estilo fancy para la página
\pagestyle{fancy}
% Ajustar la altura del encabezado y la separación del pie de página
\setlength{\headheight}{13cm}
\setlength{\footskip}{6cm}
% Configurar tamaños de sección sin numeración
\titleformat{\section}
  {\fontsize{45pt}{50pt}\selectfont\bfseries}{}{0pt}{}
\titleformat{\subsection}
  {\fontsize{40pt}{48pt}\selectfont\bfseries}{}{0pt}{}
\titleformat{\subsubsection}
  {\fontsize{35pt}{42pt}\selectfont\bfseries}{}{0pt}{}
% ==============================
% VARIABLES Y ENTORNOS DE USO
% ==============================
% Variables
\newcommand{\vartitulo}{}
\newcommand{\titulo}[1]{\global\def\vartitulo{#1}}
\newcommand{\varautores}{}
\newcommand{\autores}[1]{\global\def\varautores{#1}}
\newcommand{\varvinculacion}{}
\newcommand{\vinculacion}[1]{\global\def\varvinculacion{#1}}
\newcommand{\varcorreos}{}
\newcommand{\correos}[1]{\global\def\varcorreos{#1}}
% Entornos
\newcommand{\varresumen}{}
\newcommand{\varposter}{}
\NewEnviron{resumen}{\global\let\varresumen\BODY}
\NewEnviron{poster}{\global\let\varposter\BODY}

\DeclareCaptionFont{captionfont}{\fontsize{30}{36}\selectfont}
\captionsetup{font=captionfont}

% \newsavebox\foobox
% \newlength{\foodim}
% \newcommand{\slantbox}[2][0]{\mbox{%
%         \sbox{\foobox}{#2}%
%         \foodim=#1\wd\foobox
%         \hskip \wd\foobox
%         \hskip -0.5\foodim
%         \pdfsave
%         \pdfsetmatrix{1 0 #1 1}%
%         \llap{\usebox{\foobox}}%
%         \pdfrestore
%         \hskip 0.5\foodim
% }}
% \def\Laplace{\ThisStyle{\slantbox[-.45]{$\SavedStyle\mathscr{L}$}}}
% ==============================
% COMANDO DE IMPRESIÓN DEL PÓSTER
% ==============================
\newcommand{\print}{
\begin{center}
  \begin{minipage}{\dimexpr\textwidth\relax}
    \centering
  \fontsize{70pt}{84pt}\selectfont\bfseries
  \vartitulo
  \end{minipage}
\end{center}
\vspace{1cm}
\begin{center}
\fontsize{35pt}{42pt}\selectfont\bfseries
\varautores \\
\fontsize{32pt}{38.4pt}\selectfont\mdseries
\varvinculacion \\
\texttt{\varcorreos}
\rule{\linewidth}{0.4pt}\\
\end{center}
% \vspace{0.5cm}
\section{Resumen}
\fontsize{28pt}{34pt}\selectfont\mdseries
\varresumen
% \vspace{0.5cm}
\fontsize{30pt}{36pt}\selectfont
\setlength{\columnsep}{2.5cm}

\begin{multicols}{3}
\setlength{\parskip}{0.15cm}
\varposter
\end{multicols}
\vspace{12cm}
}