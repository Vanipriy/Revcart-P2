@echo off
echo Stopping RevCart Services...

echo Stopping Docker containers...
docker-compose down

echo Stopping Java processes...
for /f "tokens=2" %%i in ('tasklist /fi "imagename eq java.exe" /fo csv ^| find "java.exe"') do (
    echo Stopping Java process %%i
    taskkill /pid %%i /f 2>nul
)

echo Stopping Node.js processes...
for /f "tokens=2" %%i in ('tasklist /fi "imagename eq node.exe" /fo csv ^| find "node.exe"') do (
    echo Stopping Node.js process %%i
    taskkill /pid %%i /f 2>nul
)

echo All services stopped!