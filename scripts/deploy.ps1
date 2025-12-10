<#
Deploy helper for JavaWeb
Usage:
  .\deploy.ps1 -TomcatHome 'C:\tools\apache-tomcat-10.1.49'       # uses given Tomcat path
  .\deploy.ps1 -JPDA                                           # uses TOMCAT_HOME env and starts JPDA

This script does not embed DB credentials. Set DB env vars separately:
  $env:DB_URL, $env:DB_USER, $env:DB_PASSWORD
#>
Param(
    [string]$TomcatHome = $env:TOMCAT_HOME,
    [switch]$JPDA
)

if (-not $TomcatHome) {
    Write-Error "Tomcat home not provided. Provide -TomcatHome or set TOMCAT_HOME environment variable to a valid Tomcat install path."
    exit 1
}

# Normalize TomcatHome: allow user to pass a path that ends with \bin or \webapps
$normalized = $TomcatHome.TrimEnd('\')
if ($normalized.ToLower().EndsWith('\bin')) {
    $normalized = Split-Path -Parent $normalized
} elseif ($normalized.ToLower().EndsWith('\webapps')) {
    $normalized = Split-Path -Parent $normalized
}

if (-not (Test-Path $normalized)) {
    Write-Error "Tomcat home not found at path '$normalized'. Provide -TomcatHome or set TOMCAT_HOME to a valid Tomcat install path."
    exit 1
}

$TomcatHome = $normalized
Write-Host "Using TomcatHome: $TomcatHome"

# Build
Write-Host "Running: mvn clean package"
$mv = Start-Process -FilePath mvn -ArgumentList 'clean','package' -NoNewWindow -Wait -PassThru
if ($mv.ExitCode -ne 0) {
    Write-Error "Maven build failed (exit code $($mv.ExitCode)). Fix build errors first."
    exit $mv.ExitCode
}

# Find WAR
$war = Get-ChildItem -Path target -Filter *.war | Select-Object -First 1
if (-not $war) {
    Write-Error "WAR not found in target/. Ensure the build produced a WAR file."
    exit 1
}

# Copy WAR
 $dest = Join-Path $TomcatHome 'webapps'
Write-Host "Copying $($war.FullName) -> $dest"
Copy-Item -Path $war.FullName -Destination $dest -Force

# Start Tomcat
if ($JPDA) {
    Write-Host "Starting Tomcat with JPDA (remote debug)"
    & "$TomcatHome\bin\catalina.bat" jpda start
} else {
    Write-Host "Starting Tomcat"
    & "$TomcatHome\bin\catalina.bat" start
}
Write-Host "Deployment complete. Check Tomcat logs in $TomcatHome\logs for startup status."