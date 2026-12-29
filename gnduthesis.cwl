# gnduthesis class
# TeXstudio CWL file for gnduthesis.cls
# Copy to %APPDATA%\texstudio\completion\user\gnduthesis.cwl (Windows)
# or ~/.config/texstudio/completion/user/gnduthesis.cwl (Linux/macOS)

#include:class-report
#include:iftex
#include:etoolbox
#include:expl3
#include:geometry
#include:setspace
#include:enumitem
#include:microtype
#include:amsmath
#include:amsfonts
#include:graphicx
#include:xcolor
#include:booktabs
#include:tabularx
#include:multirow
#include:longtable
#include:rotating
#include:threeparttable
#include:makecell
#include:algorithm
#include:algpseudocode
#include:caption
#include:subcaption
#include:titlesec
#include:fancyhdr
#include:tocloft
#include:natbib
#include:acronym
#include:xurl
#include:hyperref

# Metadata commands
\supervisor{name}
\supervisordesignation{designation}
\cosupervisor{name}
\cosupervisordesignation{designation}
\submissionyear{year}
\thesistype{type}
\degree{degree}
\shortdegree{short degree}
\subject{subject}
\faculty{faculty}
\department{department}
\university{university}
\universitycity{city}
\city{address}
\country{country}

# Document structure & frontmatter/backmatter commands
\frontmatter
\tocmatter
\mainmatter
\backmatter
\makethesistitle
\makecertificate
\makedeclaration
\makecontents
\makebibliography{bibfile}
\appendixchapter
\appendixchapter[title]
\headerfont
\tableentry{number}{title}{page}
\figureentry{number}{caption}{page}
\algorithmentry{algorithm}{description}{page}
\abbrev{abbreviation}{full form}
\abbr{full form}{abbreviation}
\abbr[list full form]{full form}{abbreviation}
\abbr*{abbreviation}{full form}
\abbr*[list full form]{abbreviation}{full form}
\addabbrev{abbreviation}{full form}
\listofabbreviations
\subfigure{content}
\subfigure[caption]{content}
\subfigure[list entry][caption]{content}

# Environments
\begin{acknowledgements}
\end{acknowledgements}
\begin{acknowledgement}
\end{acknowledgement}
\begin{thesislistoftables}
\end{thesislistoftables}
\begin{thesislistoffigures}
\end{thesislistoffigures}
\begin{thesislistofalgorithms}
\end{thesislistofalgorithms}
\begin{abbreviations}
\end{abbreviations}
\begin{publications}
\end{publications}
\begin{publications}[title]
\end{publications}
