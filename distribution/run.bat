@echo off
setlocal enableextensions
cd /d "%~dp0"

where java >nul 2>&1
if errorlevel 1 (
    echo [error] Java 11 or newer was not found on PATH.
    echo         Install a JDK from https://adoptium.net/ and try again.
    exit /b 1
)

java -jar "social-media-event-organizer.jar" %*
exit /b %errorlevel%
