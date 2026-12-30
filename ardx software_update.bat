@echo off
title Software Update

echo Checking for available updates...
echo.
winget upgrade
echo.

choice /C YN /M "Do you want to install all these updates now (Y = Yes, N = No)"
if errorlevel 2 goto end
if errorlevel 1 goto update

:update
echo.
echo Installing updates (remember to close any open programs)...
winget upgrade --all --accept-source-agreements --accept-package-agreements
echo.
echo All updates are complete!
goto end

:end
echo.
pause
