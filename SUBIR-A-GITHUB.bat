@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Subiendo a GitHub: Genesisvsbl/Control-de-Entrega-de-EPP
echo.
git init
git add -A
git commit -m "Control de Entrega de EPP"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/Genesisvsbl/Control-de-Entrega-de-EPP.git
git push -u origin main
echo.
echo Si pide usuario/clave, inicia sesion con la cuenta de GitHub que tiene acceso al repo.
echo.
pause
