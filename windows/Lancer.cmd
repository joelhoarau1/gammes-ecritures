@echo off
rem Ouvre l'application dans une fenetre Microsoft Edge sans barre d'adresse.
rem Si Edge est introuvable, la page s'ouvre dans le navigateur par defaut.
setlocal
set "PAGE=%~dp0index.html"
set "ADRESSE=file:///%PAGE:\=/%"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" (
  start "" "%EDGE%" --app="%ADRESSE%"
) else (
  start "" "%PAGE%"
)
