# 作业 6：输出日历

## 内容
- 输入年份 1900～2099、月份 1～12，输出英文月份日历。
- 过程封装、寄存器/数据段/栈三种参数传递方式。
- MAINCODE/SUBCODE 两个代码段，远调用与近调用对比。
- 条件跳转越界（A2053）演示与修复；短/近/远跳转机器码。
- C 版本及反汇编注释。

## 文件
- `CAL.ASM` / `CAL.EXE` / `CAL.LST`
- `MINI.ASM` / `MINI.EXE` / `MINI.LST`：两代码段远调用演示
- `JUMP.ASM` / `JUMP.LST`：条件跳转越界错误演示
- `JUMPFIX.ASM` / `JUMPFIX.EXE` / `JUMPFIX.LST`：反条件 + 近跳转修复
- `CALC.C` / `CALC.EXE` / `CALC.ASM` / `CALC.MAP`、`CALC_ANNOTATED.TXT`
- `实验报告.docx`、`screenshots/`

## 运行
```dos
cal        ; 输入 2026、11 → 2026 年 11 月日历
calc       ; C 版本
```
