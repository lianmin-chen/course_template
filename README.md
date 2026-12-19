# 强化学习（研）课程设计报告模板

用于撰写“强化学习（研）课程设计报告”的 LaTeX 模板。封面信息栏和页眉共用
课程名称，适合每位同学独立撰写并提交一份报告。

## 特点

- 结构简单：封面、目录、正文、参考文献；不含摘要、致谢、原创性声明等内容。
- 封面以「研究生课程报告」为主标题，信息栏依次列出课程名称、学院、班级、姓名和学号，日期独立居中。
- 统一使用 A4 页面、宋体/黑体字号体系、正文 1.35 倍行距、页眉页脚、图表标题和
  GB/T 7714 参考文献样式。
- 图表公式按章编号：图 1-1、表 2-1、式 (2-1)。
- 仅依赖 TeX Live 常用宏包，无需 `-shell-escape`，编译简单。
- 提供 5 章示例，覆盖本组工作、本人工作、效果展示、个人感想、其他小组启示。

## 目录结构

```
course-design-report/
├── main.tex               入口：封面信息、目录、章节顺序
├── course-report.cls      模板类文件：页面、封面、页眉页脚、编号、参考文献
├── ref.bib                参考文献数据
├── body/
│   ├── group.tex          1 小组工作介绍
│   ├── mine.tex           2 本人工作
│   ├── demo.tex           3 效果展示（图片、视频文件名、结果表）
│   ├── reflection.tex     4 个人感想与思考
│   └── others.tex         5 其他小组展示的启示
├── images/
│   ├── logo.eps           校徽（请勿删除）
│   └── demo.png           示例占位图（请替换）
└── README.md
```

## 环境依赖

- TeX Live 2024 或更高版本（已在 TeX Live 2026 上验证）
- XeLaTeX
- Biber
- 字体：
  - 中文：由 ctex 自动选择，Windows 下使用宋体、黑体和楷体
  - 西文：Times New Roman（Windows 自带）
  - 如果系统没有 Times New Roman，可修改 `course-report.cls` 中的
    `\setmainfont{Times New Roman}`，例如改为 `\setmainfont{TeX Gyre Termes}`。

无需安装 Python/Pygments、Inkscape，也无需开启 shell-escape。

## 编译

在本目录下执行：

```bash
latexmk -xelatex main.tex
```

或手动执行：

