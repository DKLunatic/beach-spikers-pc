@echo off
setlocal
rem Beach Spikers launcher wrapper.
rem  1. The module build creates paths longer than 260 characters, so Windows
rem     long path support must be on (it is off by default on Windows).
rem  2. Clears half-finished builds left behind by an earlier failed build.
rem  3. Puts the bundled toolchain (cmake, ninja, clang, python) on PATH so the
rem     launcher's module build can find "cmake", then starts the launcher.
set "ROOT=%~dp0"
set "FSKEY=HKLM\SYSTEM\CurrentControlSet\Control\FileSystem"

reg query "%FSKEY%" /v LongPathsEnabled 2>nul | find "0x1" >nul
if errorlevel 1 (
  echo.
  echo  Beach Spikers needs Windows "long path" support to build the game.
  echo  A Windows permission prompt will appear - please click YES.
  echo  ^(This is only needed once.^)
  echo.
  powershell -NoProfile -Command "Start-Process reg -Verb RunAs -Wait -WindowStyle Hidden -ArgumentList 'add','%FSKEY%','/v','LongPathsEnabled','/t','REG_DWORD','/d','1','/f'"
  reg query "%FSKEY%" /v LongPathsEnabled 2>nul | find "0x1" >nul
  if errorlevel 1 (
    echo  Long path support is still OFF, so the game build would fail.
    echo  Run "Play Beach Spikers.bat" again and click YES on the prompt.
    echo.
    pause
    exit /b 1
  )
  echo  Long path support is now ON.
)

rem Remove failed/incomplete builds (a build folder with no finished module).
set "MODS=%LOCALAPPDATA%\moderngekko\StaticRecompModules"
if exist "%MODS%\build" for /d %%G in ("%MODS%\build\*") do (
  if not exist "%MODS%\g%%~nxG_recomp.dll" rd /s /q "%%G"
)

set "PATH=%ROOT%Toolchain\cmake\bin;%ROOT%Toolchain\bin;%ROOT%Toolchain\mingw\bin;%ROOT%Toolchain\python;%PATH%"
cd /d "%ROOT%"
start "" "%ROOT%Beach Spikers.exe" %*
