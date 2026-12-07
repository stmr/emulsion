
call update_files.bat
if errorlevel 1 exit /b 1
makensis /DINNER /DVERSION=0.0.0-test-build emulsion.nsi
if errorlevel 1 exit /b 1
start /wait uninstaller-writer.exe
makensis /DVERSION=0.0.0-test-build emulsion.nsi
