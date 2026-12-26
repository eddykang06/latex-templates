%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Medium Length Professional CV - RESUME CLASS FILE
%
% This template has been downloaded from:
% http://www.LaTeXTemplates.com
%
% This class file defines the structure and design of the template.
%
% Original header:
% Copyright (C) 2010 by Trey Hunner
%
% Copying and distribution of this file, with or without modification,
% are permitted in any medium without royalty provided the copyright
% notice and this notice are preserved. This file is offered as-is,
% without any warranty.
%
% Created by Trey Hunner and modified by www.LaTeXTemplates.com
%
% Modified: spacing rebuilt on fixed lengths (see "SPACING" below).
% Visual style adapted from "Jake's Resume" by Jake Gutierrez,
% https://github.com/jakegut/resume (MIT License).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/23 v2.0 Resume class (Jake's Resume style)]

\LoadClass[11pt,letterpaper]{article}

\RequirePackage{enumitem}
\RequirePackage[hidelinks]{hyperref}

% Map glyphs to Unicode so ATS parsers extract ligatures and symbols
% correctly (pdfTeX only; no effect on the rendering).
\ifdefined\pdfgentounicode
  \input{glyphtounicode}
  \pdfgentounicode=1
\fi

\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\raggedbottom

% No hyphenation (body text is ragged right): no line ends in a broken word.
\hyphenpenalty=10000
\exhyphenpenalty=10000

%----------------------------------------------------------------------------------------
%	SPACING (fixed lengths, no stretch)
%----------------------------------------------------------------------------------------

\newlength{\sectionskip}    \setlength{\sectionskip}{6.5pt}  % extra space above each section heading
\newlength{\headrulesep}    \setlength{\headrulesep}{4.2pt}  % heading baseline to top of rule
\newlength{\rulebaselinesep}\setlength{\rulebaselinesep}{13.35pt}% rule to first baseline of the section
\newlength{\entryskip}      \setlength{\entryskip}{3.85pt}    % extra space between entries
\newlength{\itemtopskip}    \setlength{\itemtopskip}{1.5pt}  % extra space from entry header to first bullet
\newlength{\bulletskip}     \setlength{\bulletskip}{1.5pt}   % extra space between bullets / lines

\newlength{\namesep}        \setlength{\namesep}{16pt}       % name baseline to contact-line baseline

\newlength{\sectionindent}  \setlength{\sectionindent}{0.15in} % body indent under headings (Jake)

\setlist[itemize]{label=$\vcenter{\hbox{\tiny$\bullet$}}$, leftmargin=\dimexpr\sectionindent+2.2em\relax,
  topsep=\itemtopskip, itemsep=\bulletskip, parsep=0pt, partopsep=0pt,
  before=\small}

%----------------------------------------------------------------------------------------
%	HEADER: one field per line; leave any field out to drop it
%   \name{Jane Doe}  \location{Boston, MA}  \email{jane@example.com}  \phone{555.555.5555}
%   \linkedin{janedoe}  \github{janedoe}  \website{janedoe.com}
%   Printed in that order: where you are, how to reach you, where to see your work.
%----------------------------------------------------------------------------------------

\newcommand{\@field}[1]{\expandafter\newcommand\csname#1\endcsname[1]{%
  \expandafter\def\csname @#1\endcsname{##1}}%
  \expandafter\let\csname @#1\endcsname\@empty}
\@field{name}\@field{phone}\@field{email}\@field{linkedin}\@field{github}
\@field{website}\@field{location}

\def\contactSep{$|$}
\def\@sep{}
% Print one contact item if the field is set, with a separator before all but the first.
\newcommand{\@contactitem}[2]{%
  \ifx#1\@empty\else\@sep#2\def\@sep{\ \contactSep\ }\fi}

\AtBeginDocument{%
  \begingroup
    \centering
    {\huge\bfseries\@name\par}%
    {\small
     \prevdepth=\dimexpr\prevdepth+\baselineskip-\namesep\relax % fixed gap below the name
     \@contactitem\@location{\@location}%
     \@contactitem\@email{\href{mailto:\@email}{\@email}}%
     \@contactitem\@phone{\@phone}%
     \@contactitem\@linkedin{\href{https://www.linkedin.com/in/\@linkedin}{linkedin.com/in/\@linkedin}}%
     \@contactitem\@github{\href{https://github.com/\@github}{github.com/\@github}}%
     \@contactitem\@website{\href{https://\@website}{\@website}}%
     \par}%
  \endgroup}

%----------------------------------------------------------------------------------------
%	SECTIONS AND ROWS
%----------------------------------------------------------------------------------------

\newif\if@firstrow

% \begin{rSection}{Title} ... \end{rSection}
\newenvironment{rSection}[1]{%
  \par\removelastskip\vskip\sectionskip % fixed: drops any leftover list-end skip
  {\large\scshape #1\strut\par}%
  \vskip\dimexpr\headrulesep-\prevdepth\relax
  \hrule
  \prevdepth=-1000pt
  \leftskip=\sectionindent
  \rightskip=0pt plus 1fil \@rightskip=\rightskip  % ragged right, also inside lists
  \global\@firstrowtrue}
  {\par}

% Start a row (after the row's font size is set). First row of a section:
% baseline exactly \rulebaselinesep below the rule; otherwise #1 extra space.
\newcommand{\@row}[1]{%
  \par
  \if@firstrow
    \global\@firstrowfalse
    \prevdepth=\dimexpr\baselineskip-\rulebaselinesep\relax
  \else
    \addvspace{#1}%
  \fi}

% \entry{organization}{date}{role}{location}
\newcommand{\entry}[4]{%
  \begingroup\@row{\entryskip}\textbf{#1}\hfill #2\par\endgroup
  \begingroup\small\itshape #3\hfill #4\par\endgroup}

% \project{title}{tools}{dates}
\newcommand{\project}[3]{%
  \begingroup\small\@row{\entryskip}\textbf{#1} $|$ \emph{#2}\hfill #3\par\endgroup}

% \skill{label}{items}
\newcommand{\skill}[2]{%
  \begingroup\small\@row{\bulletskip}\textbf{#1:} #2\par\endgroup}

% \honor{name}{description}{year}
\newcommand{\honor}[3]{%
  \begingroup\small\@row{\bulletskip}\textbf{#1}: #2\hfill #3\par\endgroup}
