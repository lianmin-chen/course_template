% course-report.cls
% 强化学习（研）课程设计报告模板
% 基于 template-of-thesis/template/hust.cls 精简改写，保留原模板的页面、
% 标题、图表公式编号与参考文献样式，移除毕业论文专属模块。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{course-report}[2026/10/29 v1.0 Course design report]

\LoadClass[a4paper]{article}

%==================== 中文与字体 ====================%
\RequirePackage[AutoFakeBold=2,AutoFakeSlant=true]{xeCJK}
% 由 ctex 选择系统字体，Windows 下正文为宋体，标题为黑体。
\RequirePackage[zihao=-4,UTF8,heading=true]{ctex}
\setmainfont{Times New Roman}

%==================== 常用宏包 ====================%
\RequirePackage{array}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{geometry}
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{caption}
\RequirePackage{tocloft}
\RequirePackage{enumitem}
\RequirePackage{booktabs}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{hyperref}
\RequirePackage[sorting=none,style=gb7714-2015,gbfieldtype=true,gbnamefmt=lowercase]{biblatex}

% hypertexnames=false 使用绝对页序生成页面锚点，避免目录罗马页码与正文阿拉伯
% 页码重置时出现重复的 page.1 锚点。
\hypersetup{hidelinks,hypertexnames=false}

%==================== 封面信息 ====================%
\newcommand{\school}[1]{\def\@school{#1}}
\newcommand{\classname}[1]{\def\@classname{#1}}
\newcommand{\stunum}[1]{\def\@stunum{#1}}
\def\@school{}\def\@classname{}\def\@stunum{}

% 课程名称：同时用于封面和页眉，可在 main.tex 中通过 \course{...} 修改。
\newcommand{\@coursename}{强化学习（研）}
\newcommand{\course}[1]{\def\@coursename{#1}}

\newcommand{\course@coverrow}[2]{%
    \noindent\makebox[4em][s]{#1}\hspace{5mm}%
    \makebox[78mm]{\strut #2}\llap{\raisebox{-2.4mm}{\rule{78mm}{0.4pt}}}\par
    \vspace{6mm}%
}

\renewcommand{\maketitle}{%
    % 封面不编号，并令其页码为 0，避免与正文第 1 页产生重复的 PDF 锚点。
    \setcounter{page}{0}%
    \begin{titlepage}
        \setstretch{1}
        \centering
        \vspace*{12mm}
        \includegraphics[width=77mm]{images/logo.eps}\par
        \vspace{44.5mm}% 主标题在校名下沿与信息栏首行上沿之间居中
        {\songti\bfseries\zihao{-0}研究生课程报告\par}
        % 以页底为基准定位日期和信息栏，标题下方的空白自动伸缩。
        \vfill
        \zihao{4}
        \course@coverrow{课程名称}{\@coursename}
        \course@coverrow{学\hfill 院}{\@school}
        \course@coverrow{班\hfill 级}{\@classname}
        \course@coverrow{姓\hfill 名}{\@author}
        \course@coverrow{学\hfill 号}{\@stunum}
        \vspace{20mm}
        \strut\@date\par
        \vspace*{14mm}
    \end{titlepage}
    \clearpage
}

%==================== 标题格式 ====================%
\ctexset{
    section={format={\centering\heiti\bfseries\zihao{3}}},
    subsection={format={\raggedright\heiti\zihao{4}}},
    subsubsection={format={\raggedright\heiti\zihao{-4}}}
}

%==================== 图表标题格式 ====================%
\DeclareCaptionFont{hust}{\heiti\zihao{-4}}
\captionsetup{labelsep=quad}
\captionsetup{font=hust}
\captionsetup[figure]{position=bottom,skip={6pt}}
\captionsetup[table]{position=top,skip={0pt}}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

%==================== 列表格式 ====================%
% 沿用原模板：一级列表编号为 (1)、(2)，并保持紧凑间距。
% 一级列表采用“编号缩进、续行顶格”的格式：
% leftmargin=0pt 使续行回到版心左边界；labelindent=2em 让编号对齐正文首行缩进；
% widest=9 按 “(9)” 的自然宽度预留编号宽度（两位数编号仍可正常排布），
% itemindent=* 由 enumitem 自动计算首行缩进。
\setlist[enumerate,1]{label=(\arabic*), leftmargin=0pt, labelindent=2em, labelsep=0.5em,
    widest=9, itemindent=*, itemsep=0pt, partopsep=0pt, parsep=0pt, topsep=0pt}
\setlist[enumerate,2]{label=(\alph*), itemsep=0pt, partopsep=0pt, parsep=0pt, topsep=0pt}
\setlist[enumerate,3]{label=\Alph*., itemsep=0pt, partopsep=0pt, parsep=0pt, topsep=0pt}
\setlist[itemize]{label=\textbullet, itemsep=0pt, partopsep=0pt, parsep=0pt, topsep=0pt}
\setlist[description]{itemsep=0pt, partopsep=0pt, parsep=0pt, topsep=0pt}

%==================== 页面格式 ====================%
\geometry{
    a4paper,
    left=21.7mm, right=21.7mm,
    top=25.4mm, bottom=25.4mm,
    headheight=36.1pt, headsep=1em, footskip=30pt
}
\setstretch{1.35}

% 避免英文单词在行末断开，并允许必要的行内伸缩。
\tolerance=1
\emergencystretch=\maxdimen
\hyphenpenalty=10000
\hbadness=10000

\pagestyle{fancy}
\fancyhf{}
\definecolor{headblue}{RGB}{46,116,181}

\fancyhead[C]{\textcolor[RGB]{192,0,0}{%
    \kaishu\bfseries\zihao{3}\@coursename 课程设计报告}}
\def\headrule{{
    \if@fancyplain\let\headrulewidth\plainheadrulewidth\fi
    \vspace*{1mm}
    {\color{headblue}\hrule\@height 0.5pt\@width\headwidth\vskip1pt}
    {\color{headblue}\hrule\@height 0.5pt\@width\headwidth}
}}

\fancyfoot[L]{\textcolor{headblue}{\rule[3pt]{6.7cm}{0.4pt}}}
\fancyfoot[C]{\zihao{5}\thepage}
\fancyfoot[R]{\textcolor{headblue}{\rule[3pt]{6.7cm}{0.4pt}}}

%==================== 图表公式编号 ====================%
% 按章编号：图 1-1、表 1-1、式 (2-1)
\counterwithin{figure}{section}
\counterwithin{table}{section}
\counterwithin{equation}{section}

%==================== 交叉引用名称 ====================%
\def\equationautorefname{式}
\def\figureautorefname{图}
\def\tableautorefname{表}
\def\sectionautorefname{节}
\def\subsectionautorefname{节}

%==================== 目录格式 ====================%
\setcounter{tocdepth}{2}
\tocloftpagestyle{fancy}
% 等 tocloft 完成初始化后，单独保留目录的原有行距。
\AddToHook{begindocument/end}{%
    \let\course@toc\tableofcontents
    \renewcommand{\tableofcontents}{{\setstretch{1.625}\course@toc}}%
}
\renewcommand{\cfttoctitlefont}{\hfill\bfseries\zihao{-2}}
\renewcommand{\contentsname}{目\hspace{1em}录}
\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand{\cftdotsep}{0.75}
\renewcommand{\cftsecdotsep}{\cftdotsep}
\renewcommand{\cftbeforesecskip}{3pt}

%==================== 参考文献 ====================%
\newcommand{\references}{%
    \printbibliography[heading=bibintoc,title=参考文献]%
}
