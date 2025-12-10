@echo off
REM Start Tomcat with MySQL database credentials

set CATALINA_HOME=C:\Users\hp\Downloads\apache-tomcat-10.1.49-windows-x64\apache-tomcat-10.1.49
set CATALINA_BASE=%CATALINA_HOME%

REM Set database connection environment variables
REM Update these with your actual MySQL credentials
set DB_URL=jdbc:mysql://localhost:3306/fintech?useSSL=false^&allowPublicKeyRetrieval=true^&serverTimezone=UTC
set DB_USER=root
set DB_PASSWORD=

REM Export variables for Tomcat child process
setx DB_URL "%DB_URL%"
setx DB_USER "%DB_USER%"
setx DB_PASSWORD "%DB_PASSWORD%"

echo Starting Tomcat with database configuration...
echo DB_URL=%DB_URL%
echo DB_USER=%DB_USER%

cd /d "%CATALINA_HOME%\bin"
call catalina.bat start

pause
