@echo off
rem Builds NamedShortcut.exe from this source and puts it in the folder above.
cd /d "%~dp0"

set SDKS=
for /f "delims=" %%s in ('dotnet --list-sdks 2^>nul') do set SDKS=1
if not defined SDKS (
  echo The .NET SDK isn't installed - only the runtime is, which can't build programs.
  echo.
  echo Install it with this command, then run build.bat again:
  echo     winget install Microsoft.DotNet.SDK.8
  echo.
  echo Or download it from https://dotnet.microsoft.com/download
  pause
  exit /b 1
)

if exist "bin\Release\net48\NamedShortcut.exe" del "bin\Release\net48\NamedShortcut.exe"
dotnet build NamedShortcut.csproj -c Release -nologo
if not exist "bin\Release\net48\NamedShortcut.exe" (
  echo.
  echo Build failed - see the errors above.
  pause
  exit /b 1
)
copy /y "bin\Release\net48\NamedShortcut.exe" "..\NamedShortcut.exe" >nul
echo.
echo Built: %~dp0..\NamedShortcut.exe
pause
