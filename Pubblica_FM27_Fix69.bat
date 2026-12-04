@echo off
setlocal DisableDelayedExpansion
cd /d "%~dp0"
set "REPO=%CD%"
set "VDF=%REPO%\Aggiorna_FM27.vdf"
set "PAYLOAD=%REPO%\Workshop"
set "STEAMCMD=%REPO%\..\STEAM CMD\steamcmd.exe"
if not exist "%STEAMCMD%" set "STEAMCMD=%REPO%\STEAM CMD\steamcmd.exe"
if not exist "%STEAMCMD%" (
 echo ERRORE: steamcmd.exe non trovato nella cartella STEAM CMD.
 pause
 exit /b 1
)
if not exist "%VDF%" (
 echo ERRORE: VDF non trovato.
 pause
 exit /b 1
)
if not exist "%PAYLOAD%\*.fmf" (
 echo ERRORE: copia il FMF definitivo nella cartella Workshop del repository.
 pause
 exit /b 1
)
set "RUNVDF=%TEMP%\FM27_workshop_%RANDOM%_%RANDOM%.vdf"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $p=$env:PAYLOAD; $items=@(Get-ChildItem -LiteralPath $p -Force); if ($items.Count -ne 1 -or $items[0].PSIsContainer -or $items[0].Extension -ne '.fmf') { throw 'Workshop deve contenere un solo FMF e nient altro.' }; $hashAlg=[System.Security.Cryptography.SHA256]::Create(); $hashStream=$null; try { $hashStream=[System.IO.File]::OpenRead($items[0].FullName); $actualHash=[System.BitConverter]::ToString($hashAlg.ComputeHash($hashStream)).Replace('-','') } finally { if ($null -ne $hashStream) { $hashStream.Dispose() }; $hashAlg.Dispose() }; if ($actualHash -ne '358F98159E80FAEF3D1871F11257382F10224996EEFDB43C17668302858B31CE') { throw 'SHA256 FMF Fix69 inatteso: pubblicazione annullata.' }; $v=[IO.File]::ReadAllText($env:VDF); $rx=[regex]'(?m)^(\s*\x22contentfolder\x22\s*\x22)[^\x22\r\n]+(\x22)'; if ($rx.Matches($v).Count -ne 1) { throw 'VDF non valido: contentfolder mancante o duplicato.' }; $v=[regex]::Replace($v,'(?m)^(\s*\x22previewfile\x22\s*\x22)[^\x22\r\n]+(\x22)',[System.Text.RegularExpressions.MatchEvaluator]{param($m) $m.Groups[1].Value+(Join-Path $env:REPO 'WorkshopMedia\Italian_Youth_Revolution_U23_U20_U18.jpg')+$m.Groups[2].Value}); $v=$rx.Replace($v, [System.Text.RegularExpressions.MatchEvaluator]{param($m) $m.Groups[1].Value+$p+$m.Groups[2].Value}); [IO.File]::WriteAllText($env:RUNVDF,$v,(New-Object System.Text.UTF8Encoding($false))); Write-Host ('File da pubblicare: '+$items[0].FullName); Write-Host $v"
if errorlevel 1 (
 if exist "%RUNVDF%" del "%RUNVDF%"
 echo ERRORE: controlla cartella Workshop e VDF.
 pause
 exit /b 1
)
:read_user
set "STEAMUSER="
set /p "STEAMUSER=Nome account Steam: "
powershell.exe -NoProfile -Command "if ($env:STEAMUSER -notmatch '^[A-Za-z0-9_]+$') { exit 1 }"
if errorlevel 1 (
 echo Scrivi il nome account Steam e premi Invio. Per annullare chiudi la finestra.
 goto read_user
)
choice.exe /C SN /N /M "Pubblicare Fix69 sull articolo Workshop 3847441908? [S/N] "
if errorlevel 3 goto choice_error
if errorlevel 2 goto cancel
if not errorlevel 1 goto choice_error
echo Inserisci password e Steam Guard quando richiesti da SteamCMD.
"%STEAMCMD%" +login "%STEAMUSER%" +workshop_build_item "%RUNVDF%" +quit
set "RC=%ERRORLEVEL%"
del "%RUNVDF%"
echo.
echo Codice uscita SteamCMD: %RC%
echo Controlla la conferma di pubblicazione di SteamCMD.
pause
exit /b %RC%
:choice_error
if exist "%RUNVDF%" del "%RUNVDF%"
echo ERRORE: il programma di conferma non ha ricevuto una risposta valida.
pause
exit /b 1
:cancel
if exist "%RUNVDF%" del "%RUNVDF%"
echo Pubblicazione annullata.
pause
exit /b 0
