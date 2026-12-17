# 作业 8：工资计算（王爽教材课程设计 1）

## 内容
- 1975～1995 共 21 年的收入（dword）、雇员（word），计算人均收入（取整）。
- 写入 16 字节/行的 table 段：年 4 + 空格 + 收入 dword 4 + 空格 + 雇员 word 2 + 空格 + 人均 word 2 + 空格。
- 多源程序（MAIN/DATA/TABLE），TABLE 为独立段，用 ES 访问。
- 输出按 14 字符列宽对齐；32 位除以 16 位注意 DX:AX 和除法溢出。

## 文件
- `MAIN.ASM`、`DATA.ASM`、`TABLE.ASM`
- `SALARY.EXE`、`SALARY.MAP`、`OUT.TXT`（程序输出文本）
- `实验报告.docx`、`screenshots/`

## 编译与运行
```dos
masm main.asm;
masm data.asm;
masm table.asm;
link main+data+table, salary.exe, salary.map;
salary
```
