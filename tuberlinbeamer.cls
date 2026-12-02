%
% In dieser Datei fehlen noch ein paar erklaerende Kommentare
%
\ProvidesClass{tuberlinbeamer}
\newcounter{deko}
\setcounter{deko}{0}
\DeclareOption{nikePicture}{\def\FileName{tubNike}\setcounter{deko}{1}}
\DeclareOption{buildingPicture}{\def\FileName{tubBuilding}\setcounter{deko}{2}}
\DeclareOption{viewPicture}{\def\FileName{tubView}\setcounter{deko}{3}}
\DeclareOption{noPicture}{\def\Filename{}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax
\LoadClass[xcolor=table,hyperref={bookmarks},9pt,t]{beamer}  % pdfpagemode=FullScreen
\RequirePackage[scaled=0.85]{helvet}
\RequirePackage{xspace}
\RequirePackage{etoolbox}

\setlength{\unitlength}{1mm}
\newlength{\rand}
\setlength{\rand}{5mm}
% 128 mm x 96 mm

\xdefinecolor{TUred}{RGB}{197,14,31}
\xdefinecolor{grey}{RGB}{113,113,113}
\xdefinecolor{lightgrey}{RGB}{234,234,234}
\setbeamersize{text margin left=\rand, text margin right=\rand}

\newcommand*{\lengthinmm}[1]{\strip@pt\dimexpr0.351459804\dimexpr#1\relax\relax}
\newcommand{\smallcirc}{\begin{picture}(2,2)\put(1,0.9){\circle*{0.88}}\end{picture}}
\newcommand{\nikePicture}{\def\FileName{tubNike}\setcounter{deko}{1}}
\newcommand{\buildingPicture}{\def\FileName{tubBuilding}\setcounter{deko}{2}}
\newcommand{\viewPicture}{\def\FileName{tubView}\setcounter{deko}{3}}
\newcommand{\smallHead}{\setcounter{deko}{0}}
\newcommand{\emptyHead}{\setcounter{deko}{-1}}
\newcommand{\pagename}{Seite} % Definition wird vom babel-Paket ueberschrieben

\linespread{1.0}
\newcommand{\emptyCommand}{}
\newcommand{\pathtologo}{TU_Logo_lang_4c_rot}
\newcommand{\pathtomylogo}{}

\setbeamertemplate{title page}{%
	\thispagestyle{empty}
	\vspace{-\headheight}
	\hspace{-\rand}%
	\begin{picture}(100,93.6)
		\put(120,74){\includegraphics[width=30mm]{\pathtologo}}
		\put(-0.5,32){\ifnum\thedeko>0\color{TUred}\rule{\rand}{32mm}\fi}
		\put(5,32){\ifnum\thedeko>0\includegraphics[height=32mm,width=148mm]{\FileName}\fi}
		\put(5,8){\parbox[b][23mm][s]{148mm}{%
      \raggedright\vfill
      \usebeamerfont{title}\usebeamercolor[fg]{titlelike}{\inserttitle\par}
      \vfill
      \color{grey}\fontsize{8pt}{8pt}\selectfont\insertauthor%
			\ifdefempty{\insertinstitute}{}{~\textbar~\insertinstitute}%
			\ifdefempty{\insertsubtitle}{}{~\textbar~\insertsubtitle}\par%
      \vfill%
    }}
		\put(5,7.5){\ifx\pathtomylogo\emptyCommand%
      {\color{grey}{\rule{152mm}{0.5pt}}}
      \else{\color{grey}{\rule{152mm}{0.5pt}}}
      \fi}
	\end{picture}
}

\setbeamertemplate{headline}{%
	\begin{picture}(100,16)
		\put(-0.5,1){\ifnum\thedeko>0\color{TUred}\rule{\rand}{10mm}\fi}
		\put(5,1){\ifnum\thedeko>0\includegraphics[height=10mm,width=94mm]{\FileName_head}\fi}
		\put(135,1){\ifnum\thedeko>-1\includegraphics[width=18mm]{\pathtologo}\fi}
	\end{picture}
}

\setbeamertemplate{frametitle}{%
	\ifnum\thedeko<0
		\vspace{-12mm}
		\insertframetitle
	\fi
	\ifnum\thedeko=0
		\vspace{-5mm}
		\begin{picture}(0,0)
			\put(0,0){\parbox[b][10mm][b]{94mm}{\raggedright\insertframetitle\vphantom{Ag}}}
		\end{picture}
	\fi
	\ifnum\thedeko>0
		\insertframetitle
	\fi
\vspace{-1mm}
}

\setbeamertemplate{footline}{%
	\begin{picture}(100,12)
    \put(5,8.5){\rule{148mm}{0.5pt}}
    \put(5,2){\parbox[b][6mm][s]{95mm}{\fontsize{5pt}{5pt}\selectfont
      \raggedright\vfill
      \textbf{\insertshorttitle}~\textbar~\insertshortauthor
      \ifdefempty{\insertsubtitle}{}{~\textbar~\insertsubtitle}
      \vfill\vfill
      \pagename~\insertframenumber\par\vfill%
    }}%
    \put(152,1){\ifx\pathtomylogo\emptyCommand
      \else{\makebox[0mm][r]{\includegraphics[height=7mm]{\pathtomylogo}}}
      \fi}
  \end{picture}
}

\setbeamertemplate{navigation symbols}{}
\setbeamertemplate{background}{}
\setbeamertemplate{itemize item}{\smallcirc}
\setbeamertemplate{itemize subitem}{-}
\setbeamertemplate{itemize subsubitem}{\frqq}

\setbeamercolor{alerted text}{fg=TUred}
\setbeamercolor{block body}{bg=white}
\setbeamercolor{block body alerted}{bg=grey}
\setbeamercolor{block title}{bg=white,fg=grey}
\setbeamercolor{block title alerted}{bg=TUred,fg=white}
\setbeamercolor{block title example}{bg=TUred,fg=white}
\setbeamercolor{frametitle}{fg=TUred}
\setbeamercolor{item}{fg=black}
\setbeamercolor{navigation symbols}{fg=grey}
\setbeamercolor{section in toc}{fg=TUred}
\setbeamercolor{titlelike}{fg=TUred}
\setbeamercolor{footline}{fg=grey}


\setbeamerfont{block title}{size=\normalsize,series=\bfseries}
\setbeamerfont{block title alerted}{size=\normalsize}
\setbeamerfont{block title example}{size=\normalsize}
\setbeamerfont{alerted text}{series=\bfseries}
\setbeamerfont{titlelike}{}
\setbeamerfont{title}{size=\fontsize{12}{14}\selectfont}
\setbeamerfont{title in head}{series=\bfseries}
\setbeamerfont{frametitle}{size=\large}
\setbeamerfont{section in toc}{series=\bfseries}

\setbeamerfont*{itemize/enumerate body}{parent=normal text}
\setbeamerfont*{itemize/enumerate subbody}{parent=itemize/enumerate body}
\setbeamerfont*{itemize/enumerate subsubbody}{parent=itemize/enumerate body}

\renewcommand{\emph}{\textbf}
\renewcommand{\ttdefault}{lmtt}
\newcommand{\fazit}[1]{{\color{TUred}#1}\xspace}
