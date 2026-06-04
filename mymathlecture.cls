% =============================================================================
% mymathlecture.cls
% =============================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mymathlecture}[2026/06/04 Custom lecture class]

% -----------------------------------------------------------------------------
% Options
% -----------------------------------------------------------------------------
\newif\ifmml@slides
\newif\ifmml@handout
\newif\ifmml@nopause

\DeclareOption{slides}{%
\mml@slidestrue
\mml@handoutfalse
}

\DeclareOption{handout}{%
\mml@handouttrue
\mml@slidesfalse
}

\DeclareOption{nopause}{%
\mml@nopausetrue
}

\ExecuteOptions{handout}
\ProcessOptions\relax

% -----------------------------------------------------------------------------
% Load base class
% -----------------------------------------------------------------------------
\ifmml@slides
  \ifmml@nopause
    \LoadClass[aspectratio=169,handout]{beamer}
  \else
    \LoadClass[aspectratio=169]{beamer}
  \fi
\else
  \LoadClass[11pt]{article}
\fi

% -----------------------------------------------------------------------------
% Packages
% -----------------------------------------------------------------------------
\RequirePackage{amsmath,amssymb,amsthm}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{environ}
\RequirePackage{enumitem}
\RequirePackage{ifthen}

% -----------------------------------------------------------------------------
% Colors
% -----------------------------------------------------------------------------
\definecolor{solutionblue}{rgb}{0,0,0.45}

% -----------------------------------------------------------------------------
% Metadata
% -----------------------------------------------------------------------------
\newcommand{\mml@title}{}
\newcommand{\mml@shorttitle}{}
\newcommand{\mml@subtitle}{}
\newcommand{\mml@author}{}
\newcommand{\mml@institute}{}
\newcommand{\mml@semester}{}

\newcommand{\lecturetitle}[2][]{%
\renewcommand{\mml@title}{#2}%
\if\relax\detokenize{#1}\relax
\renewcommand{\mml@shorttitle}{#2}%
\ifmml@slides
\title{#2}
\fi
\else
\renewcommand{\mml@shorttitle}{#1}%
\ifmml@slides
\title[#1]{#2}
\fi
\fi
}

\newcommand{\lecturesubtitle}[1]{%
\renewcommand{\mml@subtitle}{#1}%
\ifmml@slides
\subtitle{#1}
\fi
}

\newcommand{\lectureauthor}[1]{%
\renewcommand{\mml@author}{#1}%
\ifmml@slides
\author{#1}
\fi
}

\newcommand{\lectureinstitute}[1]{%
\renewcommand{\mml@institute}{#1}%
\ifmml@slides
\institute{#1}
\fi
}

\newcommand{\lecturesemester}[1]{%
\renewcommand{\mml@semester}{#1}%
\ifmml@slides
\date{#1}
\fi
}

% -----------------------------------------------------------------------------
% Title behavior
% -----------------------------------------------------------------------------
\ifmml@slides
\newcommand{\makemylecturetitle}{%
\begin{frame}
\titlepage
\end{frame}
}
\else
\newcommand{\makemylecturetitle}{}
\fi

% -----------------------------------------------------------------------------
% Pause command
% -----------------------------------------------------------------------------
\ifmml@slides
\newcommand{\Pause}{\pause}
\else
\newcommand{\Pause}{}
\fi

% -----------------------------------------------------------------------------
% Lecture frame environment
% -----------------------------------------------------------------------------
\ifmml@slides

\newenvironment{lectureframe}[1]
{%
\begin{frame}{#1}
}
{%
\end{frame}
}

\else

\newenvironment{lectureframe}[1]
{%
\section*{#1}
}
{}

\fi

% -----------------------------------------------------------------------------
% Example counter + environment
% -----------------------------------------------------------------------------
\newcounter{myexamplecounter}

\newenvironment{myexample}
{
\refstepcounter{myexamplecounter}

\ifmml@slides
\begin{block}{Example \themyexamplecounter}
\else
\par\medskip
\noindent\textbf{Example \themyexamplecounter. }\ignorespaces
\fi
}
{
\ifmml@slides
\end{block}
\else
\par\medskip
\fi
}

% -----------------------------------------------------------------------------
% Generic inline block environment
% -----------------------------------------------------------------------------
\newenvironment{myblock}[1]
{
\par\medskip
\noindent\textbf{#1. }\ignorespaces
}
{
\par\medskip
}

% -----------------------------------------------------------------------------
% Student workspace
% -----------------------------------------------------------------------------
\newcommand{\studentwork}[1][2in]
{
\ifmml@handout
\vspace*{#1}
\fi
}

% -----------------------------------------------------------------------------
% Solution toggle/environment
% -----------------------------------------------------------------------------
\newif\ifsolutions
\solutionsfalse

\newcommand{\showsolutions}{\solutionstrue}
\newcommand{\hidesolutions}{\solutionsfalse}

\makeatletter
\@ifundefined{solution}{%

\NewEnviron{solution}
{
\ifsolutions
\par\medskip
{\color{solutionblue}
\noindent\textbf{Solution. }\BODY}
\par\medskip
\fi
}

}{%

\RenewEnviron{solution}
{
\ifsolutions
\par\medskip
{\color{solutionblue}
\noindent\textbf{Solution. }\BODY}
\par\medskip
\fi
}

}
\makeatother

% -----------------------------------------------------------------------------
% Utility commands
% -----------------------------------------------------------------------------
\newcommand*{\vect}[1]{\mathbf{#1}}

\def\R{{\mathbb{R}}}
\def\C{{\mathbb{C}}}

\def\bb{\begin{bmatrix}}
\def\eb{\end{bmatrix}}

% enumerate continuation helpers
\newcounter{saveenumi}
\newcommand{\seti}{\setcounter{saveenumi}{\value{enumi}}}
\newcommand{\conti}{\setcounter{enumi}{\value{saveenumi}}}

% =============================================================================
% End of class file
% =============================================================================