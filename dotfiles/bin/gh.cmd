@echo off
rem gh wrapper (cmd / PowerShell): inside takoeight0821 ghq clones, authenticate
rem with the ghtkn device-flow token (GH_TOKEN env); everywhere else call the
rem real gh with its own keyring auth untouched.
setlocal
set "GHTOKEN_HIT=%CD:\ghq\github.com\takoeight0821\=%"
if /i "%GHTOKEN_HIT%"=="%CD%" goto :real
for /f "usebackq delims=" %%T in (`ghtkn get takoeight0821/ghtkn 2^>nul`) do set "GH_TOKEN=%%T"
:real
"%ProgramFiles%\GitHub CLI\gh.exe" %*