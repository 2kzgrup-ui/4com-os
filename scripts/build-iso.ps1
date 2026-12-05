param(
    [string]$Distribution = "Debian",
    [switch]$Clean
)

$ErrorActionPreference = "Stop"
$projectWindows = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) {
    throw "WSL não está disponível. Instale o WSL antes de gerar a ISO."
}

$distros = @(wsl.exe --list --quiet 2>$null | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if ($distros -notcontains $Distribution) {
    Write-Host "A distribuição WSL '$Distribution' não está instalada."
    Write-Host "Instale-a com: wsl --install -d $Distribution"
    exit 2
}

$projectWsl = (wsl.exe -d $Distribution -- wslpath -a "$projectWindows").Trim()
$cleanArg = if ($Clean) { "CLEAN_BUILD=1 " } else { "" }
$command = "cd '$projectWsl' && ${cleanArg}bash scripts/build-iso.sh"
wsl.exe -d $Distribution -- bash -lc $command
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
