# 作业 5：递归调用（Fibonacci 大数）

## 内容
- 输入 n（1～100），递归计算并输出 F(n)。
- F(100)=354224848179261915075，使用 24 位十进制数组实现大整数，并用 FLAG 记忆化。
- 分析并扩大栈空间；DEBUG 单步观察 CALL/RET 与 SP/栈内容变化。
- C 版本与反汇编注释。

## 文件
- `FIB.ASM` / `FIB.EXE` / `FIB.LST`
- `FIBC.C` / `FIBC.EXE` / `FIBC.ASM` / `FIBC.MAP`
- `FIBC_ANNOTATED.TXT`
- `实验报告.docx`、`screenshots/`（含 n=10、n=100、DEBUG 栈跟踪）

## 运行
```dos
fib        ; 输入 10 → 55；输入 100 → 354224848179261915075
fibc       ; C 版本
```
