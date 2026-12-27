# Offline alternative for a machine with a JDK, Tomcat 10.1 and a cached Oracle driver.
param(
    [string]$Tomcat = $env:CATALINA_HOME,
    [string]$Jdk = $env:JAVA_HOME,
    [string]$Driver = "$HOME\.m2\repository\com\oracle\database\jdbc\ojdbc11\23.2.0.0\ojdbc11-23.2.0.0.jar"
)
$ErrorActionPreference = 'Stop'
foreach ($file in @("$Jdk\bin\javac.exe","$Jdk\bin\jar.exe","$Tomcat\lib\servlet-api.jar",$Driver)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing $file" }
}
$stage = Join-Path $PSScriptRoot ("target\stage-" + [guid]::NewGuid())
$classes = "$stage\WEB-INF\classes"
New-Item -ItemType Directory -Path $classes,"$stage\WEB-INF\lib" -Force | Out-Null
Copy-Item "$PSScriptRoot\src\main\webapp\*" $stage -Recurse -Force
Copy-Item "$PSScriptRoot\src\main\resources\*" $classes -Recurse
Copy-Item -LiteralPath $Driver -Destination "$stage\WEB-INF\lib"
$sources = (Get-ChildItem "$PSScriptRoot\src\main\java" -Recurse -Filter '*.java').FullName
& "$Jdk\bin\javac.exe" --release 17 -encoding UTF-8 -cp "$Tomcat\lib\servlet-api.jar" -d $classes $sources
if ($LASTEXITCODE -ne 0) { throw "Compilation failed" }
& "$Jdk\bin\jar.exe" --create --file "$PSScriptRoot\target\food.war" -C $stage .
if ($LASTEXITCODE -ne 0) { throw "Packaging failed" }
Write-Output "Built target\food.war"
