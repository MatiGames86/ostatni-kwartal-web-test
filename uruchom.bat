@echo off
title Oswiecim. Miasto, ktore zyje - serwer gry
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serwer.ps1"
pause
