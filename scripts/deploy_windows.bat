@echo off
setlocal

rem Pick up environment paths when run from the project root.
if exist env.bat call env.bat

set BUILD_DIR=build\release
set DIST_DIR=dist\windows

rem Clean the distribution folder before every run: mixing old and new
rem libraries causes strange failures.
rmdir /s /q "%DIST_DIR%" 2>nul
mkdir "%DIST_DIR%"

copy /y "%BUILD_DIR%\DeployDemo.exe" "%DIST_DIR%\" >nul || goto :error

rem --release keeps the deployment mode equal to the build mode,
rem --compiler-runtime copies the compiler runtime libraries,
rem --dir sets the destination folder.
windeployqt --release --compiler-runtime --dir "%DIST_DIR%" "%DIST_DIR%\DeployDemo.exe" || goto :error

echo Distribution is ready: %DIST_DIR%
endlocal
exit /b 0

:error
echo Deployment failed
endlocal
exit /b 1
