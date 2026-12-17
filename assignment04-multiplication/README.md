# 作业 4：乘法指令和过程调用

## 内容
1. 输出下三角九九乘法表；用 CALL/RET 封装输出过程，过程内保存/恢复寄存器。
2. 检查给定的 9×9 表，输出错误位置；使用双重循环、TABLE[BX+SI] 寻址和过程调用。
3. C 版本及反汇编注释，并比较表作为全局/局部数组的差异。

## 文件
- `MUL9.ASM` / `MUL9.EXE`：九九乘法表
- `MULERR.ASM` / `MULERR.EXE`：纠错
- `MUL9C.C/.EXE/.ASM/.MAP`、`MULERRG.C/.EXE/.ASM/.MAP`、`MULERRL.C/.EXE/.ASM/.MAP`
- `MUL9C_ANNOTATED.TXT`、`MULERRG_ANNOTATED.TXT`、`MULERRL_NOTES.TXT`
- `实验报告.docx`、`screenshots/`

## 运行
```dos
mul9       ; 输出 9 行下三角表
mulerr     ; 输出 5 个错误位置和 accomplish!
mul9c / mulerrg / mulerrl    ; C 版本
```
