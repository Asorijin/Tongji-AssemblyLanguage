@echo off
setlocal EnableExtensions
%SystemRoot%\System32\chcp.com 936 >nul
title 汇编课程作业启动器
set "ROOT=%~dp0"
if not defined PUBLIC set "PUBLIC=%TEMP%"
set "RUN=%PUBLIC%\ASMRUN"
if not exist "%RUN%" mkdir "%RUN%" >nul 2>&1
if not exist "%RUN%" (
    echo 无法创建运行目录 "%RUN%"
    pause
    exit /b 1
)

rem 把所有可执行文件复制到 ASCII 路径，避免 DOSBox 挂载中文路径失败
copy /Y "%ROOT%assignment01-helloworld\HELLO.EXE" "%RUN%\HELLO.EXE" >nul 2>&1
copy /Y "%ROOT%assignment02-ascii\ASCII_L.EXE" "%RUN%\ASCII_L.EXE" >nul 2>&1
copy /Y "%ROOT%assignment02-ascii\ASCII_J.EXE" "%RUN%\ASCII_J.EXE" >nul 2>&1
copy /Y "%ROOT%assignment02-ascii\ASCII.EXE" "%RUN%\ASCII.EXE" >nul 2>&1
copy /Y "%ROOT%assignment03-sum\SUM.EXE" "%RUN%\SUM.EXE" >nul 2>&1
copy /Y "%ROOT%assignment03-sum\SUMN.EXE" "%RUN%\SUMN.EXE" >nul 2>&1
copy /Y "%ROOT%assignment03-sum\SUMC.EXE" "%RUN%\SUMC.EXE" >nul 2>&1
copy /Y "%ROOT%assignment04-multiplication\MUL9.EXE" "%RUN%\MUL9.EXE" >nul 2>&1
copy /Y "%ROOT%assignment04-multiplication\MULERR.EXE" "%RUN%\MULERR.EXE" >nul 2>&1
copy /Y "%ROOT%assignment04-multiplication\MUL9C.EXE" "%RUN%\MUL9C.EXE" >nul 2>&1
copy /Y "%ROOT%assignment04-multiplication\MULERRG.EXE" "%RUN%\MULERRG.EXE" >nul 2>&1
copy /Y "%ROOT%assignment04-multiplication\MULERRL.EXE" "%RUN%\MULERRL.EXE" >nul 2>&1
copy /Y "%ROOT%assignment05-fibonacci\FIB.EXE" "%RUN%\FIB.EXE" >nul 2>&1
copy /Y "%ROOT%assignment05-fibonacci\FIBC.EXE" "%RUN%\FIBC.EXE" >nul 2>&1
copy /Y "%ROOT%assignment06-calendar\CAL.EXE" "%RUN%\CAL.EXE" >nul 2>&1
copy /Y "%ROOT%assignment06-calendar\CALC.EXE" "%RUN%\CALC.EXE" >nul 2>&1
copy /Y "%ROOT%assignment07-multimodule-calendar\MULTI.EXE" "%RUN%\MULTI.EXE" >nul 2>&1
copy /Y "%ROOT%assignment08-salary\SALARY.EXE" "%RUN%\SALARY.EXE" >nul 2>&1
copy /Y "%ROOT%assignment09-into\INTO.EXE" "%RUN%\INTO.EXE" >nul 2>&1
copy /Y "%ROOT%final-project-snake\SNAKE.EXE" "%RUN%\SNAKE.EXE" >nul 2>&1

rem 查找 DOSBox 0.74
set "DOSBOX="
if exist "C:\DOSBox074\DOSBox.exe" set "DOSBOX=C:\DOSBox074\DOSBox.exe"
if not defined DOSBOX if exist "C:\Program Files (x86)\DOSBox-0.74\DOSBox.exe" set "DOSBOX=C:\Program Files (x86)\DOSBox-0.74\DOSBox.exe"
if not defined DOSBOX if exist "C:\Program Files\DOSBox-0.74\DOSBox.exe" set "DOSBOX=C:\Program Files\DOSBox-0.74\DOSBox.exe"
if not defined DOSBOX (
    echo.
    echo 未找到 DOSBox 0.74。
    echo 请先运行本目录中的 DOSBox0.74-win32-installer.zip 安装 DOSBox，
    echo 或修改本文件中的 DOSBOX 路径。
    echo.
    pause
    exit /b 1
)

