# Renderiza un HTML a PDF con Edge o Chrome en modo headless.
#
# Uso:
#   .\.agents\skills\pdf-moderno\crear_pdf.ps1 `
#     -Html Cerebro\salidas\documento.html `
#     -Pdf  Cerebro\salidas\documento.pdf
#
# Opcional: -Browser "C:\ruta\a\chrome.exe"

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$Html,
    [Parameter(Mandatory = $true)][string]$Pdf,
    [string]$Browser
)

$ErrorActionPreference = "Stop"

function Resolver-Ruta([string]$ruta) {
    if ([System.IO.Path]::IsPathRooted($ruta)) {
        return [System.IO.Path]::GetFullPath($ruta)
    }
    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location).Path $ruta))
}

$htmlPath = Resolver-Ruta $Html
if (-not (Test-Path $htmlPath)) { throw "No existe el HTML: $htmlPath" }

$pdfPath = Resolver-Ruta $Pdf
$pdfDir = Split-Path -Parent $pdfPath
if (-not (Test-Path $pdfDir)) { New-Item -ItemType Directory -Path $pdfDir | Out-Null }
if (Test-Path $pdfPath) { Remove-Item $pdfPath -Force }

$candidatos = @()
if ($Browser) { $candidatos += $Browser }
$candidatos += @(
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
)
$exe = $candidatos | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $exe) {
    throw "No encontré Edge ni Chrome. Instala uno o pasa -Browser con la ruta al ejecutable."
}

$uri = ([System.Uri]$htmlPath).AbsoluteUri
$perfil = Join-Path $env:TEMP ("arvyon-pdf-" + [guid]::NewGuid().ToString("N"))
$argumentos = @(
    "--headless=new",
    "--disable-gpu",
    "--no-pdf-header-footer",
    "--run-all-compositor-stages-before-draw",
    "--virtual-time-budget=10000",
    "--user-data-dir=$perfil",
    "--print-to-pdf=$pdfPath",
    $uri
)

$errLog = Join-Path $env:TEMP ("arvyon-pdf-" + [guid]::NewGuid().ToString("N") + ".log")
$outLog = Join-Path $env:TEMP ("arvyon-pdf-" + [guid]::NewGuid().ToString("N") + ".out")
$proceso = Start-Process -FilePath $exe -ArgumentList $argumentos -Wait -NoNewWindow -PassThru `
    -RedirectStandardError $errLog -RedirectStandardOutput $outLog
Remove-Item $errLog, $outLog -Force -ErrorAction SilentlyContinue

for ($i = 0; $i -lt 20 -and -not (Test-Path $pdfPath); $i++) {
    Start-Sleep -Milliseconds 500
}
Remove-Item $perfil -Recurse -Force -ErrorAction SilentlyContinue

if (-not (Test-Path $pdfPath)) {
    throw "El navegador no generó el PDF. Revisa que el HTML exista y que no haya otra instancia bloqueando el perfil."
}

$info = Get-Item $pdfPath
Write-Host ("PDF generado: {0} ({1:N0} KB)" -f $info.FullName, ($info.Length / 1KB))
