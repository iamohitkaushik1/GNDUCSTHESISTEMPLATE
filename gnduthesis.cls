% ==============================================================================
% gnduthesis.cls - PhD Thesis Document Class
% Department of Computer Science, Guru Nanak Dev University, Amritsar
%
% Designed so scholars from the same department can directly use
% \documentclass{gnduthesis} with minimal configuration, without manually
% editing preamble or frontmatter boilerplate files.
% ==============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gnduthesis}[2026/11/25 v1.0 GNDU Department of Computer Science PhD Thesis Class]

% --- Class Options ---
\newif\if@gndu@natbib
\@gndu@natbibtrue
\def\@gndu@ptsize{12pt}
\def\@gndu@papersize{letterpaper}

\DeclareOption{10pt}{\def\@gndu@ptsize{10pt}}
\DeclareOption{11pt}{\def\@gndu@ptsize{11pt}}
\DeclareOption{12pt}{\def\@gndu@ptsize{12pt}}
\DeclareOption{letterpaper}{\def\@gndu@papersize{letterpaper}}
\DeclareOption{a4paper}{\def\@gndu@papersize{a4paper}}

\DeclareOption{natbib}{\@gndu@natbibtrue}
\DeclareOption{authoryear}{\@gndu@natbibtrue}
\DeclareOption{numeric}{\@gndu@natbibfalse}
\DeclareOption{cite}{\@gndu@natbibfalse}

% Forward any other options (e.g., oneside, twoside, draft) to report
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}

\ExecuteOptions{natbib}
\ProcessOptions\relax

\PassOptionsToClass{\@gndu@ptsize,\@gndu@papersize}{report}
\LoadClass{report}

% ==============================================================================
% CORE PACKAGES & ENGINE / FONT CONFIGURATION
% ==============================================================================
\RequirePackage{iftex}
\RequirePackage{etoolbox}
\RequirePackage{expl3}

% Page geometry: 1.35 in left margin for binding clearance; 1.0 in top/right/bottom
\RequirePackage[
    top=1.0in,
    bottom=1.0in,
    left=1.35in,
    right=1.0in,
    headheight=28pt,
    headsep=12pt
]{geometry}

% Line spacing: 1.5 line spacing per university thesis standard
\RequirePackage{setspace}
\onehalfspacing

% Fonts: Times New Roman for body text, Monotype Corsiva for running headers
% Automatic fallback when compiling with pdfLaTeX or when system fonts are absent
\ifPDFTeX
    \RequirePackage[T1]{fontenc}
    \RequirePackage{newtxtext}
    \newcommand{\headerfont}{\fontfamily{pzc}\selectfont\Large}
\else
    \RequirePackage{fontspec}
    \IfFontExistsTF{Times New Roman}{%
        \setmainfont{Times New Roman}%
    }{%
        \IfFontExistsTF{TeX Gyre Termes}{\setmainfont{TeX Gyre Termes}}{}%
    }
    \IfFontExistsTF{Monotype Corsiva}{%
        \newfontfamily\headerfont{Monotype Corsiva}%
    }{%
        \IfFontExistsTF{TeX Gyre Chorus}{%
            \newfontfamily\headerfont{TeX Gyre Chorus}%
        }{%
            \newcommand{\headerfont}{\itshape}%
        }%
    }
\fi

% Typography, lists, math, graphics
\RequirePackage{enumitem}
\RequirePackage{microtype}
\setlength{\emergencystretch}{2em}
\RequirePackage{amsmath}
\RequirePackage{amsfonts}
\RequirePackage{graphicx}
\RequirePackage{xcolor}

% Tables & Algorithms
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{longtable}
\RequirePackage{array}
\RequirePackage{rotating}
\RequirePackage{threeparttable}
\RequirePackage{makecell}
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}

% Captions: Table captions above, Figure captions below
\RequirePackage{caption}
\RequirePackage{subcaption}
\captionsetup[table]{position=above, labelfont=bf, font=small, skip=6pt}
\captionsetup[figure]{position=below, labelfont=bf, font=small, skip=6pt}

