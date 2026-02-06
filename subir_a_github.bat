@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo Inicializando repositorio...
if not exist .git git init

echo Añadiendo archivos...
git add .

echo Creando commit...
git commit -m "first commit" 2>nul || git commit -m "first commit"

echo Configurando rama y remote...
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/juanpaa777/Aplicaci-n-Web-para-cuidado-del-medio-ambiente.git

echo Subiendo a GitHub...
git push -u origin main

echo.
echo Listo: https://github.com/juanpaa777/Aplicaci-n-Web-para-cuidado-del-medio-ambiente
pause
