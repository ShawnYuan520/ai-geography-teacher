@echo off
cd /d "%~dp0"
title 地小理 - AI地理教师

echo.
echo   ==================================
echo     地小理 - AI地理教师
echo   ==================================
echo.

:: 检查Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo   [错误] 未找到Python环境
    echo   大部分Windows电脑自带Python
    echo   如果没有，请从 python.org 下载安装
    pause
    exit /b 1
)

:: 检查端口8000
netstat -ano | findstr ":8000.*LISTENING" >nul 2>&1
if %errorlevel% equ 0 (
    echo   [提示] 端口8000已被占用，尝试其他端口...
    set PORT=8001
) else (
    set PORT=8000
)

:: 启动服务器（后台最小化）
start /min "地小理" python -m http.server %PORT%

:: 等待启动
timeout /t 2 /nobreak >nul

:: 打开 Edge 应用模式
start msedge --app=http://localhost:%PORT% --window-size=1280,800 2>nul
if %errorlevel% neq 0 (
    start http://localhost:%PORT%
)

echo.
echo   已启动！如浏览器未打开，手动访问 http://localhost:%PORT%
echo   使用完毕后关闭此窗口
echo.
pause
