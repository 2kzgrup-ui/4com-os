$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$required = @(
    "README.md",
    "documentation/fase-1-fundacao.md",
    "build/auto/config",
    "build/auto/build",
    "build/config/package-lists/4com.list.chroot",
    "build/config/includes.chroot/usr/local/bin/4com-control",
    "build/config/includes.chroot/usr/local/bin/4com-optimize",
    "build/config/includes.chroot/usr/local/bin/4com-update",
    "packages/legacy-program/README.md",
    "scripts/build-iso.sh",
    "scripts/install-build-deps.sh"
)

$missing = @($required | Where-Object { -not (Test-Path (Join-Path $root $_)) })
if ($missing.Count -gt 0) {
    throw ("Arquivos obrigatórios ausentes: " + ($missing -join [Environment]::NewLine))
}

$scripts = @(
    "build/auto/config",
    "build/auto/build",
    "build/auto/clean",
    "scripts/build-iso.sh",
    "scripts/install-build-deps.sh",
    "scripts/validate-live-build.sh"
)
foreach ($script in $scripts) {
    $firstLine = Get-Content (Join-Path $root $script) -TotalCount 1
    if ($firstLine -notmatch '^#!/bin/sh') { throw "Shebang inválido em $script" }
}

Write-Host "4COM OS: estrutura da Fase 1 validada ($($required.Count) arquivos-chave)."
