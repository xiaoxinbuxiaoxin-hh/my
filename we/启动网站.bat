@echo off
chcp 65001 >nul
title 陈柏砚 · 个人网站服务器

:: 检查 Python
python --version >nul 2>&1
if %errorlevel% equ 0 goto :run

:: 没有 Python，询问是否自动安装
echo [提示] 您的电脑未安装 Python
echo.
echo 为了运行此网站，需要安装 Python（约 25MB）
echo 是否自动下载并安装？
echo.
echo [Y] 是，自动安装 [N] 否，退出
echo.
choice /c YN /n /m "请选择 (Y/N): "

if errorlevel 2 goto :end
if errorlevel 1 goto :install

:install
echo.
echo 正在下载 Python 安装包...
curl -L -o python_installer.exe https://www.python.org/ftp/python/3.12.0/python-3.12.0.exe
echo 正在安装（请勾选 "Add Python to PATH"）...
start /wait python_installer.exe /quiet InstallAllUsers=1 PrependPath=1
del python_installer.exe
echo 安装完成，请重新双击此文件
pause
goto :end

:run
echo 正在启动服务器...
start http://localhost:8080
python -m http.server 8080

:end