:menu
cls
echo ==================================================
echo            汇编语言课程作业启动器
echo ==================================================
echo   1. Hello World（作业1）
echo   2. ASCII 表 - LOOP 版（作业2）
echo   3. ASCII 表 - 条件跳转版（作业2）
echo   4. ASCII 表 - C 版（作业2）
echo   5. 求和 5050（作业3）
echo   6. 输入 n 求和（作业3）
echo   7. 求和 - C 版（作业3）
echo   8. 九九乘法表（作业4）
echo   9. 九九表纠错（作业4）
echo  10. 九九表 - C 版（作业4）
echo  11. 九九表纠错 - C 全局数组（作业4）
echo  12. 九九表纠错 - C 局部数组（作业4）
echo  13. Fibonacci（作业5）
echo  14. Fibonacci - C 版（作业5）
echo  15. 日历（作业6）
echo  16. 日历 - C 版（作业6）
echo  17. 多模块日历（作业7）
echo  18. 工资计算（作业8）
echo  19. INTO 溢出中断（作业9）
echo  20. 贪吃蛇（期末项目）
echo   0. 只打开 DOSBox 命令行
echo   Q. 退出
echo ==================================================
set "PROG="
set /p "CHOICE=请输入编号后按回车: "
if /i "%CHOICE%"=="Q" exit /b 0
if "%CHOICE%"=="0" goto launch
if "%CHOICE%"=="1" set "PROG=HELLO.EXE"
if "%CHOICE%"=="2" set "PROG=ASCII_L.EXE"
if "%CHOICE%"=="3" set "PROG=ASCII_J.EXE"
if "%CHOICE%"=="4" set "PROG=ASCII.EXE"
if "%CHOICE%"=="5" set "PROG=SUM.EXE"
if "%CHOICE%"=="6" set "PROG=SUMN.EXE"
if "%CHOICE%"=="7" set "PROG=SUMC.EXE"
if "%CHOICE%"=="8" set "PROG=MUL9.EXE"
if "%CHOICE%"=="9" set "PROG=MULERR.EXE"
if "%CHOICE%"=="10" set "PROG=MUL9C.EXE"
if "%CHOICE%"=="11" set "PROG=MULERRG.EXE"
if "%CHOICE%"=="12" set "PROG=MULERRL.EXE"
if "%CHOICE%"=="13" set "PROG=FIB.EXE"
if "%CHOICE%"=="14" set "PROG=FIBC.EXE"
if "%CHOICE%"=="15" set "PROG=CAL.EXE"
if "%CHOICE%"=="16" set "PROG=CALC.EXE"
if "%CHOICE%"=="17" set "PROG=MULTI.EXE"
if "%CHOICE%"=="18" set "PROG=SALARY.EXE"
if "%CHOICE%"=="19" set "PROG=INTO.EXE"
if "%CHOICE%"=="20" set "PROG=SNAKE.EXE"
if not defined PROG (
    echo 无效编号，请重新输入。
    timeout /t 1 >nul
    goto menu
)

:launch
set "CONF=%TEMP%\asm_dosbox.conf"
> "%CONF%" echo [sdl]
>> "%CONF%" echo fullscreen=false
>> "%CONF%" echo fulldouble=false
>> "%CONF%" echo output=surface
>> "%CONF%" echo autolock=false
>> "%CONF%" echo [dosbox]
>> "%CONF%" echo machine=svga_s3
>> "%CONF%" echo memsize=16
>> "%CONF%" echo [cpu]
>> "%CONF%" echo core=auto
>> "%CONF%" echo cputype=auto
>> "%CONF%" echo cycles=50000
>> "%CONF%" echo [autoexec]
>> "%CONF%" echo mount c "%RUN%"
>> "%CONF%" echo c:
if defined PROG >> "%CONF%" echo %PROG%
echo 正在启动 DOSBox...
start "" "%DOSBOX%" -conf "%CONF%"
exit /b 0
