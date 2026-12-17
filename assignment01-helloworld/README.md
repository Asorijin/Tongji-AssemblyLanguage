# 作业 1：Hello World

## 内容
- 传统方式：源码 → MASM → LINK → EXE，并用 DEBUG 的 `u` 反汇编对照机器码。
- 另类方式：不经过汇编器/链接器，用 `debug -e` 把机器码和字符串写入内存后执行。

## 文件
- `HELLO.ASM`：源代码
- `HELLO.EXE` / `HELLO.OBJ`：可执行文件/目标文件
- `传统方式-实验报告.docx`：汇编、链接、运行、DEBUG 反汇编、单步、机器码对照
- `debug-e方式-实验报告.docx`：debug -e 写入内存并执行的完整过程
- `screenshots/`：运行与 DEBUG 截图

## 编译与运行
```dos
masm hello.asm;
link hello.obj;
hello
debug hello.exe
```
DEBUG 中：
```text
u 0000 0010        ; 从入口反汇编
r                  ; 查看寄存器
t / t / t          ; 单步
```
另类方式命令见 `debug-e方式-实验报告.docx`。
