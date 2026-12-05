@echo off
rem Double-click this file to preview the website on this computer.
rem The first time, it installs Ruby and the website tools (about 15 minutes).
rem After that it starts in a few seconds. Keep the black window open while you work.
setlocal
cd /d "%~dp0"
title Website preview - keep this window open

if exist "C:\Ruby33-x64\bin\ruby.exe" set "PATH=C:\Ruby33-x64\bin;%PATH%"
where ruby >nul 2>nul
if not errorlevel 1 goto haveruby

echo.
echo Ruby is not on this computer yet. Installing it now.
echo This happens only once. If Windows asks for permission, choose Yes.
echo.
where winget >nul 2>nul
if errorlevel 1 goto manual
winget install --exact --id RubyInstallerTeam.RubyWithDevKit.3.3 --accept-source-agreements --accept-package-agreements
if exist "C:\Ruby33-x64\bin\ruby.exe" set "PATH=C:\Ruby33-x64\bin;%PATH%"
where ruby >nul 2>nul
if errorlevel 1 goto restart

:haveruby
where ridk >nul 2>nul
if errorlevel 1 goto tools
call ridk exec gcc --version >nul 2>nul
if not errorlevel 1 goto tools
echo.
echo Setting up the build tools Ruby needs. This happens only once.
call ridk install 3

:tools
set "BUNDLE_GEMFILE=%~dp0preview\Gemfile"
call bundle check >nul 2>nul
if not errorlevel 1 goto run
echo.
echo Downloading the website tools. This happens only once and takes a few minutes.
call bundle install
if errorlevel 1 goto failed

:run
call bundle exec ruby preview\preview.rb
pause
exit /b 0

:manual
echo Please install "Ruby+Devkit 3.3 x64" from the page that opens now.
echo Keep the ticked options. At the end, press Enter in the black window that appears.
echo Then double-click this file again.
start "" https://rubyinstaller.org/downloads/
pause
exit /b 1

:restart
echo.
echo Ruby is installed. Close this window and double-click this file again.
pause
exit /b 0

:failed
echo.
echo Something went wrong while setting up. Take a photo of this window
echo and send it to whoever helps with the website.
pause
exit /b 1
