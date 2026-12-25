@echo off
setlocal DisableDelayedExpansion
pwsh.exe -NoLogo -NoProfile -NonInteractive -File "%~dp0clipboard.ps1" write %*
