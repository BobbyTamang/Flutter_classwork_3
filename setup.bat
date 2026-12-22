@echo off
cd /d "%~dp0"
call flutter create --project-name classswork3 .
if exist test\widget_test.dart del test\widget_test.dart
call flutter pub get
call flutter run
pause
