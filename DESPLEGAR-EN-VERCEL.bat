@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo    Desplegando Control de Entrega de EPP
echo ============================================
echo.
call npx --yes vercel@latest deploy --prod --yes --token vcp_6uUb15iWSRShmkHsKEVgFhpcaodgHzZSodZYGEMrupit7f9tzt3Euu43
echo.
echo Si aparece arriba una URL que termina en .vercel.app, el sitio ya esta EN LINEA.
echo Copiala en tu navegador para verlo.
echo.
pause
