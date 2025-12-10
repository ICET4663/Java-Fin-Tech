param(
    [string]$TomcatPath = "C:\Users\hp\Downloads\apache-tomcat-10.1.49-windows-x64\apache-tomcat-10.1.49",
    [string]$ProjectPath = "C:\Users\hp\Downloads\JavaWeb"
)

Write-Host "=== NaijaWallet Quick Start ===" -ForegroundColor Green

Write-Host "`n[1/5] Stopping existing Tomcat processes..." -ForegroundColor Yellow
Stop-Process -Name java -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

Write-Host "[2/5] Building project with Maven..." -ForegroundColor Yellow
cd $ProjectPath
mvn clean package -q -DskipTests
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed!" -ForegroundColor Red
    exit 1
}
Write-Host "Build successful" -ForegroundColor Green

Write-Host "`n[3/5] Deploying WAR to Tomcat..." -ForegroundColor Yellow
$warFile = "$ProjectPath\target\JavaWeb-1.0-SNAPSHOT.war"
$webappsDir = "$TomcatPath\webapps"

if (!(Test-Path $warFile)) {
    Write-Host "WAR file not found at $warFile" -ForegroundColor Red
    exit 1
}

Copy-Item $warFile $webappsDir -Force
Write-Host "WAR deployed" -ForegroundColor Green

Write-Host "`n[4/5] Starting Tomcat..." -ForegroundColor Yellow
$env:CATALINA_HOME = $TomcatPath
cmd /c "cd /d "$TomcatPath\bin" && start catalina.bat start"

Write-Host "Tomcat start command issued" -ForegroundColor Green

Write-Host "`n[5/5] Waiting for Tomcat to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

$javaProc = Get-Process java -ErrorAction SilentlyContinue
if ($javaProc) {
    Write-Host "`nTomcat is running successfully!" -ForegroundColor Green
}
else {
    Write-Host "`nTomcat startup in progress. Check logs at: $TomcatPath\logs" -ForegroundColor Yellow
}

Write-Host "`n=== Application Ready ===" -ForegroundColor Green
Write-Host "Login: http://localhost:8080/JavaWeb-1.0-SNAPSHOT/index.jsp" -ForegroundColor Cyan
Write-Host "Dashboard: http://localhost:8080/JavaWeb-1.0-SNAPSHOT/web/dashboard/dashboard.jsp" -ForegroundColor Cyan
