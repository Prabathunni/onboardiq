@echo off
setlocal EnableDelayedExpansion

rem Create a new Markdown document from a template.
rem Usage: make-document.cmd "Document Title" [output-folder]
rem Example: make-document.cmd "Backend Setup Guide" docs

if "%~1"=="" (
    echo Usage: %~nx0 "Document Title" [output-folder]
    exit /b 1
)

set "TITLE=%~1"
set "OUTDIR=%~2"
if "%OUTDIR%"=="" set "OUTDIR=docs"

rem File name: spaces become hyphens
set "FILENAME=%TITLE: =-%"

if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set "OUTFILE=%OUTDIR%\%FILENAME%.md"

if exist "%OUTFILE%" (
    echo Refusing to overwrite existing file: %OUTFILE%
    exit /b 1
)

> "%OUTFILE%" (
    echo # %TITLE%
    echo.
    echo ## Summary
    echo.
    echo TODO: One or two sentences describing what this document covers.
    echo.
    echo ## Background
    echo.
    echo TODO
    echo.
    echo ## Details
    echo.
    echo TODO
    echo.
    echo ## Next Steps
    echo.
    echo - TODO
)

echo Created %OUTFILE%
endlocal
exit /b 0
