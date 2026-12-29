@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo =====================================================
echo    PUBLICAR KARDEX DE DOTACION EN VERCEL
echo =====================================================
echo.
echo Si te pide iniciar sesion, elige tu cuenta Genesisvsbl.
echo Cuando pregunte:
echo   - Set up and deploy?            -^> Y (Enter)
echo   - Which scope?                  -^> Genesisvsbl
echo   - Link to existing project?     -^> N
echo   - Project name?                 -^> kardex-de-dotacion
echo   - In which directory is code?   -^> . (Enter)
echo   - Modify settings?              -^> N (Enter)
echo.
pause
call npx vercel@latest deploy --prod --yes
echo.
echo =====================================================
echo  Copia el enlace (Production) que aparece arriba.
echo =====================================================
pause
