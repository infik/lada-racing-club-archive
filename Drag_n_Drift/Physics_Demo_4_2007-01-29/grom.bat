@echo off
setlocal
pushd "%~dp0Solution\Bin" || exit /b 1
".\Engine.exe" grom.map GamePDD.dll
set "demo4_result=%errorlevel%"
popd
exit /b %demo4_result%