% Support both \begin{subfigure}{width}...\end{subfigure} (subcaption)
% and \subfigure[caption]{content} (legacy subfigure syntax, without tocloft/caption clashes)
\let\@gndu@orig@subfigure\subfigure
\def\@gndu@subfig@env{subfigure}
\def\@gndu@subfig@pendinglabel{}
\NewDocumentCommand{\@gndu@subfigure@cmd}{ o o m }{%
    \begingroup
        \gdef\@gndu@subfig@pendinglabel{}%
        \let\@gndu@saved@label\label
        \renewcommand{\label}[1]{\gdef\@gndu@subfig@pendinglabel{##1}}%
        \sbox\@tempboxa{#3}%
        \let\label\@gndu@saved@label
        \IfNoValueTF{#1}{%
            \ifdefempty{\@gndu@subfig@pendinglabel}{%
                \subcaptionbox{}{\usebox\@tempboxa}%
            }{%
                \subcaptionbox{\label{\@gndu@subfig@pendinglabel}}{\usebox\@tempboxa}%
            }%
        }{%
            \IfNoValueTF{#2}{%
                \ifdefempty{\@gndu@subfig@pendinglabel}{%
                    \subcaptionbox{#1}{\usebox\@tempboxa}%
                }{%
                    \subcaptionbox{#1\label{\@gndu@subfig@pendinglabel}}{\usebox\@tempboxa}%
                }%
            }{%
                \ifdefempty{\@gndu@subfig@pendinglabel}{%
                    \subcaptionbox[#1]{#2}{\usebox\@tempboxa}%
                }{%
                    \subcaptionbox[#1]{#2\label{\@gndu@subfig@pendinglabel}}{\usebox\@tempboxa}%
                }%
            }%
        }%
    \endgroup
}
\RenewDocumentCommand{\subfigure}{}{%
    \ifx\@currenvir\@gndu@subfig@env
        \expandafter\@gndu@orig@subfigure
    \else
        \expandafter\@gndu@subfigure@cmd
    \fi
}

% ==============================================================================
% CHAPTER & SECTION HEADINGS
% ==============================================================================
\RequirePackage{titlesec}

% Chapter title format: "Chapter X: Title" in Large Bold
\titleformat{\chapter}[block]
    {\normalfont\Large\bfseries\raggedright}
    {\chaptertitlename\ \thechapter:}
    {0.5em}
    {\Large\bfseries}
\titlespacing*{\chapter}{0pt}{0pt}{20pt}

% Section format
\titleformat{\section}
    {\normalfont\large\bfseries\raggedright}
    {\thesection}
    {0.7em}
    {}

% Subsection format
\titleformat{\subsection}
    {\normalfont\bfseries\raggedright}
    {\thesubsection}
    {0.7em}
    {}

% ==============================================================================
% HEADERS & FOOTERS
% ==============================================================================
\RequirePackage{fancyhdr}

% Clean chapter title in header (without "CHAPTER X." prefix or forced uppercase)
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}

\fancypagestyle{fancy}{%
    \fancyhf{}%
    \rhead{\headerfont\leftmark}%
    \lhead{}%
    \cfoot{\thepage}%
    \renewcommand{\headrulewidth}{0.5pt}%
    \renewcommand{\footrulewidth}{0pt}%
}

% Plain style for chapter first pages and roman-numbered frontmatter lists
\fancypagestyle{plain}{%
    \fancyhf{}%
    \cfoot{\thepage}%
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
}

\pagestyle{fancy}

% ==============================================================================
% TABLE OF CONTENTS & LISTS
% ==============================================================================
\RequirePackage{tocloft}
\setlength{\cftparskip}{3pt}
\setlength{\cftbeforechapskip}{8pt}

% Center ToC, LoT, LoF titles
\renewcommand{\cfttoctitlefont}{\hfill\Large\bfseries}
\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand{\cftlottitlefont}{\hfill\Large\bfseries}
\renewcommand{\cftafterlottitle}{\hfill}
\renewcommand{\cftloftitlefont}{\hfill\Large\bfseries}
\renewcommand{\cftafterloftitle}{\hfill}

% List of Algorithms title & float label
\floatname{algorithm}{Algorithm}
\renewcommand{\listalgorithmname}{\hfill LIST OF ALGORITHMS \hfill}

% ==============================================================================
% CITATIONS, ACRONYMS & HYPERLINKS
% ==============================================================================
\if@gndu@natbib
    \RequirePackage{natbib}
    \newcommand{\@gndu@bibstyle}{apalike}
\else
    \RequirePackage{cite}
    \newcommand{\@gndu@bibstyle}{plain}
\fi

\RequirePackage[printonlyused,nolist]{acronym}

\RequirePackage{xurl}
\RequirePackage{hyperref}
\hypersetup{
    colorlinks=true,
    linkcolor=black,
    citecolor=black,
    urlcolor=blue,
    breaklinks=true,
    plainpages=false
}

% ==============================================================================
% THESIS METADATA & DEPARTMENT DEFAULTS
% ==============================================================================
\def\@title{[TITLE OF THE THESIS HERE]}
\def\@author{[Candidate Name]}
\def\@supervisor{[Supervisor Name]}
\def\@supervisordesignation{Professor}
\def\@cosupervisor{}
\def\@cosupervisordesignation{Professor}
\def\@thesistype{Thesis}
\def\@degree{Doctor of Philosophy}
\def\@shortdegree{Ph.D.}
\def\@subject{Computer Science}
\def\@faculty{Faculty of Engineering and Technology}
\def\@department{Department of Computer Science}
\def\@university{Guru Nanak Dev University}
\def\@universitycity{Amritsar}
\def\@city{Amritsar - 143005 (Punjab)}
\def\@country{India}
\def\@submissionyear{\the\year}

% Public setter commands
\newcommand{\supervisor}[1]{\def\@supervisor{#1}}
\newcommand{\supervisordesignation}[1]{\def\@supervisordesignation{#1}}
\newcommand{\cosupervisor}[1]{\def\@cosupervisor{#1}}
\newcommand{\cosupervisordesignation}[1]{\def\@cosupervisordesignation{#1}}
\newcommand{\thesistype}[1]{\def\@thesistype{#1}}
\newcommand{\degree}[1]{\def\@degree{#1}}
\newcommand{\shortdegree}[1]{\def\@shortdegree{#1}}
\newcommand{\subject}[1]{\def\@subject{#1}}
\newcommand{\faculty}[1]{\def\@faculty{#1}}
\newcommand{\department}[1]{\def\@department{#1}}
\newcommand{\university}[1]{\def\@university{#1}}
\newcommand{\universitycity}[1]{\def\@universitycity{#1}}
\newcommand{\city}[1]{\def\@city{#1}}
\newcommand{\country}[1]{\def\@country{#1}}
\newcommand{\submissionyear}[1]{\def\@submissionyear{#1}}
\renewcommand{\date}[1]{\def\@submissionyear{#1}\gdef\@date{#1}}

% --- Section State Flags ---
\newif\if@gndu@infrontmatter
\newif\if@gndu@intocmatter
\newif\if@gndu@inmainmatter
\newif\if@gndu@hasbibstyle
\@gndu@infrontmattertrue
\@gndu@intocmatterfalse
\@gndu@inmainmatterfalse
\@gndu@hasbibstylefalse

\let\@gndu@orig@bibliographystyle\bibliographystyle
\renewcommand{\bibliographystyle}[1]{%
    \@gndu@hasbibstyletrue
    \@gndu@orig@bibliographystyle{#1}%
}

% ==============================================================================
% DOCUMENT SECTIONING HELPERS (\frontmatter, \tocmatter, \mainmatter, \backmatter)
% ==============================================================================
\newcommand{\frontmatter}{%
    \@gndu@infrontmattertrue
    \@gndu@intocmatterfalse
    \@gndu@inmainmatterfalse
    \pagestyle{plain}%
    \pagenumbering{gobble}%
    \hypersetup{pageanchor=false}%
}

\newcommand{\tocmatter}{%
    \if@gndu@intocmatter\else
        \cleardoublepage
        \hypersetup{pageanchor=true}%
        \pagenumbering{roman}%
        \setcounter{page}{1}%
        \pagestyle{plain}%
        \@gndu@infrontmatterfalse
        \@gndu@intocmattertrue
    \fi
}

\newcommand{\mainmatter}{%
    \if@gndu@inmainmatter\else
        \cleardoublepage
        \hypersetup{pageanchor=true}%
        \pagenumbering{arabic}%
        \setcounter{page}{1}%
        \pagestyle{fancy}%
        \global\pagestyle{fancy}%
        \@gndu@infrontmatterfalse
        \@gndu@intocmatterfalse
        \@gndu@inmainmattertrue
    \fi
}

\newcommand{\backmatter}{%
    \cleardoublepage
    \pagestyle{fancy}%
    \@gndu@infrontmatterfalse
    \@gndu@intocmatterfalse
    \@gndu@inmainmattertrue
}

% --- Automatic Boxed List Builder (.lot / .lof / .loa -> longtable rows) ---
\newtoks\@gndu@listtoks
\long\def\@gndu@grabnl\numberline#1#2\@gndu@end{%
    \gdef\@gndu@cur@num{#1}%
    \gdef\@gndu@cur@cap{#2}%
}
\long\def\@gndu@grabplain#1\@gndu@end{%
    \gdef\@gndu@cur@num{}%
    \gdef\@gndu@cur@cap{#1}%
}
\newcommand{\@gndu@buildrows}[2]{%
    \global\@gndu@listtoks={}%
    \begingroup
        \renewcommand{\addvspace}[1]{}%
        \renewcommand{\contentsline}[4]{%
            \gdef\@gndu@cur@num{}%
            \gdef\@gndu@cur@cap{}%
            \setbox0=\hbox{\@ifnextchar\numberline{\@gndu@grabnl}{\@gndu@grabplain}##2\@gndu@end}%
            \ifdefempty{\@gndu@cur@num}{%
                \gdef\@gndu@cur@fullnum{}%
            }{%
                \edef\@gndu@cur@fullnum{#2\unexpanded\expandafter{\@gndu@cur@num}}%
            }%
            \edef\@gndu@tmp@row{%
                \unexpanded\expandafter{\@gndu@cur@fullnum} &
                \unexpanded\expandafter{\@gndu@cur@cap} &
                \noexpand\hyperlink{##4}{##3} \noexpand\\ \noexpand\hline
            }%
            \global\@gndu@listtoks=\expandafter{\the\expandafter\@gndu@listtoks\@gndu@tmp@row}%
        }%
        \@starttoc{#1}%
    \endgroup
    \if\relax\detokenize\expandafter{\the\@gndu@listtoks}\relax
        \def\@gndu@body{\multicolumn{3}{|c|}{\textit{No entries recorded yet (recompile to populate).}} \\ \hline}%
    \else
        \def\@gndu@body{\the\@gndu@listtoks}%
    \fi
}

% Populate PDF metadata, initialize frontmatter, and enhance ToC / Lists / Bibliography
\AtBeginDocument{%
    \hypersetup{
        pdftitle={\@title},
        pdfauthor={\@author}
    }%
    \frontmatter
    \let\@gndu@orig@tableofcontents\tableofcontents
    \renewcommand{\tableofcontents}{%
        \if@gndu@infrontmatter
            \tocmatter
        \fi
        \cleardoublepage
        \phantomsection
        \addcontentsline{toc}{chapter}{Contents}%
        \@gndu@orig@tableofcontents
        \newpage
    }%
    \renewcommand{\listoftables}{%
        \@gndu@buildrows{lot}{}%
        \begin{thesislistoftables}%
            \@gndu@body
        \end{thesislistoftables}%
    }%
    \renewcommand{\listoffigures}{%
        \@gndu@buildrows{lof}{}%
        \begin{thesislistoffigures}%
            \@gndu@body
        \end{thesislistoffigures}%
    }%
    \renewcommand{\listofalgorithms}{%
        \@gndu@buildrows{loa}{Algorithm~}%
        \begin{thesislistofalgorithms}%
            \@gndu@body
        \end{thesislistofalgorithms}%
    }%
    \providecommand{\listofabbreviations}{}%
    \renewcommand{\listofabbreviations}{%
        \@gndu@buildabbrevrows
        \begin{abbreviations}%
            \@gndu@abbrevbody
        \end{abbreviations}%
    }%
    \let\@gndu@orig@bibliography\bibliography
    \renewcommand{\bibliography}[1]{%
        \cleardoublepage
        \phantomsection
        \addcontentsline{toc}{chapter}{Bibliography}%
        \markboth{Bibliography}{}%
        \if@gndu@hasbibstyle\else
            \@gndu@orig@bibliographystyle{\@gndu@bibstyle}%
        \fi
        \@gndu@orig@bibliography{#1}%
    }%
}

% ==============================================================================
% BUILT-IN PRELIMINARY PAGES (Title, Certificate, Declaration, Acknowledgements, Abstract)
% ==============================================================================
\newcommand{\makethesistitle}{%
    \begin{titlepage}
    \thispagestyle{empty}
    \begin{center}
        {\Large \bfseries \@title \par}

        \vspace{2.0cm}

        {\large \bfseries \@thesistype \par}
        \vspace{0.3cm}
        {\large Submitted to the \@faculty \par}
        {\large For the Award of Degree of \par}
        \vspace{0.3cm}
        {\Large \bfseries \MakeUppercase{\@degree} \par}
        {\large \bfseries IN \par}
        {\Large \bfseries \MakeUppercase{\@subject} \par}

        \vspace{3.0cm}

        \begin{tabular}{@{}>{\raggedright\arraybackslash}p{0.46\textwidth}
                        >{\raggedleft\arraybackslash}p{0.46\textwidth}@{}}
            \textbf{Supervised by:} & \textbf{Submitted by:} \\
            \textbf{\@supervisor} & \textbf{\@author} \\
            \@supervisordesignation &
            \ifdefempty{\@cosupervisor}{%
                \\
            }{%
                \\[0.6cm]
                \textbf{Co-Supervised by:} & \\
                \textbf{\@cosupervisor} & \\
                \@cosupervisordesignation & \\
            }%
        \end{tabular}

        \vfill

        {\large \bfseries \@department \par}
        {\large \bfseries \@university \par}
        {\large \bfseries \@city \par}
        {\large \bfseries \@country \par}
        {\large \bfseries (\@submissionyear) \par}
    \end{center}
    \end{titlepage}%
}

% Alias standard \maketitle to \makethesistitle
\renewcommand{\maketitle}{\makethesistitle}

\newcommand{\makecertificate}{%
    \clearpage
    \thispagestyle{empty}
    \begin{center}
        {\Large \bfseries CERTIFICATE}
    \end{center}

    \vspace{1.5cm}

    \noindent The work included in the thesis entitled, \textbf{``\@title''}, submitted to the \textbf{\@faculty}, \@university, \@universitycity, for the degree of \textbf{\@degree}, was carried out by \textbf{\@author} at the \@department, \@university, under my supervision. This is an original work and has not been submitted in part or full for any other degree/diploma at this or any other university/institute. This thesis is fit to be considered for evaluation for the award of the degree of \@shortdegree

    \vspace{3.0cm}

    \noindent
    \begin{tabular}{@{}>{\raggedright\arraybackslash}p{0.48\textwidth}
                    >{\raggedleft\arraybackslash}p{0.48\textwidth}@{}}
        \textbf{Dated:} & \textbf{Supervisor} \\[1.5cm]
        & \textbf{\@supervisor} \\
        & \@supervisordesignation \\
        & \@department \\
        & \@university, \\
        & \@city \\
        & \@country \\
    \end{tabular}
    \ifdefempty{\@cosupervisor}{}{%
        \par\vspace{1.2cm}
        \noindent
        \begin{tabular}{@{}>{\raggedright\arraybackslash}p{0.48\textwidth}
                        >{\raggedleft\arraybackslash}p{0.48\textwidth}@{}}
            & \textbf{Co-Supervisor} \\[1.5cm]
            & \textbf{\@cosupervisor} \\
            & \@cosupervisordesignation \\
            & \@department \\
            & \@university, \\
            & \@city \\
            & \@country \\
        \end{tabular}
    }%

    \newpage
}

\newcommand{\makedeclaration}{%
    \clearpage
    \thispagestyle{empty}
    \begin{center}
        {\Large \bfseries DECLARATION}
    \end{center}

    \vspace{1.5cm}

    \noindent The work embodied in the thesis entitled, \textbf{``\@title''}, submitted to the \textbf{\@faculty}, \textbf{\@university, \@universitycity} for the award of the degree of \textbf{\@degree} in the subject of \textbf{\@subject} has been done by me. The thesis is entirely based on my work and not submitted elsewhere for the award of any other degree. All the ideas and references have been duly acknowledged.

    \vspace{2.5cm}

    \noindent \textbf{Date:} \hfill \textbf{Research Scholar}

    \vspace{1.8cm}

    \begin{flushright}
        \textbf{(\@author)}
    \end{flushright}

    \vspace{1.5cm}

    \ifdefempty{\@cosupervisor}{%
        \noindent \textbf{Supervisor}

        \vspace{0.6cm}

        \noindent \textbf{\@supervisor} \\
        \@supervisordesignation \\
        \@department \\
        \@university, \\
        \@city \\
        \@country
    }{%
        \noindent
        \begin{tabular}{@{}>{\raggedright\arraybackslash}p{0.48\textwidth}
                        >{\raggedleft\arraybackslash}p{0.48\textwidth}@{}}
            \textbf{Supervisor} & \textbf{Co-Supervisor} \\[0.6cm]
            \textbf{\@supervisor} & \textbf{\@cosupervisor} \\
            \@supervisordesignation & \@cosupervisordesignation \\
            \@department & \@department \\
            \@university, & \@university, \\
            \@city & \@city \\
            \@country & \@country \\
        \end{tabular}
    }%

    \newpage
}

% Acknowledgements environment (with singular alias; automatic paragraph spacing)
\newenvironment{acknowledgements}{%
    \clearpage
    \thispagestyle{empty}
    \begin{center}
        {\Large \bfseries \itshape ACKNOWLEDGEMENT}
    \end{center}
    \vspace{1.2cm}
    \begingroup
    \itshape
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{0.5cm}
}{%
    \endgroup
    \newpage
}
\newenvironment{acknowledgement}{\begin{acknowledgements}}{\end{acknowledgements}}

% Abstract environment (centered heading, added to ToC, unnumbered page)
\renewenvironment{abstract}{%
    \clearpage
    \thispagestyle{empty}
    \begin{center}
        {\Large \bfseries ABSTRACT}
    \end{center}
    \phantomsection
    \addcontentsline{toc}{chapter}{Abstract}
    \vspace{1.0cm}
    \begingroup
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{0.6em}
}{%
    \endgroup
    \newpage
}

% ==============================================================================
% CONTENTS & BOXED PRELIMINARY LIST ENVIRONMENTS
% ==============================================================================
\newcommand{\makecontents}{\tableofcontents}

% Row-entry tags for boxed preliminary lists (avoids raw & / \\ / \hline in .tex)
\newcommand{\tableentry}[3]{#1 & #2 & #3 \\ \hline}
\newcommand{\figureentry}[3]{#1 & #2 & #3 \\ \hline}
\newcommand{\algorithmentry}[3]{#1 & #2 & #3 \\ \hline}
\newcommand{\abbrev}[2]{#1 & #2 \\}

% Boxed List of Tables (use \tableentry{no}{title}{page} inside)
\newenvironment{thesislistoftables}{%
    \clearpage
    \thispagestyle{plain}
    \begin{center}
        {\Large \bfseries LIST OF TABLES}
    \end{center}
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Tables}
    \vspace{0.8cm}
    \begingroup
    \setstretch{1.15}
    \setlength{\LTpre}{0pt}
    \setlength{\LTpost}{0pt}
    \begin{longtable}{|p{0.18\textwidth}|p{0.58\textwidth}|c|}
    \hline
    \hfil\textbf{Table No.}\hfil & \hfil\textbf{Table Name}\hfil & \textbf{Page No.} \\ \hline
    \endhead
}{%
    \end{longtable}
    \endgroup
    \newpage
}

% Boxed List of Figures (use \figureentry{no}{caption}{page} inside)
\newenvironment{thesislistoffigures}{%
    \clearpage
    \thispagestyle{plain}
    \begin{center}
        {\Large \bfseries LIST OF FIGURES}
    \end{center}
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Figures}
    \vspace{0.8cm}
    \begingroup
    \setstretch{1.15}
    \setlength{\LTpre}{0pt}
    \setlength{\LTpost}{0pt}
    \begin{longtable}{|p{0.18\textwidth}|p{0.58\textwidth}|c|}
    \hline
    \hfil\textbf{Figure No.}\hfil & \hfil\textbf{Caption}\hfil & \textbf{Page No.} \\ \hline
    \endhead
}{%
    \end{longtable}
    \endgroup
    \newpage
}

% Boxed List of Algorithms (use \algorithmentry{alg}{description}{page} inside)
\newenvironment{thesislistofalgorithms}{%
    \clearpage
    \thispagestyle{plain}
    \begin{center}
        {\Large \bfseries LIST OF ALGORITHMS}
    \end{center}
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Algorithms}
    \vspace{0.8cm}
    \begingroup
    \setstretch{1.2}
    \setlength{\LTpre}{0pt}
    \setlength{\LTpost}{0pt}
    \begin{longtable}{|p{0.22\textwidth}|p{0.55\textwidth}|c|}
    \hline
    \hfil\textbf{Algorithm}\hfil & \hfil\textbf{Description}\hfil & \textbf{Page No.} \\ \hline
    \endhead
}{%
    \end{longtable}
    \endgroup
    \newpage
}

% List of Abbreviations and Acronyms (use \abbr{full form}{abbr} in chapters,
% or manual \abbrev{abbr}{full form} inside the abbreviations environment)
\ExplSyntaxOn
\prop_new:N \g_gndu_abbrev_prop
\seq_new:N \g_gndu_abbrev_keys_seq
\tl_new:N \g_gndu_abbrev_rows_tl

\cs_generate_variant:Nn \str_compare:nNnTF { eNe }

\cs_new_protected:Npn \gndu_abbrev_record:nn #1 #2
  {
    \prop_if_in:NnF \g_gndu_abbrev_prop {#1}
      {
        \prop_gput:Nnn \g_gndu_abbrev_prop {#1} {#2}
        \seq_gput_right:Nn \g_gndu_abbrev_keys_seq {#1}
      }
  }

\cs_new_protected:Npn \gndu_abbrev_write:nn #1 #2
  {
    \if@filesw
      \protected@write\@auxout{}{\string\gndu@recordabbrev{\unexpanded{#1}}{\unexpanded{#2}}}%
    \fi
  }

\cs_new_protected:Npn \gndu_abbrev_build_rows:
  {
    \tl_gclear:N \g_gndu_abbrev_rows_tl
    \seq_if_empty:NTF \g_gndu_abbrev_keys_seq
      {
        \tl_gset:Nn \g_gndu_abbrev_rows_tl
          { \multicolumn{2}{@{}l@{}}{\textit{No~abbreviations~recorded~yet~(recompile~to~populate).}} \\ }
      }
      {
        \seq_gsort:Nn \g_gndu_abbrev_keys_seq
          {
            \str_compare:eNeTF
              { \str_lowercase:n {##1} } > { \str_lowercase:n {##2} }
              { \sort_return_swapped: }
              { \sort_return_same: }
          }
        \seq_map_inline:Nn \g_gndu_abbrev_keys_seq
          {
            \prop_get:NnN \g_gndu_abbrev_prop {##1} \l_tmpa_tl
            \tl_gput_right:Nx \g_gndu_abbrev_rows_tl
              {
                \exp_not:N \abbrev
                  { \exp_not:n {##1} }
                  { \exp_not:V \l_tmpa_tl }
              }
          }
      }
  }

\cs_new_eq:NN \gndu@recordabbrev \gndu_abbrev_record:nn
\cs_new_eq:NN \@gndu@writeabbrev \gndu_abbrev_write:nn
\cs_new_eq:NN \@gndu@buildabbrevrows \gndu_abbrev_build_rows:
\cs_new:Npn \@gndu@abbrevbody { \tl_use:N \g_gndu_abbrev_rows_tl }
\ExplSyntaxOff

% \abbr[list full form]{full form}{ABBR}  -> prints "full form (ABBR)" and records ABBR
% \abbr*[list full form]{ABBR}{full form} -> prints "ABBR (full form)" and records ABBR
\NewDocumentCommand{\abbr}{ s o m m }{%
    \IfBooleanTF{#1}{%
        #3~(#4)%
        \IfNoValueTF{#2}{%
            \gndu@recordabbrev{#3}{#4}%
            \@gndu@writeabbrev{#3}{#4}%
        }{%
            \gndu@recordabbrev{#3}{#2}%
            \@gndu@writeabbrev{#3}{#2}%
        }%
    }{%
        #3~(#4)%
        \IfNoValueTF{#2}{%
            \gndu@recordabbrev{#4}{#3}%
            \@gndu@writeabbrev{#4}{#3}%
        }{%
            \gndu@recordabbrev{#4}{#2}%
            \@gndu@writeabbrev{#4}{#2}%
        }%
    }%
}

% Silent registration (useful for unexpanded acronyms in prose or extra frontmatter entries)
\NewDocumentCommand{\addabbrev}{ m m }{%
    \gndu@recordabbrev{#1}{#2}%
    \@gndu@writeabbrev{#1}{#2}%
}

\def\@gndu@pdfabbr@opt[#1]#2#3{#2 (#3)}
\def\@gndu@pdfabbr@noopt#1#2{#1 (#2)}
\pdfstringdefDisableCommands{%
    \def\abbr{\@ifstar{\@ifnextchar[{\@gndu@pdfabbr@opt}{\@gndu@pdfabbr@noopt}}{\@ifnextchar[{\@gndu@pdfabbr@opt}{\@gndu@pdfabbr@noopt}}}%
    \def\addabbrev#1#2{}%
}

\newenvironment{abbreviations}{%
    \clearpage
    \thispagestyle{plain}
    \begin{center}
        {\Large \bfseries LIST OF ABBREVIATIONS AND ACRONYMS}
    \end{center}
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Abbreviations}
    \vspace{1.0cm}
    \begingroup
    \setlength{\LTpre}{0pt}
    \setlength{\LTpost}{0pt}
    \begin{longtable}{@{}p{0.25\textwidth} p{0.70\textwidth}@{}}
    \textbf{Abbreviation} & \textbf{Full Form} \\ \hline
    \endhead
}{%
    \end{longtable}
    \endgroup
    \newpage
}

% ==============================================================================
% BACKMATTER HELPERS (Bibliography, Appendix, Publications)
% ==============================================================================
\newcommand{\makebibliography}[1]{\bibliography{#1}}

\newif\if@gndu@inappendix
\@gndu@inappendixfalse

\newcommand{\appendixchapter}[1][Appendix]{%
    \cleardoublepage
    \if@gndu@inappendix
        \stepcounter{chapter}%
    \else
        \appendix
        \setcounter{chapter}{1}%
        \@gndu@inappendixtrue
        \renewcommand{\thechapter}{\Alph{chapter}}%
        \renewcommand{\thesection}{\thechapter.\arabic{section}}%
        \renewcommand{\thetable}{\thechapter.\arabic{table}}%
        \renewcommand{\thefigure}{\thechapter.\arabic{figure}}%
        \renewcommand{\thealgorithm}{\thechapter.\arabic{algorithm}}%
        \renewcommand{\theHchapter}{\Alph{chapter}}%
        \renewcommand{\theHsection}{\theHchapter.\arabic{section}}%
        \renewcommand{\theHtable}{\theHchapter.\arabic{table}}%
        \renewcommand{\theHfigure}{\theHchapter.\arabic{figure}}%
        \renewcommand{\theHalgorithm}{\theHchapter.\arabic{algorithm}}%
    \fi
    \setcounter{section}{0}%
    \setcounter{subsection}{0}%
    \setcounter{table}{0}%
    \setcounter{figure}{0}%
    \setcounter{algorithm}{0}%
    \setlength{\leftskip}{0pt}%
    \setlength{\rightskip}{0pt}%
    \setlength{\parfillskip}{0pt plus 1fil}%
    \chapter*{#1}%
    \phantomsection
    \addcontentsline{toc}{chapter}{#1}%
    \markboth{#1}{}%
}

\newenvironment{publications}[1][List of Publications]{%
    \cleardoublepage
    \setlength{\leftskip}{0pt}%
    \setlength{\rightskip}{0pt}%
    \setlength{\parfillskip}{0pt plus 1fil}%
    \chapter*{#1}
    \phantomsection
    \addcontentsline{toc}{chapter}{#1}
    \markboth{#1}{}
}{%
    \newpage
}

\endinput
