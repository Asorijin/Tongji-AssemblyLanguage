# 汇编语言课程作业与期末项目

姓名：韩一墨    学号：2353914

本目录按课程作业编号组织，每题一个独立文件夹；另外包含学习文档和期末项目。

## 目录

| 目录 | 内容 |
| --- | --- |
| `assignment01-helloworld/` | Hello World：传统汇编/链接、DEBUG -u、debug -e 写内存 |
| `assignment02-ascii/` | ASCII 表：LOOP、条件跳转、C 反汇编 |
| `assignment03-sum/` | 1+2+…+100：寄存器/内存/栈、输入 n、C 反汇编 |
| `assignment04-multiplication/` | 九九乘法表、错误表检查、C 全局/局部数组 |
| `assignment05-fibonacci/` | 递归 Fibonacci 大数（n≤100）、栈分析 |
| `assignment06-calendar/` | 日历输出、双代码段、远调用、跳转越界 |
| `assignment07-multimodule-calendar/` | 多模块日历、宏、PUBLIC/EXTRN、近/远调用对比 |
| `assignment08-salary/` | 工资计算、16 字节 table 段、dword÷word、14 列输出 |
| `assignment09-into/` | 重写 INTO（INT 4）中断服务程序、C 内联汇编 |
| `final-project-snake/` | 期末项目：30×15 地图的汇编贪吃蛇 |
| `study-notes/` | 8086 汇编语言学习文档 |

每个作业文件夹通常包含：源码（.ASM/.C）、可执行文件（.EXE）、Word 实验报告、运行/DEBUG 截图；
部分作业还包含编译器生成的 .ASM/.MAP/.LST 和反汇编注释。

## 运行环境

- DOSBox 0.74
- MASM 5.0 + LINK 3.60
- FreeDOS DEBUG.COM（兼容 MS-DOS DEBUG 命令）
- Turbo C 2.01（C 语言部分）；Turbo C 的内联汇编通常需要 TASM，作业 9 的说明中给出了用 MASM 汇编
  Turbo C 生成 ASM 的替代方法。

各作业的编译/运行命令见对应文件夹的 `README.md` 和实验报告。

## 说明

- 所有程序均在 DOSBox 中实际汇编、链接、运行和截图；报告中的截图来自真实运行。
- 文件路径、源文件名遵循 DOS 8.3 规则，便于在 DOSBox 中直接使用。
- 期末贪吃蛇的地图大小为 30×15，可通过源码顶部的 `MAP_W` / `MAP_H` 修改。

## 快速运行（Windows 推荐）

这些程序是 16 位 DOS 程序，不能直接双击 `.EXE` 运行，需要 DOSBox 0.74。

1. 双击根目录的 `RUN.bat`。
2. 在菜单中选择编号（1～20），程序会在 DOSBox 中启动。
3. 退出 DOSBox 后，下次再双击 `RUN.bat` 重新选择即可。

启动器会自动把各题的可执行文件复制到 **ASCII 路径** `C:\Users\Public\ASMRUN`，
因为 DOSBox 直接挂载含中文的路径会失败（本项目目录含中文）。
如果菜单提示找不到 DOSBox，请先运行根目录提供的
`DOSBox0.74-win32-installer.zip` 安装 DOSBox 0.74。

需要输入数据的程序：

- `SUMN.EXE`（菜单 6）：输入 1～100 的整数并回车；
- `FIB.EXE`（菜单 13）：输入 1～100 的 n 并回车；
- `CAL.EXE`（菜单 15）、`MULTI.EXE`（菜单 17）：输入年份（如 2026）和月份（如 11），每次输入后回车。

贪吃蛇（菜单 20）：方向键/WASD 移动，P 暂停，R 重开，ESC 退出；地图 30×15。

### 手动运行

也可以在 DOSBox 中手动执行（注意不要把含中文的项目路径直接 `mount`）：

```dos
mount c C:\Users\Public\ASMRUN
c:
SNAKE.EXE
```

或者把 `C:\Users\Public\ASMRUN` 换成任意**纯英文路径**（里面放你要运行的 EXE）。
