# 地小理 - AI地理教师 启动脚本
# 双击此文件即可启动

$ErrorActionPreference = "Stop"
$folder = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $folder

Write-Host ""
Write-Host "  ========================================" -ForegroundColor Cyan
Write-Host "    地小理 - AI地理教师" -ForegroundColor Green
Write-Host "  ========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Python
Write-Host "  [1/3] 检测 Python 环境..." -ForegroundColor Yellow
try {
    $null = python --version 2>&1
    Write-Host "  Python 已就绪" -ForegroundColor Green
} catch {
    Write-Host "  X 未找到 Python！" -ForegroundColor Red
    Write-Host "  请安装 Python: https://www.python.org/downloads/" -ForegroundColor White
    Read-Host "按回车键退出"
    exit 1
}

# 启动服务器
Write-Host "  [2/3] 启动服务器..." -ForegroundColor Yellow
$serverJob = Start-Job -ScriptBlock {
    Set-Location $using:folder
    python -m http.server 8000 2>&1 | Out-Null
}

Start-Sleep -Seconds 2

# 打开浏览器
Write-Host "  [3/3] 打开浏览器..." -ForegroundColor Yellow
Start-Process "http://localhost:8000"

Write-Host ""
Write-Host "  ========================================" -ForegroundColor Cyan
Write-Host "  浏览器中将看到"地小理"界面" -ForegroundColor Green
Write-Host "  关闭此窗口将停止服务" -ForegroundColor White
Write-Host "  ========================================" -ForegroundColor Cyan
Write-Host ""

Read-Host "按回车键停止服务并退出"

Stop-Job $serverJob
Remove-Job $serverJob
