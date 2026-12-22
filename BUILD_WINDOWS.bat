@echo off
setlocal
where cmake >nul 2>nul || (echo Install CMake 3.22+ first.& pause& exit /b 1)
where git >nul 2>nul || (echo Install Git first.& pause& exit /b 1)
cmake -S . -B build -A x64
if errorlevel 1 goto fail
cmake --build build --config Release --target DeliriumTVocals_VST3
if errorlevel 1 goto fail
echo.
echo VST3 output:
echo build\DeliriumTVocals_artefacts\Release\VST3\DeliriumT Vocals.vst3
echo.
echo To make the installer, install Inno Setup 6 and compile:
echo Installer\DeliriumT_Vocals.iss
pause
exit /b 0
:fail
echo Build failed. Check the error output above.
pause
exit /b 1
