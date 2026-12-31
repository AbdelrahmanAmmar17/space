@echo off
cd /d "%~dp0"
where flutter >nul 2>nul || (echo Flutter was not found in PATH. & pause & exit /b 1)
if not exist android\app\src\main\AndroidManifest.xml (
  if exist android ren android android_old
  call flutter create --platforms=android --project-name space_app . || goto failed
)
if exist test\widget_test.dart del test\widget_test.dart
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0fix_manifest.ps1" || goto failed
call flutter pub get || goto failed
call flutter devices
echo.
echo Start your Android emulator now, then press any key.
pause >nul
call flutter run || goto failed
pause
exit /b 0
:failed
echo.
echo Something failed. Copy the text above and send it.
pause
exit /b 1
