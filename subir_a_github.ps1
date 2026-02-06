# Script para subir el proyecto a GitHub
# Ejecutar en PowerShell desde esta carpeta (web_medio_ambiente)
# O desde la carpeta raíz: .\web_medio_ambiente\subir_a_github.ps1

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

Write-Host "Inicializando repositorio en: $scriptDir" -ForegroundColor Cyan
if (-not (Test-Path .git)) { git init }

Write-Host "Añadiendo archivos..." -ForegroundColor Cyan
git add .

Write-Host "Estado:" -ForegroundColor Cyan
git status

$msg = Read-Host "Mensaje del commit (Enter = 'first commit')"
if ([string]::IsNullOrWhiteSpace($msg)) { $msg = "first commit" }
git commit -m $msg

Write-Host "Rama main y remote..." -ForegroundColor Cyan
git branch -M main
$remote = git remote get-url origin 2>$null
if (-not $remote) {
    git remote add origin "https://github.com/juanpaa777/Aplicaci-n-Web-para-cuidado-del-medio-ambiente.git"
}
Write-Host "Subiendo a GitHub..." -ForegroundColor Green
git push -u origin main

Write-Host "Listo. Repositorio: https://github.com/juanpaa777/Aplicaci-n-Web-para-cuidado-del-medio-ambiente" -ForegroundColor Green
