@echo off
echo ====================================
echo      ApacheAnswer 启动程序
echo ====================================
echo.

REM 检查是否在正确目录
if not exist "cmd\answer\answer.exe" (
    echo 错误：找不到 answer.exe
    echo 请先运行 构建程序.bat
    pause
    exit
)

if not exist "answer.yaml" (
    echo 错误：找不到 answer.yaml 配置文件
    echo 正在创建默认配置文件...
    
    echo # ApacheAnswer 配置文件 > answer.yaml
    echo data: >> answer.yaml
    echo   database: >> answer.yaml
    echo     driver: "sqlite3" >> answer.yaml
    echo     connection: "./data.db" >> answer.yaml
    echo. >> answer.yaml
    echo server: >> answer.yaml
    echo   http: >> answer.yaml
    echo     addr: "0.0.0.0:9080" >> answer.yaml
    
    echo 已创建 answer.yaml
)

echo 正在启动 ApacheAnswer...
echo 访问地址：http://localhost:9080
echo 按 Ctrl+C 停止程序
echo.

cd cmd\answer
answer.exe run -c ..\..\answer.yaml

pause