# Run in PowerShell. Credentials remain in this process and its children.
param(
    [switch]$Initialize,
    [string]$Psql = 'C:\Program Files\PostgreSQL\18\bin\psql.exe',
    [string]$Certificate = "$HOME\Downloads\prod-ca-2021.crt"
)
$ErrorActionPreference = 'Stop'
$server = 'aws-0-eu-west-1.pooler.supabase.com'
$project = 'awygdhahlhaouhehysiz'
if (!(Test-Path -LiteralPath $Psql)) { throw 'Specify the PostgreSQL psql.exe path with -Psql.' }
if (!(Test-Path -LiteralPath $Certificate -PathType Leaf)) {
    if ($PSBoundParameters.ContainsKey('Certificate')) { throw 'Certificate file missing.' }
    $url = 'https://supabase-downloads.s3-ap-southeast-1.amazonaws.com/prod/ssl/prod-ca-2021.crt'
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $Certificate
}
$ca = (Resolve-Path -LiteralPath $Certificate).Path
$oldCa = $env:PGSSLROOTCERT
$oldMode = $env:PGSSLMODE
$oldPassword = $env:PGPASSWORD
try {
    $env:PGSSLROOTCERT = $ca
    $env:PGSSLMODE = 'verify-full'
    $common = @('-X','-v','ON_ERROR_STOP=1','-h',$server,'-p','5432','-d','postgres')
    if ($Initialize) {
        Write-Host 'Enter the CAT201 project database password first. Then choose a unique cat201_app password twice.'
        & $Psql @common -U "postgres.$project" -W -c '\password cat201_app'
        if ($LASTEXITCODE -ne 0) { throw 'Application role setup failed.' }
    }
    $credential = Get-Credential -UserName "cat201_app.$project" -Message 'Enter the CAT201 application role password'
    $env:PGPASSWORD = $credential.GetNetworkCredential().Password
    $result = & $Psql @common -U "cat201_app.$project" -w -At -c "SELECT current_user FROM (SELECT count(*) FROM cat201.food_items) AS menu"
    if ($LASTEXITCODE -ne 0 -or $result -ne 'cat201_app') { throw 'CAT201 menu connection failed.' }
    $env:FOOD_DB_URL = "jdbc:postgresql://$server" + ":5432/postgres?sslmode=verify-full&sslrootcert=" + [uri]::EscapeDataString($ca)
    $env:FOOD_DB_USER = "cat201_app.$project"
    $env:FOOD_DB_PASSWORD = $env:PGPASSWORD
    Write-Host 'Connected to CAT201. Start Tomcat from this shell.'
} finally {
    $env:PGPASSWORD = $oldPassword
    $env:PGSSLROOTCERT = $oldCa
    $env:PGSSLMODE = $oldMode
}
