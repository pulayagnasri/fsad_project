@echo off
cd /d "C:\Program Files\MySQL\MySQL Server 8.0\bin"

REM Start mysqld on alternate port with skip-grant-tables
start /B mysqld.exe --datadir="C:\ProgramData\MySQL\MySQL Server 8.0\Data" --skip-grant-tables --port=3307 --skip-networking=0

REM Wait for mysqld to fully start
timeout /t 8 /nobreak > nul

REM Reset root password via port 3307
mysql.exe -u root -P 3307 -h 127.0.0.1 -e "FLUSH PRIVILEGES; ALTER USER 'root'@'localhost' IDENTIFIED BY 'root'; FLUSH PRIVILEGES;" 2>&1

echo Exit code: %ERRORLEVEL%

REM Kill the temporary mysqld
taskkill /F /IM mysqld.exe /T > nul 2>&1
timeout /t 2 /nobreak > nul
echo Done.
