# 作业 3：求和

## 内容
- 1+2+…+100 = 5050，演示结果放在寄存器、数据段、栈三种位置。
- 输入 1～100 的 n，输出 1+2+…+n。
- C 版本及反汇编注释。

## 文件
- `SUM.ASM` / `SUM.EXE`：三种结果存放方式
- `SUMN.ASM` / `SUMN.EXE`：输入 n 的版本
- `SUMC.C` / `SUMC.EXE`、`SUMC.ASM`、`SUMC.MAP`：C 版本与反汇编资料
- `SUMC_ANNOTATED.TXT`：反汇编注释
- `实验报告.docx`、`screenshots/`

## 运行
```dos
sum        ; 输出 Register/Memory/Stack 三行 5050
sumn       ; 输入 100 → 5050；输入 50 → 1275
sumc       ; C 版本输出 5050
```
