param([switch]$SkipBuild)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
if (-not $env:DB_USER) { throw 'Set DB_USER before starting Tomcat.' }
if (-not $env:DB_PORT) { $env:DB_PORT = '3307' }
if (-not $env:CATALINA_HOME) { $env:CATALINA_HOME = 'C:\Tools\apache-tomcat-10.1.62' }
$env:CATALINA_BASE = Join-Path $root 'target\dev-tomcat'
if (-not (Test-Path "$env:CATALINA_HOME\bin\catalina.bat")) { throw 'Set CATALINA_HOME to your Tomcat 10.1 installation.' }
if (Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue) {
    throw 'Port 8080 is already in use. Stop the current development Tomcat before rebuilding and restarting.'
}
if (-not (Test-Path "$env:CATALINA_BASE\conf\server.xml")) {
    New-Item -ItemType Directory -Force -Path $env:CATALINA_BASE | Out-Null
    Copy-Item "$env:CATALINA_HOME\conf" "$env:CATALINA_BASE\conf" -Recurse
}
foreach ($directory in @('logs', 'temp', 'work', 'webapps', 'conf\Catalina\localhost')) {
    New-Item -ItemType Directory -Force -Path (Join-Path $env:CATALINA_BASE $directory) | Out-Null
}
Push-Location $root
try {
    if (-not $SkipBuild) {
        & mvn package
        if ($LASTEXITCODE -ne 0) { throw 'Maven build failed.' }
    }
    $docBase = (Join-Path $root 'target\uitm-green-campus').Replace('\', '/')
    if (-not (Test-Path "$docBase\WEB-INF\classes")) { throw 'Build the application first.' }
    $context = '<Context docBase="' + [System.Security.SecurityElement]::Escape($docBase) + '" reloadable="false" />'
    Set-Content -Path "$env:CATALINA_BASE\conf\Catalina\localhost\uitm-green-campus.xml" -Value $context -Encoding UTF8
    & "$env:CATALINA_HOME\bin\catalina.bat" run
} finally {
    Pop-Location
}
