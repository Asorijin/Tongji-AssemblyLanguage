# 作业 2：按要求打印 ASCII 表

## 内容
- 输出小写字母 ASCII 表：a～m 一行、n～z 一行，每行 13 个字符。
- 分别用 LOOP、条件跳转、C 语言实现，并查看 C 的反汇编代码。

## 文件
- `ASCII_L.ASM` / `ASCII_L.EXE`：LOOP 双循环版（PUSH/POP CX）
- `ASCII_J.ASM` / `ASCII_J.EXE`：条件跳转版（DEC + JNZ）
- `ASCII.C` / `ASCII.EXE`：C 版本
- `ASCII.ASM`、`ASCII.MAP`：Turbo C 生成的汇编与映射
- `ASCII_ANNOTATED.TXT`：反汇编注释
- `实验报告.docx`、`screenshots/`：运行结果、机器码、反汇编截图

## 编译与运行
```dos
masm ascii_l.asm;
link ascii_l.obj;
masm ascii_j.asm;
link ascii_j.obj;
ascii_l
ascii_j
```
C 版本在 Turbo C 环境中：
```dos
tcc -Ic:\tc\include -Lc:\tc\lib ascii.c
ascii
```
