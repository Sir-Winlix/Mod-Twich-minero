@echo off
set "dirpath=%~dp0"
pushd "%dirpath%"
IF NOT EXIST "dist\*.exe" GOTO NOEXE
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $exeFiles = @(Get-ChildItem -Path '.\dist' -Filter '*.exe' -File | ForEach-Object { $_.FullName }); if ($exeFiles.Count -eq 0) { throw 'No built executable found in dist.' }; $archiveFiles = $exeFiles + @((Resolve-Path '.\manual.txt').Path); Compress-Archive -Path $archiveFiles -DestinationPath '.\dist\ModT.wich.minero.Windows.zip' -CompressionLevel Optimal -Force"
IF ERRORLEVEL 1 GOTO ERROR
popd
exit /b 0
:NOEXE
echo No built executable found in dist.
popd
exit /b 1
:ERROR
popd
exit /b 1
