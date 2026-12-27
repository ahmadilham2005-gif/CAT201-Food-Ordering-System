# Build with a JDK and Tomcat 10.1. Fetch pgJDBC when it is not cached.
param(
    [string]$Tomcat = $env:CATALINA_HOME,
    [string]$Jdk = $env:JAVA_HOME,
    [string]$Driver = "$HOME\.m2\repository\org\postgresql\postgresql\42.7.15\postgresql-42.7.15.jar"
)
$ErrorActionPreference = 'Stop'
if (!(Test-Path -LiteralPath $Driver) -and !$PSBoundParameters.ContainsKey('Driver')) {
    $Driver = Join-Path $PSScriptRoot 'target\postgresql-42.7.15.jar'
    New-Item -ItemType Directory -Force -Path (Split-Path $Driver) | Out-Null
    $url = 'https://repo.maven.apache.org/maven2/org/postgresql/postgresql/42.7.15/postgresql-42.7.15.jar'
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $Driver
    $checksum = (Invoke-RestMethod -Uri "$url.sha1").ToString().Trim()
    if ((Get-FileHash -Algorithm SHA1 -LiteralPath $Driver).Hash -ne $checksum) { throw 'JDBC download failed integrity check' }
}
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