```bash
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

清理中间文件：

```bash
latexmk -c       # 保留 main.pdf
latexmk -C       # 同时删除 main.pdf
```

使用 TeXstudio / VS Code 时，将编译器设为 XeLaTeX，文献工具设为 Biber；也可以直接使用
`latexmk`。

## 快速开始

1. 修改 `main.tex` 顶部的封面信息：

```latex
\course{强化学习（研）}          % 课程名称（同时用于封面信息栏和页眉）
\school{计算机科学与技术学院}     % 学院
\classname{计科 2104 班}         % 班级
\author{张三}                    % 姓名
\stunum{U202112345}              % 学号
\date{2026年10月}                % 日期（如不需要可改为 \date{}）
```

2. 按章节替换 `body/` 下的示例内容。每位同学提交一份报告，建议：
   - 第 1 章介绍本组工作，可全组共用后按需修改；
   - 第 2、4、5 章写本人工作和个人思考；
   - 第 3 章放本组实际截图、视频文件名和结果数据。

3. 将 `images/demo.png` 替换为本组截图（文件名可改，同步修改 `body/demo.tex` 中的路径）。

4. 在 `ref.bib` 中添加文献，正文中用 `\cite{文献键}` 引用。

## 章节安排

| 章节 | 文件 | 内容 |
| --- | --- | --- |
| 1 小组工作介绍 | `body/group.tex` | 选题背景、任务、总体方案、小组分工 |
| 2 本人工作 | `body/mine.tex` | 本人负责内容、实现过程、结果与分析 |
| 3 效果展示 | `body/demo.tex` | 运行截图、演示视频文件名、定量结果 |
| 4 个人感想与思考 | `body/reflection.tex` | 收获、不足与改进思路 |
| 5 其他小组展示的启示 | `body/others.tex` | 印象较深的工作、对本组的启发 |
| 参考文献 | `ref.bib` + `\references` | GB/T 7714-2015 格式 |

如课程要求调整章节，直接在 `main.tex` 中增删 `\include{...}`，并新建或删除对应
`body/*.tex` 即可。

## 常用修改

### 图片

```latex
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.65\textwidth]{images/demo.png}
    \caption{图片说明}
    \label{fig:demo}
\end{figure}

如图\ref{fig:demo}所示……
```

`images/` 下可放 PNG、JPG、PDF，也支持 EPS。建议宽度取 0.6～0.8\textwidth。

### 表格

```latex
\begin{table}[htbp]
    \centering
    \caption{表格说明}
    \label{tab:result}
    \begin{tabular}{lcc}
        \toprule
        项目 & 数值 & 说明 \\
        \midrule
        A & 1.0 & 示例 \\
        \bottomrule
    \end{tabular}
\end{table}

如表\ref{tab:result}所示……
```

### 公式

```latex
\begin{equation}
    \label{eq:return}
    G_t = \sum_{k=0}^{\infty} \gamma^k R_{t+k+1}
\end{equation}

由式\eqref{eq:return}可知……
```

图表公式均按章编号，章节调整后编号会自动更新。

### 列表

一级列表自动使用 **(1)、(2)**，二级为 **(a)、(b)**，行距与间距保持紧凑。
示例：

```latex
\begin{enumerate}
    \item 第一项
    \item 第二项
\end{enumerate}
```

### 视频

PDF 不适合直接嵌入视频。建议：

- 在正文中放关键帧截图；
- 在正文中注明视频文件名（例如 `demo.mp4`），并将视频文件随报告一起提交。

### 参考文献

在 `ref.bib` 中添加条目，正文用 `\cite{key}` 引用：

```latex
强化学习通过智能体与环境的交互学习策略\cite{sutton2018reinforcement}。
```

模板使用 `biblatex` + `biber` + GB/T 7714-2015 样式，按引用顺序排列。修改 `.bib`
后需重新运行 `biber main` 和两次 `xelatex`。

### 课程名称与页眉

`main.tex` 中的 `\course{...}` 会同时修改封面信息栏和页眉。课程名称较长时，如页眉
超出版心，可在 `course-report.cls` 中调整页眉字号（当前为 `\zihao{3}`）。

## 注意事项

- 请在本目录下编译，`images/logo.eps` 使用相对路径。
- 不要修改或删除 `images/logo.eps`。
- `main.aux`、`main.bbl` 等为自动生成文件，已加入 `.gitignore`，无需提交。
- 参考文献或交叉引用显示为 `??` 时，说明还需要运行 `biber` 和 `xelatex`。
- 示例中的文字、数据和图片均为占位内容，提交前请全部替换。
- 如需增加摘要、致谢等部分，可直接在 `main.tex` 中用 `\section*{...}` 添加，
  不会影响现有格式。

## 格式说明

| 项目 | 设置 |
| --- | --- |
| 纸张 | A4 |
| 页边距 | 左右各 21.7 mm，上下各 25.4 mm |
| 行距 | 正文与参考文献 1.35 倍，目录 1.625 倍，封面独立设置 |
| 正文 | 宋体小四号（12pt） |
| 一级标题、参考文献标题 | 三号黑体，加粗、居中 |
| 二级、三级标题 | 四号黑体、小四号黑体，左对齐 |
| 页眉 | “强化学习（研）课程设计报告”，居中 |
| 页脚 | 居中页码 |
| 页码 | 封面不编号；目录用罗马数字；正文用阿拉伯数字 |
| 目录 | 显示至二级标题 |
| 图表公式编号 | 按章编号：图 1-1、表 2-1、式 (2-1) |
| 图表标题 | 黑体小四；图题在下，表题在上 |
| 列表 | 一级 (1)、(2)；二级 (a)、(b) |
| 参考文献 | GB/T 7714-2015，按引用顺序排列 |
