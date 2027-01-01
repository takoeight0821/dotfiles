@echo off
rem gh wrapper (cmd / PowerShell): inside takoeight0821 clones (ghq dir or the
rem monorepo repos junction), authenticate with the ghtkn device-flow token
rem (GH_TOKEN env); everywhere else call the real gh with its own keyring auth
rem untouched.
setlocal
set "GHTOKEN_HIT=%CD:\ghq\github.com\takoeight0821\=%"
set "GHTOKEN_HIT2=%CD:\projects\monorepo\repos\github.com\takoeight0821\=%"
if /i "%GHTOKEN_HIT%"=="%CD%" if /i "%GHTOKEN_HIT2%"=="%CD%" goto :real
for /f "usebackq delims=" %%T in (`ghtkn get takoeight0821/ghtkn 2^>nul`) do set "GH_TOKEN=%%T"
:real
"%ProgramFiles%\GitHub CLI\gh.exe" %*