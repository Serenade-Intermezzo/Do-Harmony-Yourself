Do Harmony Yourself —— 和声与编配：从功能和声到小型合奏改编（学生教材）

编译方法
1. 使用 XeLaTeX 编译 main.tex，连续编译两次（第二次生成目录）。
   命令行：./build.sh（推荐，输出 Do-Harmony-Yourself.pdf，中间文件放在 build/）
           或 xelatex main.tex && xelatex main.tex
   Overleaf：上传全部文件，在 Menu 中把 Compiler 设为 XeLaTeX。
2. 需要 ctex 宏包（TeX Live 完整版、MacTeX、Overleaf 均已自带）。
3. 字体由 ctex 按操作系统自动选择；如需指定，可在 documentclass 选项中加入 fontset=windows / mac / fandol。

文件结构
main.tex   导言区、版式、栏目盒子、乐理记号宏命令，以及各章的 input
ch00.tex   写给同学
ch01-16    第 1-16 章
app.tex    附录：练习答案、术语表、乐器与编配速查

常用宏命令（定义在 main.tex）
\sh \fl \na      升号、降号、还原号（正文用）
\tsh \tfl \tna   谱例内部的文字版升降号（谱例里的 \sh \fl \na 属于 MusiXTeX）
\dm \hd          减和弦符号、半减和弦符号；紧跟 7 时与 7 一起上标，如 vii\dm7、ii\hd7
\up{7}           级数上标：级数后面的数字一律上标，如 V\up{7}、I\up{maj7}、I\up{6}
\fig{6}{5}       数字低音上下标，如 V\fig{6}{5}
\ra              箭头（两侧自动留细空）
\dyn{mp}         力度记号
环境：goals question tryit arrange pitfall summary note ex score

五线谱谱例（MusiXTeX，单遍编译即可，无需 musixflx）
\begin{score}{谱例 x.y\quad 标题} ... \end{score}
\grandstaff{调号}{拍号}  \melody{调号}{拍号}  \bassline{调号}{拍号}
\SATBh{低音}{男高音}{女低音}{女高音}{级数}（另有 \SATBw \SATBhp \SATBq，可选参数为第二行标签）
\KBh{低音}{右手低}{右手中}{右手高}{级数}（另有 \KBw \KBq）
\cs{和弦记号}  \rn{级数}  \rnb{第二行标签}  \sysbreak（换行）  \finalbar
音高字母、升降号写法见 main.tex 注释。需要 musixtex 宏包（TeX Live 完整版、Overleaf 自带；Debian/Ubuntu 可安装 texlive-music）。
