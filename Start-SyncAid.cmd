@echo off
setlocal
cd /d "%~dp0"
call flutter --version || exit /b 1
call serverpod --no-analytics version || exit /b 1
call flutter pub get || exit /b 1
call dart tool\local_config.dart || exit /b 1
cd syncaid_server
call serverpod --no-analytics generate || exit /b 1
cd ..
call serverpod --no-analytics start
