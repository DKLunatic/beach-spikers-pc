@echo off
rem Puts the bundled toolchain (cmake, ninja, clang, python) on PATH so the
rem launcher's module build can find "cmake", then starts the game launcher.
set "ROOT=%~dp0"
set "PATH=%ROOT%Toolchain\cmake\bin;%ROOT%Toolchain\bin;%ROOT%Toolchain\mingw\bin;%ROOT%Toolchain\python;%PATH%"
cd /d "%ROOT%"
start "" "%ROOT%Beach Spikers.exe" %*
