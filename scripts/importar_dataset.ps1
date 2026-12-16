param([string]$RepositorioLocal = "")
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$relativa = 'data/raw/simce4b2025_rbd_final.csv'
$destino = Join-Path $raiz $relativa
if (Test-Path -LiteralPath $destino) { throw "El CSV ya existe. No se sobrescribira: $destino" }
$temp = $null
try {
    if ($RepositorioLocal) {
        $origen = Join-Path $RepositorioLocal $relativa
    } else {
        $temp = Join-Path ([System.IO.Path]::GetTempPath()) ('simce-' + [guid]::NewGuid().ToString())
        git clone --depth 1 https://github.com/jorge170102/f1_s01_evaluacion_entregable_grupo7.git $temp
        if ($LASTEXITCODE -ne 0) { throw 'No fue posible clonar el repositorio anterior.' }
        $origen = Join-Path $temp $relativa
    }
    if (-not (Test-Path -LiteralPath $origen -PathType Leaf)) { throw "No se encontro el CSV: $origen" }
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $destino) | Out-Null
    Copy-Item -LiteralPath $origen -Destination $destino
    Get-FileHash -LiteralPath $destino -Algorithm SHA256
} finally {
    if ($temp -and (Test-Path -LiteralPath $temp)) { Remove-Item -LiteralPath $temp -Recurse -Force }
}
