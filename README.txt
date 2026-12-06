Do Harmony Yourself —— 和声与编配：从功能和声到小型合奏改编（学生教材）

编译方法
1. 使用 XeLaTeX 编译 main.tex，连续编译两次（第二次生成目录）。
   命令行：xelatex main.tex && xelatex main.tex
   Overleaf：上传全部文件，在 Menu 中把 Compiler 设为 XeLaTeX。
2. 需要 ctex 宏包（TeX Live 完整版、MacTeX、Overleaf 均已自带）。
3. 字体由 ctex 按操作系统自动选择；如需指定，可在 documentclass 选项中加入 fontset=windows / mac / fandol。

文件结构
main.tex   导言区、版式、栏目盒子、乐理记号宏命令，以及各章的 input
ch00.tex   写给同学
ch01-16    第 1-16 章
app.tex    附录：练习答案、术语表、乐器与编配速查

常用宏命令（定义在 main.tex）
\sh \fl \na      升号、降号、还原号
\dm \hd          减和弦符号、半减和弦符号
\fig{6}{5}       数字低音上下标，如 V\fig{6}{5}
\up{6}           上标，如 I\up{6}
环境：goals question tryit arrange pitfall summary note ex
