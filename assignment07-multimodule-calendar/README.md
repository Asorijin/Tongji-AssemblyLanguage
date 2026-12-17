# 作业 7：多模块实现输出日历

## 内容
- 将作业 6 拆成 MAIN.ASM、INPUT.ASM、CALC.ASM、PRINT.ASM 四个源文件 + MACROS.INC 宏。
- PUBLIC/EXTRN 多模块链接；宏（SAVEREGS/RESTOREREGS、NEWLINE、PRINTSTR）。
- 比较单代码段、多代码段、多文件的 CALL 机器码；DEBUG 单步观察 CS/IP/SP。

## 文件
- `MAIN.ASM`、`INPUT.ASM`、`CALC.ASM`、`PRINT.ASM`、`MACROS.INC`
- `MULTI.EXE`、`MULTI.MAP`、各模块 `.LST`
- `实验报告.docx`、`screenshots/`（运行、近调用、远调用对比）

## 编译与运行
```dos
masm main.asm, main.obj, main.lst;
masm input.asm, input.obj, input.lst;
masm calc.asm, calc.obj, calc.lst;
masm print.asm, print.obj, print.lst;
link main+input+calc+print, multi.exe, multi.map;
multi
```
输入 2026、11 即可得到与作业 6 相同的日历。
