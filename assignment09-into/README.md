# 作业 9：重写 INTO 溢出中断服务程序

## 内容
- 默认 INT 4 处理程序（0070:0008）基本为空；用 C 内联汇编触发 ADD 溢出和 INTO。
- 不用 JO/JNO；通过 INTO 检查 OF。
- 用 `void interrupt far new_int4(void)` 重写 INT 4，置 overflow_flag；
- 比较默认处理程序、安装新处理程序、恢复向量前后的 IVT，并查看 ISR 反汇编。

## 文件
- `INTO.C`：C 源码（内联汇编、getvect/setvect、interrupt 函数）
- `INTO.EXE` / `INTO.MAP`
- `INTO.ASM`：Turbo C 生成的汇编
- `实验报告.docx`、`screenshots/`（运行结果、IVT、默认/新 ISR 反汇编、INTO 附近代码）

## 编译说明
Turbo C 2.01 的内联汇编通常需要 TASM；本环境用 `tcc -S into.c` 生成 `INTO.ASM`，
再用 MASM 5.0 汇编、TLINK 与 C0S.OBJ/CS.LIB 链接：
```dos
tcc -Ic:\tc\include -Lc:\tc\lib -S into.c
masm into.asm, into.obj;
tlink /m c:\tc\lib\c0s.obj into.obj, into.exe, into.map, c:\tc\lib\cs.lib
into
```
