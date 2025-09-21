@echo off
REM Log Archive Tool for Windows
REM Description: Compresses log files from a specified directory into a tar.gz archive
REM Usage: log-archive.bat <log-directory>

setlocal enabledelayedexpansion

REM Function to display usage information
if "%~1"=="" (
    echo Usage: log-archive.bat ^<log-directory^>
    echo   ^<log-directory^>  Directory containing log files to archive
    echo.
    echo Example:
    echo   log-archive.bat C:\logs
    echo   log-archive.bat .\test_logs
    exit /b 1
)

set "LOG_DIR=%~1"

REM Check if the provided directory exists
if not exist "%LOG_DIR%" (
    echo Error: Directory '%LOG_DIR%' does not exist
    exit /b 1
)

REM Generate timestamp for archive filename
for /f "tokens=1-6 delims=/:. " %%a in ("%date% %time%") do (
    set "timestamp=%%c%%a%%b_%%d%%e%%f"
)
set "timestamp=%timestamp: =0%"
set "ARCHIVE_NAME=logs_archive_%timestamp%.tar.gz"

REM Create archives directory if it doesn't exist
set "ARCHIVE_DIR=archived_logs"
if not exist "%ARCHIVE_DIR%" mkdir "%ARCHIVE_DIR%"

REM Full path for the archive file
set "ARCHIVE_PATH=%ARCHIVE_DIR%\%ARCHIVE_NAME%"

echo Starting log archive process...
echo Source directory: %LOG_DIR%
echo Archive will be created: %ARCHIVE_PATH%

REM Create the tar.gz archive (requires tar.exe available in Windows 10+)
tar -czf "%ARCHIVE_PATH%" -C "%~dp1" "%~nx1"

if %errorlevel% equ 0 (
    echo Archive created successfully: %ARCHIVE_PATH%
    
    REM Log the operation
    for /f "tokens=1-6 delims=/:. " %%a in ("%date% %time%") do (
        set "log_timestamp=%%c-%%a-%%b %%d:%%e:%%f"
    )
    echo [!log_timestamp!] Archived '%LOG_DIR%' to '%ARCHIVE_PATH%' >> archive_operations.log
    
    REM Display archive information
    echo.
    echo Archive details:
    echo   File: %ARCHIVE_PATH%
    for %%i in ("%ARCHIVE_PATH%") do echo   Size: %%~zi bytes
    echo   Created: !log_timestamp!
) else (
    echo Error: Failed to create archive
    exit /b 1
)

endlocal