@echo off
rem Install Hub runs this in the source folder of a new release: it builds the app and its installer on this PC
rem (build.ps1, the .NET Framework compiler that comes with Windows), then installs it with no window.
rem It never pauses. Exit code 0 when the app is installed.
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1"
if errorlevel 1 (echo Build failed. & exit /b 1)
"%~dp0dist\YouTube-CarPlay-Sync-Setup.exe" --quiet
if errorlevel 1 (echo Setup failed. & exit /b 1)
echo Installed.
exit /b 0
