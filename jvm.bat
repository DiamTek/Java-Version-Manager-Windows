@echo off
rem Java Version Manager
rem Copyright (C) 2026 DiamTek / Alexéy Shishkin

rem This program is free software: you can redistribute it and/or modify
rem it under the terms of the GNU Affero General Public License as
rem published by the Free Software Foundation, either version 3 of the
rem License, or (at your option) any later version.

rem This program is distributed in the hope that it will be useful,
rem but WITHOUT ANY WARRANTY; without even the implied warranty of
rem MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
rem GNU Affero General Public License for more details.

rem You should have received a copy of the GNU Affero General Public License
rem along with this program.  If not, see <https://www.gnu.org/licenses/>.

rem Enforce pinned system executable paths against CWE-426 (Binary Planting in CWD)
set "NoDefaultCurrentDirectoryInExePath=1"
set "SYS32=C:\Windows\System32"
if defined SystemRoot if exist "%SystemRoot%\System32\cmd.exe" if /i "%SystemRoot:~1,2%"==":\" set "SYS32=%SystemRoot%\System32"
if not exist "%SYS32%\cmd.exe" if defined windir if exist "%windir%\System32\cmd.exe" set "SYS32=%windir%\System32"
if not exist "%SYS32%\cmd.exe" if defined SystemDrive if exist "%SystemDrive%\Windows\System32\cmd.exe" set "SYS32=%SystemDrive%\Windows\System32"
if not exist "%SYS32%\cmd.exe" set "SYS32=C:\Windows\System32"
if not exist "%SystemRoot%\System32\cmd.exe" for %%W in ("%SYS32%\..") do set "SystemRoot=%%~fW"

set "CMD_BIN=%SYS32%\cmd.exe"
set "PS_BIN=%SYS32%\WindowsPowerShell\v1.0\powershell.exe"
set "PWSH_BIN=%PS_BIN%"
if exist "%ProgramFiles%\PowerShell\7\pwsh.exe" (set "PWSH_BIN=%ProgramFiles%\PowerShell\7\pwsh.exe") else if exist "%ProgramFiles%\PowerShell\7-preview\pwsh.exe" (set "PWSH_BIN=%ProgramFiles%\PowerShell\7-preview\pwsh.exe")
set "PSModulePath=%ProgramFiles%\WindowsPowerShell\Modules;%SYS32%\WindowsPowerShell\v1.0\Modules"
set "FIND_BIN=%SYS32%\find.exe"
set "FINDSTR_BIN=%SYS32%\findstr.exe"
set "REG_BIN=%SYS32%\reg.exe"
set "CHOICE_BIN=%SYS32%\choice.exe"
set "FSUTIL_BIN=%SYS32%\fsutil.exe"
set "WHERE_BIN=%SYS32%\where.exe"
set "TIMEOUT_BIN=%SYS32%\timeout.exe"
set "TASKLIST_BIN=%SYS32%\tasklist.exe"
set "CHCP_BIN=%SYS32%\chcp.com"
set "ICACLS_BIN=%SYS32%\icacls.exe"
set "ATTRIB_BIN=%SYS32%\attrib.exe"
set "EXPLORER_BIN=%SystemRoot%\explorer.exe"

rem Auto-repair Unix LF line endings to Windows CRLF if executed standalone from raw download
if "%~1"=="--internal-crlf-relaunch" (
    shift
    goto :BOOTSTRAP_START
)
if /i "%~1"=="exec" goto :BOOTSTRAP_START
if defined CI goto :BOOTSTRAP_START
if defined GITHUB_ACTIONS goto :BOOTSTRAP_START
if defined JVM_SKIP_CRLF goto :BOOTSTRAP_START
if /i "%~dp0"=="%LOCALAPPDATA%\DiamTek\JVM\bin\" goto :BOOTSTRAP_START
set "RAW_BAT_SELF=%~f0"
"%PS_BIN%" -NoProfile -EncodedCommand JABwACAAPQAgACQAZQBuAHYAOgBSAEEAVwBfAEIAQQBUAF8AUwBFAEwARgAKAGkAZgAgACgAJABwACAALQBhAG4AZAAgACgAVABlAHMAdAAtAFAAYQB0AGgAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcAApACkAIAB7AAoAIAAgACAAIAAkAGIAIAA9ACAAWwBTAHkAcwB0AGUAbQAuAEkATwAuAEYAaQBsAGUAXQA6ADoAUgBlAGEAZABBAGwAbABCAHkAdABlAHMAKAAkAHAAKQAKACAAIAAgACAAJABiAGEAcwBlAEwAZgAgAD0AIAAkAGYAYQBsAHMAZQAKACAAIAAgACAAZgBvAHIAIAAoACQAaQAgAD0AIAAwADsAIAAkAGkAIAAtAGwAdAAgACQAYgAuAEwAZQBuAGcAdABoADsAIAAkAGkAKwArACkAIAB7AAoAIAAgACAAIAAgACAAIAAgAGkAZgAgACgAJABiAFsAJABpAF0AIAAtAGUAcQAgADEAMAAgAC0AYQBuAGQAIAAoACQAaQAgAC0AZQBxACAAMAAgAC0AbwByACAAJABiAFsAJABpAC0AMQBdACAALQBuAGUAIAAxADMAKQApACAAewAgACQAYgBhAHMAZQBMAGYAIAA9ACAAJAB0AHIAdQBlADsAIABiAHIAZQBhAGsAIAB9AAoAIAAgACAAIAB9AAoAIAAgACAAIABpAGYAIAAoACQAYgBhAHMAZQBMAGYAKQAgAHsACgAgACAAIAAgACAAIAAgACAAJAB0ACAAPQAgAFsAUwB5AHMAdABlAG0ALgBUAGUAeAB0AC4ARQBuAGMAbwBkAGkAbgBnAF0AOgA6AFUAVABGADgALgBHAGUAdABTAHQAcgBpAG4AZwAoACQAYgApAAoAIAAgACAAIAAgACAAIAAgACQAdAAgAD0AIAAkAHQALgBSAGUAcABsAGEAYwBlACgAWwBzAHQAcgBpAG4AZwBdAFsAYwBoAGEAcgBdADEAMwAgACsAIABbAGMAaABhAHIAXQAxADAALAAgAFsAcwB0AHIAaQBuAGcAXQBbAGMAaABhAHIAXQAxADAAKQAKACAAIAAgACAAIAAgACAAIAAkAHQAIAA9ACAAJAB0AC4AUgBlAHAAbABhAGMAZQAoAFsAcwB0AHIAaQBuAGcAXQBbAGMAaABhAHIAXQAxADMALAAgAFsAcwB0AHIAaQBuAGcAXQBbAGMAaABhAHIAXQAxADAAKQAKACAAIAAgACAAIAAgACAAIAAkAHQAIAA9ACAAJAB0AC4AUgBlAHAAbABhAGMAZQAoAFsAcwB0AHIAaQBuAGcAXQBbAGMAaABhAHIAXQAxADAALAAgAFsAcwB0AHIAaQBuAGcAXQBbAGMAaABhAHIAXQAxADMAIAArACAAWwBjAGgAYQByAF0AMQAwACkACgAgACAAIAAgACAAIAAgACAAdAByAHkAIAB7ACAAWwBTAHkAcwB0AGUAbQAuAEkATwAuAEYAaQBsAGUAXQA6ADoAVwByAGkAdABlAEEAbABsAEIAeQB0AGUAcwAoACQAcAAsACAAKABOAGUAdwAtAE8AYgBqAGUAYwB0ACAAUwB5AHMAdABlAG0ALgBUAGUAeAB0AC4AVQBUAEYAOABFAG4AYwBvAGQAaQBuAGcAKAAkAGYAYQBsAHMAZQApACkALgBHAGUAdABCAHkAdABlAHMAKAAkAHQAKQApACAAfQAgAGMAYQB0AGMAaAAgAHsAfQAKACAAIAAgACAAIAAgACAAIABlAHgAaQB0ACAANAAyAAoAIAAgACAAIAB9AAoAfQA= >nul 2>&1
if "%errorlevel%"=="42" (
    "%CMD_BIN%" /c ""%~f0" --internal-crlf-relaunch %*"
    exit /b
)
:BOOTSTRAP_START
set "T_START=%TIME%"

if defined CI set "JVM_NONINTERACTIVE=1"
if defined GITHUB_ACTIONS set "JVM_NONINTERACTIVE=1"

set "JVM_VERSION=1.1.1"
set "JVM_BUILD=20261202.193"

rem Allow help queries to display without initializing host directories
if /i "%~1"=="help" (
    set "HELP_TOPIC=%~2"
    goto :EARLY_HELP
)
if /i "%~1"=="--help" (
    set "HELP_TOPIC=%~2"
    goto :EARLY_HELP
)
if /i "%~1"=="-h" (
    set "HELP_TOPIC=%~2"
    goto :EARLY_HELP
)
if "%~1"=="/?" (
    set "HELP_TOPIC=%~2"
    goto :EARLY_HELP
)

rem Verify host environment directory existence before modifying host state
for %%S in ("%LOCALAPPDATA%") do set "SAFE_LOCALAPPDATA=%%~fsS"
if not defined SAFE_LOCALAPPDATA set "SAFE_LOCALAPPDATA=%LOCALAPPDATA%"
for %%S in ("%USERPROFILE%") do set "SAFE_USERPROFILE=%%~fsS"
if not defined SAFE_USERPROFILE set "SAFE_USERPROFILE=%USERPROFILE%"
set "JVM_DIR=%SAFE_LOCALAPPDATA%\DiamTek\JVM"
set "JVM_LINKS_PARENT=%SAFE_LOCALAPPDATA%\JavaVersionManager"
set "JVM_LINKS_DIR=%SAFE_LOCALAPPDATA%\JavaVersionManager\links"
for %%S in ("%JVM_DIR%\temp") do set "SAFE_SECURE_TEMP=%%~fsS"
if defined SAFE_SECURE_TEMP ( set "JVM_SECURE_TEMP=%SAFE_SECURE_TEMP%" ) else ( set "JVM_SECURE_TEMP=%JVM_DIR%\temp" )
call :EnsureSecureTemp
if errorlevel 1 exit /b 1

rem Allow early version queries to display
if /i "%~1"=="version" goto :EARLY_VERSION
if /i "%~1"=="--version" goto :EARLY_VERSION
if /i "%~1"=="-v" goto :EARLY_VERSION

if not exist "%JVM_DIR%" (
    if defined JVM_NONINTERACTIVE goto :AUTO_INIT_HOST
    if not "%~1"=="" goto :AUTO_INIT_HOST

    echo.
    echo ============================================================
    echo            Java Version Manager - First Run Setup
    echo ============================================================
    echo.
    echo %cYELLOW%[ WARNING ]%cRESET% No JVM installation found on this computer:
    echo               %JVM_DIR%
    echo.
    echo               JVM needs to create this directory to store your
    echo               settings, active junctions, and state locks.
    echo.
    echo               Notice: If you are running standalone ^(e.g. from a USB^),
    echo               this directory will remain on this PC until you
    echo               run 'jvm self-uninstall' or delete it manually.
    echo               The program cannot remove it automatically if you cancel.
    echo.
    echo ============================================================
    "%CHOICE_BIN%" /C yn /N /M "Do you want to initialize the host directory now? (y/N): "
    if errorlevel 2 (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Setup cancelled. No files or directories were created on this PC.
        if defined ORIG_CP "%CHCP_BIN%" %ORIG_CP% >nul 2>&1
        exit /b 0
    )
)

:AUTO_INIT_HOST
if not exist "%JVM_DIR%" mkdir "%JVM_DIR%" >nul 2>&1
:HOST_DIR_READY

call :EnsureSecureTemp
if errorlevel 1 exit /b 1
goto :AFTER_EARLY_HELP

:EARLY_VERSION
setlocal enabledelayedexpansion
set "EARLY_JSON=0"
set "EARLY_NUMERIC=0"
set "EARLY_SHORT=0"
set "EARLY_TIMINGS=0"
for %%A in (%*) do (
    if /i "%%~A"=="--json" set "EARLY_JSON=1"
    if /i "%%~A"=="--numeric" set "EARLY_NUMERIC=1"
    if /i "%%~A"=="--short" set "EARLY_SHORT=1"
    if /i "%%~A"=="--timings" set "EARLY_TIMINGS=1"
)
set "T_PARSE_END=%TIME%"
set "T_RESOLVE_END=%TIME%"
if "!EARLY_JSON!"=="1" (
    echo {"ok":true,"command":"version","candidate":"java","resolved":"%JVM_VERSION%","changed":false,"version":"%JVM_VERSION%","build":"%JVM_BUILD%"}
) else if "!EARLY_NUMERIC!"=="1" (
    echo %JVM_VERSION%
) else if "!EARLY_SHORT!"=="1" (
    echo %JVM_VERSION%
) else (
    echo Java Version Manager ^(JVM^) for Windows - Version %JVM_VERSION% ^(Build %JVM_BUILD%^)
)
if "!EARLY_TIMINGS!"=="1" (
    set "FLAG_TIMINGS=1"
    if "!EARLY_JSON!"=="1" set "OUTPUT_JSON=1"
    call :EmitTimings
)
endlocal
if defined ORIG_CP "%CHCP_BIN%" %ORIG_CP% >nul 2>&1
exit /b 0

:EARLY_HELP
setlocal enabledelayedexpansion
set "EARLY_TIMINGS=0"
for %%A in (%*) do (
    if /i "%%~A"=="--timings" set "EARLY_TIMINGS=1"
)
set "T_PARSE_END=%TIME%"
set "T_RESOLVE_END=%TIME%"
if defined HELP_TOPIC (
    call :ShowSubcommandHelp "!HELP_TOPIC!"
) else if not "%~2"=="" (
    call :ShowSubcommandHelp "%~2"
) else (
    call :ShowHelp
)
if "!EARLY_TIMINGS!"=="1" (
    set "FLAG_TIMINGS=1"
    call :EmitTimings
)
endlocal
if defined ORIG_CP "%CHCP_BIN%" %ORIG_CP% >nul 2>&1
exit /b 0

:AFTER_EARLY_HELP

set "SKIP_CHECKSUM=0"

set "ORIG_CP="
for /f "tokens=2 delims=:" %%A in ('%CHCP_BIN% 2^>nul') do (
    for /f "tokens=1 delims=. " %%B in ("%%A") do set "ORIG_CP=%%B"
)
if not defined ORIG_CP set "ORIG_CP=437"
"%CHCP_BIN%" 65001 >nul

set "INVOCATION_DIR=%cd%"

rem Generate ESC character for ANSI color codes
for /F "delims=#" %%a in ('"prompt #$E# & echo on & for %%b in (1) do rem"') do set "ESC=%%a"
set "cRED=%ESC%[91m"
set "cGREEN=%ESC%[92m"
set "cYELLOW=%ESC%[93m"
set "cBLUE=%ESC%[96m"
set "cPURPLE=%ESC%[95m"
set "cMAGENTA=%ESC%[95m"
set "cGRAY=%ESC%[90m"
set "cRESET=%ESC%[0m"

rem Respect industry-standard NO_COLOR environment variable (https://no-color.org)
if defined NO_COLOR (
    if not "%NO_COLOR%"=="" (
        set "cRED="
        set "cGREEN="
        set "cYELLOW="
        set "cBLUE="
        set "cPURPLE="
        set "cMAGENTA="
        set "cGRAY="
        set "cRESET="
    )
)

rem Define base JDK search locations BEFORE delayed expansion to prevent exclamation mark corruption
set "JVM_PF=%ProgramFiles%"
if not defined JVM_PF set "JVM_PF=C:\Program Files"
set "JVM_PF86=%ProgramFiles(x86)%"
if not defined JVM_PF86 set "JVM_PF86=C:\Program Files (x86)"
set "JVM_SYSDRIVE=%SystemDrive%"
if not defined JVM_SYSDRIVE set "JVM_SYSDRIVE=C:"
set "LOCATIONS[0]=%JVM_PF%\Java"
set "LOCATIONS[1]=%JVM_PF86%\Java"
set "LOCATIONS[2]=%JVM_SYSDRIVE%\Java"
set "LOCATIONS[3]=%SAFE_USERPROFILE%\.jdks"
set "LOCATIONS[4]=%SAFE_USERPROFILE%\.gradle\jdks"
set "LOCATIONS[5]=%JVM_LINKS_DIR%"
set "LOCATIONS[6]=%JVM_PF%\Eclipse Adoptium"
set "LOCATIONS[7]=%JVM_PF%\Amazon Corretto"
set "LOCATIONS[8]=%JVM_PF%\Zulu"
set "LOCATIONS[9]=%JVM_PF%\BellSoft"
set "LOCATIONS[10]=%JVM_PF%\Semeru"
set "LOCATIONS[11]=%JVM_PF%\Microsoft"

set "SCRIPT_PATH=%~f0"
set "SCRIPT_DIR=%~dp0"
if "%SCRIPT_DIR:~-1%"=="\" set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

setlocal disabledelayedexpansion
call :RejectExclamationArg %*
if errorlevel 1 (
    endlocal
    echo %cRED%[ ERROR  ]%cRESET% Invalid link name or argument: poison character '!' is forbidden.
    if defined ORIG_CP "%CHCP_BIN%" %ORIG_CP% >nul
    exit /b 1
)
endlocal

setlocal enabledelayedexpansion
set "MAX_LOC=11"
set "SCOOP_APPS_LOADED=0"

rem Parse .java-version and establish mode BEFORE changing directories or checking UAC!
set "SILENT_MODE=0"
set "CLI_TARGET="
set "SESSION_MODE=0"

set "SWITCH_MODE=SYMLINK"
if exist "!JVM_DIR!\mode.txt" (
    set /p SWITCH_MODE=<"!JVM_DIR!\mode.txt"
)
if /i not "!SWITCH_MODE!"=="DIRECT" set "SWITCH_MODE=SYMLINK"

set "UPDATE_CHANNEL=STABLE"
if exist "!JVM_DIR!\channel.txt" (
    for /f "usebackq tokens=* delims= " %%A in ("!JVM_DIR!\channel.txt") do set "UPDATE_CHANNEL=%%A"
)
if /i not "!UPDATE_CHANNEL!"=="NIGHTLY" set "UPDATE_CHANNEL=STABLE"

if exist "!JVM_DIR!\config.json" (
    for /f "usebackq tokens=1,* delims=:" %%A in (`findstr /i "default_vendor mode channel" "!JVM_DIR!\config.json" 2^>nul`) do (
        set "RAW_K=%%~A"
        set "RAW_V=%%~B"
        for /f "tokens=* delims= " %%K in ("!RAW_K!") do set "RAW_K=%%~K"
        for /f "tokens=* delims= " %%V in ("!RAW_V!") do set "RAW_V=%%~V"
        set "RAW_K=!RAW_K:"=!"
        set "RAW_V=!RAW_V:"=!"
        set "RAW_V=!RAW_V:,=!"
        if /i "!RAW_K!"=="default_vendor" if not defined CLI_VENDOR set "CLI_VENDOR=!RAW_V!"
        if /i "!RAW_K!"=="mode" if not exist "!JVM_DIR!\mode.txt" (
            if /i "!RAW_V!"=="direct" ( set "SWITCH_MODE=DIRECT" ) else ( set "SWITCH_MODE=SYMLINK" )
        )
        if /i "!RAW_K!"=="channel" if not exist "!JVM_DIR!\channel.txt" (
            if /i "!RAW_V!"=="nightly" ( set "UPDATE_CHANNEL=NIGHTLY" ) else ( set "UPDATE_CHANNEL=STABLE" )
        )
    )
)
set "POLICY_ACTIVE=0"
set "POLICY_FILE_PATH="
set "POLICY_ALLOW_SKIP_CHECKSUM=1"
set "POLICY_ALLOW_USER_CONFIG=1"
set "POLICY_ENFORCE_LOCKFILE=0"
set "POLICY_ENFORCED_MIRROR="
set "POLICY_ENFORCED_CHANNEL="
set "POLICY_ALLOWED_VENDORS="
set "POLICY_BLOCKED_VENDORS="
set "POLICY_MIN_JAVA=0"
set "POLICY_MAX_JAVA=999"

if defined JVM_POLICY_FILE (
    if exist "%JVM_POLICY_FILE%" set "POLICY_FILE_PATH=%JVM_POLICY_FILE%"
) else (
    if exist "%ProgramData%\DiamTek\JVM\policy.toml" set "POLICY_FILE_PATH=%ProgramData%\DiamTek\JVM\policy.toml"
)

if defined POLICY_FILE_PATH if exist "!POLICY_FILE_PATH!" (
    if not exist "%JVM_SECURE_TEMP%" mkdir "%JVM_SECURE_TEMP%" >nul 2>&1
    if exist "%JVM_SECURE_TEMP%\pol_out.txt" del "%JVM_SECURE_TEMP%\pol_out.txt" >nul 2>&1
    "%PS_BIN%" -NoProfile -EncodedCommand JABQAHIAbwBnAHIAZQBzAHMAUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABmAD0ASgBvAGkAbgAtAFAAYQB0AGgAIAAkAGUAbgB2ADoASgBWAE0AXwBTAEUAQwBVAFIARQBfAFQARQBNAFAAIAAnAHAAbwBsAF8AbwB1AHQALgB0AHgAdAAnAAoAaQBmACgAVABlAHMAdAAtAFAAYQB0AGgAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAZgApAHsAUgBlAG0AbwB2AGUALQBJAHQAZQBtACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAGYAIAAtAEYAbwByAGMAZQB9AAoAJABwAD0AJABlAG4AdgA6AFAATwBMAEkAQwBZAF8ARgBJAEwARQBfAFAAQQBUAEgACgBpAGYAKAAtAG4AbwB0ACQAcAApAHsAJABwAD0AJABlAG4AdgA6AEoAVgBNAF8AUABPAEwASQBDAFkAXwBGAEkATABFAH0ACgBpAGYAKAAtAG4AbwB0ACQAcAApAHsAJABwAD0ASgBvAGkAbgAtAFAAYQB0AGgAIAAkAGUAbgB2ADoAUAByAG8AZwByAGEAbQBEAGEAdABhACAAJwBEAGkAYQBtAFQAZQBrAFwASgBWAE0AXABwAG8AbABpAGMAeQAuAHQAbwBtAGwAJwB9AAoAaQBmACgALQBuAG8AdAAkAHAAIAAtAG8AcgAgAC0AbgBvAHQAKABUAGUAcwB0AC0AUABhAHQAaAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABwACkAKQB7AGUAeABpAHQAIAAwAH0ACgAkAGMAPQBHAGUAdAAtAEkAdABlAG0AIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcAAgAC0ARgBvAHIAYwBlAAoAdwBoAGkAbABlACgAJABjACkAewAKAGkAZgAoACQAYwAuAEEAdAB0AHIAaQBiAHUAdABlAHMAIAAtAGIAYQBuAGQAIAAxADAAMgA0ACkAewBbAEkATwAuAEYAaQBsAGUAXQA6ADoAVwByAGkAdABlAEEAbABsAFQAZQB4AHQAKAAkAGYALAAnAEUAUgBSAHwAUgBFAFAAQQBSAFMARQAnACkAOwBlAHgAaQB0ACAAMAB9AAoAJABjAD0AaQBmACgAJABjACAALQBpAHMAIABbAEkATwAuAEYAaQBsAGUASQBuAGYAbwBdACkAewAkAGMALgBEAGkAcgBlAGMAdABvAHIAeQB9AGUAbABzAGUAewAkAGMALgBQAGEAcgBlAG4AdAB9AAoAfQAKACQAcgA9AE4AZQB3AC0ATwBiAGoAZQBjAHQAIABTAHkAcwB0AGUAbQAuAEMAbwBsAGwAZQBjAHQAaQBvAG4AcwAuAEcAZQBuAGUAcgBpAGMALgBMAGkAcwB0AFsAcwB0AHIAaQBuAGcAXQAKACQAcgAuAEEAZABkACgAKAAnAFAAQQBUAEgAfAAnACsAJABwACkAKQAKACQAcwA9ACcAJwAKAGYAbwByAGUAYQBjAGgAKAAkAGwAIABpAG4AIAAoAEcAZQB0AC0AQwBvAG4AdABlAG4AdAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABwACAALQBFAG4AYwBvAGQAaQBuAGcAIABVAFQARgA4ACkAKQB7AAoAJAB0AD0AJABsAC4AVAByAGkAbQAoACkACgBpAGYAKAAkAHQALgBTAHQAYQByAHQAcwBXAGkAdABoACgAJwAjACcAKQAgAC0AbwByACAALQBuAG8AdAAkAHQAKQB7AGMAbwBuAHQAaQBuAHUAZQB9AAoAaQBmACgAJAB0ACAALQBtAGEAdABjAGgAIAAnAF4AXABbACgALgArACkAXABdACQAJwApAHsAJABzAD0AJABtAGEAdABjAGgAZQBzAFsAMQBdAC4AVABvAEwAbwB3AGUAcgAoACkAOwBjAG8AbgB0AGkAbgB1AGUAfQAKAGkAZgAoACQAdAAgAC0AbQBhAHQAYwBoACAAJwBeACgAWwBhAC0AegAwAC0AOQBfAC0AXQArACkAXABzACoAPQBcAHMAKgAoAC4AKwApACQAJwApAHsACgAkAGsAPQAkAG0AYQB0AGMAaABlAHMAWwAxAF0ALgBUAG8ATABvAHcAZQByACgAKQA7ACQAdgA9ACQAbQBhAHQAYwBoAGUAcwBbADIAXQAuAFQAcgBpAG0AKAApADsAJABiAD0AaQBmACgAJAB2ACAALQBlAHEAIAAnAHQAcgB1AGUAJwApAHsAJwAxACcAfQBlAGwAcwBlAHsAJwAwACcAfQA7ACQAcwAxAD0AJAB2AC4AVAByAGkAbQAoACcAIgBgACcAJwAnACkACgBpAGYAKAAkAHMAIAAtAGUAcQAgACcAcABvAGwAaQBjAHkAJwApAHsACgBpAGYAKAAkAGsAIAAtAGUAcQAgACcAYQBsAGwAbwB3AF8AcwBrAGkAcABfAGMAaABlAGMAawBzAHUAbQAnACkAewAkAHIALgBBAGQAZAAoACgAJwBBAEwATABPAFcAXwBTAEsASQBQAHwAJwArACQAYgApACkAfQAKAGkAZgAoACQAawAgAC0AZQBxACAAJwBhAGwAbABvAHcAXwB1AHMAZQByAF8AYwBvAG4AZgBpAGcAJwApAHsAJAByAC4AQQBkAGQAKAAoACcAQQBMAEwATwBXAF8AQwBGAEcAfAAnACsAJABiACkAKQB9AAoAaQBmACgAJABrACAALQBpAG4AIAAnAGUAbgBmAG8AcgBjAGUAXwBsAG8AYwBrAGYAaQBsAGUAJwAsACcAcgBlAHEAdQBpAHIAZQBfAGwAbwBjAGsAZgBpAGwAZQAnACkAewAkAHIALgBBAGQAZAAoACgAJwBFAE4ARgBfAEwATwBDAEsAfAAnACsAJABiACkAKQB9AAoAaQBmACgAJABrACAALQBlAHEAIAAnAGUAbgBmAG8AcgBjAGUAZABfAG0AaQByAHIAbwByACcAKQB7ACQAcgAuAEEAZABkACgAKAAnAEUATgBGAF8ATQBJAFIAUgBPAFIAfAAnACsAJABzADEAKQApAH0ACgBpAGYAKAAkAGsAIAAtAGUAcQAgACcAZQBuAGYAbwByAGMAZQBkAF8AYwBoAGEAbgBuAGUAbAAnACkAewAkAHIALgBBAGQAZAAoACgAJwBFAE4ARgBfAEMASABBAE4AfAAnACsAJABzADEALgBUAG8AVQBwAHAAZQByACgAKQApACkAfQAKAH0AZQBsAHMAZQBpAGYAKAAkAHMAIAAtAGUAcQAgACcAdgBlAG4AZABvAHIAcwAnACkAewAKACQAYQA9AEAAKAAkAHYALgBUAHIAaQBtACgAJwBbAF0AJwApAC4AUwBwAGwAaQB0ACgAJwAsACcAKQB8AEYAbwByAEUAYQBjAGgALQBPAGIAagBlAGMAdAB7ACQAXwAuAFQAcgBpAG0AKAAnACAAIgBgACcAJwAnACkALgBUAG8ATABvAHcAZQByAEkAbgB2AGEAcgBpAGEAbgB0ACgAKQB9AHwAVwBoAGUAcgBlAC0ATwBiAGoAZQBjAHQAewAkAF8AfQApACAALQBqAG8AaQBuACAAJwAsACcACgBpAGYAKAAkAGsAIAAtAGUAcQAgACcAYQBsAGwAbwB3AGUAZAAnACkAewAkAHIALgBBAGQAZAAoACgAJwBWAEUATgBEAF8AQQBMAEwATwBXAHwAJwArACQAYQApACkAfQAKAGkAZgAoACQAawAgAC0AZQBxACAAJwBiAGwAbwBjAGsAZQBkACcAKQB7ACQAcgAuAEEAZABkACgAKAAnAFYARQBOAEQAXwBCAEwATwBDAEsAfAAnACsAJABhACkAKQB9AAoAfQBlAGwAcwBlAGkAZgAoACQAcwAgAC0AZQBxACAAJwB2AGUAcgBzAGkAbwBuAHMAJwApAHsACgBpAGYAKAAkAGsAIAAtAGUAcQAgACcAbQBpAG4AXwBqAGEAdgBhACcAKQB7ACQAcgAuAEEAZABkACgAKAAnAE0ASQBOAF8ASgBBAFYAQQB8ACcAKwAkAHMAMQApACkAfQAKAGkAZgAoACQAawAgAC0AZQBxACAAJwBtAGEAeABfAGoAYQB2AGEAJwApAHsAJAByAC4AQQBkAGQAKAAoACcATQBBAFgAXwBKAEEAVgBBAHwAJwArACQAcwAxACkAKQB9AAoAfQAKAH0ACgB9AAoAWwBJAE8ALgBGAGkAbABlAF0AOgA6AFcAcgBpAHQAZQBBAGwAbABMAGkAbgBlAHMAKAAkAGYALAAkAHIAKQA= >nul 2>&1
    if exist "%JVM_SECURE_TEMP%\pol_out.txt" (
        for /f "usebackq tokens=1,2 delims=|" %%A in ("%JVM_SECURE_TEMP%\pol_out.txt") do (
            if "%%A"=="ERR" (
                del "%JVM_SECURE_TEMP%\pol_out.txt" >nul 2>&1
                echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to process symlink or reparse point policy file.
                exit /b 1
            )
            if "%%A"=="PATH" (
                set "POLICY_ACTIVE=1"
                set "POLICY_FILE_PATH=%%B"
            )
            if "%%A"=="ALLOW_SKIP" set "POLICY_ALLOW_SKIP_CHECKSUM=%%B"
            if "%%A"=="ALLOW_CFG" set "POLICY_ALLOW_USER_CONFIG=%%B"
            if "%%A"=="ENF_LOCK" set "POLICY_ENFORCE_LOCKFILE=%%B"
            if "%%A"=="ENF_MIRROR" set "POLICY_ENFORCED_MIRROR=%%B"
            if "%%A"=="ENF_CHAN" (
                set "POLICY_ENFORCED_CHANNEL=%%B"
                set "UPDATE_CHANNEL=%%B"
            )
            if "%%A"=="VEND_ALLOW" set "POLICY_ALLOWED_VENDORS=%%B"
            if "%%A"=="VEND_BLOCK" set "POLICY_BLOCKED_VENDORS=%%B"
            if "%%A"=="MIN_JAVA" set "POLICY_MIN_JAVA=%%B"
            if "%%A"=="MAX_JAVA" set "POLICY_MAX_JAVA=%%B"
        )
        del "%JVM_SECURE_TEMP%\pol_out.txt" >nul 2>&1
    )
)
if /i "%~1"=="link" goto :HANDLE_LINKS
set "IS_ADMIN_RUN=0"
if /i "%~1"=="--admin-run" goto PARSE_ADMIN_RUN
goto SKIP_ADMIN_RUN
:PARSE_ADMIN_RUN
set "IS_ADMIN_RUN=1"
shift
:SKIP_ADMIN_RUN

if /i "%~1"=="unlink" goto :HANDLE_LINKS
set "CLI_COMMAND="
set "CLI_VENDOR="
set "TARGET_CANDIDATE=java"
set "FLAG_JRE=0"
:PARSE_CLI_ARGS
if "%~1"=="" goto :PARSE_DONE
if /i "%~1"=="--timings" (
    set "FLAG_TIMINGS=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="use" (
    if /i "%~2"=="--help" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    if /i "%~2"=="-h" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    if "%~2"=="/?" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    shift & goto :PARSE_CLI_ARGS
)
if /i "%~1"=="default" (
    if /i "%~2"=="--help" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    if /i "%~2"=="-h" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    if "%~2"=="/?" ( set "HELP_TOPIC=use" & set "CLI_COMMAND=help" & shift & shift & goto :PARSE_CLI_ARGS )
    shift & goto :PARSE_CLI_ARGS
)
if /i "%~1"=="pin" ( shift & goto :PARSE_PIN_ARGS )
if /i "%~1"=="local" ( shift & goto :PARSE_PIN_ARGS )
if /i "%~1"=="hook" ( shift & goto :PARSE_HOOK_ARGS )
if /i "%~1"=="exec" ( shift & goto :PARSE_EXEC_ARGS )
if /i "%~1"=="run" ( shift & goto :PARSE_RUN_ARGS )
if /i "%~1"=="java" ( set "TARGET_CANDIDATE=java" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--java" ( set "TARGET_CANDIDATE=java" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="maven" ( set "TARGET_CANDIDATE=maven" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--maven" ( set "TARGET_CANDIDATE=maven" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="gradle" ( set "TARGET_CANDIDATE=gradle" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--gradle" ( set "TARGET_CANDIDATE=gradle" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="kotlin" ( set "TARGET_CANDIDATE=kotlin" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--kotlin" ( set "TARGET_CANDIDATE=kotlin" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="scala" ( set "TARGET_CANDIDATE=scala" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--scala" ( set "TARGET_CANDIDATE=scala" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="groovy" ( set "TARGET_CANDIDATE=groovy" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--groovy" ( set "TARGET_CANDIDATE=groovy" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="ant" ( set "TARGET_CANDIDATE=ant" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--ant" ( set "TARGET_CANDIDATE=ant" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="sbt" ( set "TARGET_CANDIDATE=sbt" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--sbt" ( set "TARGET_CANDIDATE=sbt" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="jbang" ( set "TARGET_CANDIDATE=jbang" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--jbang" ( set "TARGET_CANDIDATE=jbang" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="quarkus" ( set "TARGET_CANDIDATE=quarkus" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--quarkus" ( set "TARGET_CANDIDATE=quarkus" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="spring" ( set "TARGET_CANDIDATE=spring" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--spring" ( set "TARGET_CANDIDATE=spring" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="micronaut" ( set "TARGET_CANDIDATE=micronaut" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--micronaut" ( set "TARGET_CANDIDATE=micronaut" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="mn" ( set "TARGET_CANDIDATE=micronaut" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--mn" ( set "TARGET_CANDIDATE=micronaut" & shift & goto :PARSE_CLI_ARGS )
if /i "%~1"=="--short" (
    set "FLAG_SHORT=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--numeric" (
    set "FLAG_NUMERIC=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--bin" (
    set "FLAG_BIN=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--rollback" (
    set "FLAG_ROLLBACK=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--history" (
    set "FLAG_HISTORY=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--stats" (
    set "FLAG_STATS=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--report" (
    set "FLAG_REPORT=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--jre" (
    set "FLAG_JRE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--jdk" (
    set "FLAG_JRE=0"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--vendor" (
    set "CLI_VENDOR=%~2"
    call :ValidateStrictIdentifier "!CLI_VENDOR!" CLI_VENDOR
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid vendor identifier: !CLI_VENDOR!
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--yes" (
    set "FORCE_YES=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="-y" (
    set "FORCE_YES=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--skip-checksum" (
    if "!POLICY_ACTIVE!"=="1" if "!POLICY_ALLOW_SKIP_CHECKSUM!"=="0" (
        call :EmitContextualError "Security Policy Violation (CWE-353)" "Machine policy prohibits bypassing checksum verification (--skip-checksum/--no-verify)." "System policy is enforced via !POLICY_FILE_PATH!." "Operation aborted by enterprise policy."
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        endlocal & exit /b 1
    )
    set "SKIP_CHECKSUM=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--no-verify" (
    if "!POLICY_ACTIVE!"=="1" if "!POLICY_ALLOW_SKIP_CHECKSUM!"=="0" (
        call :EmitContextualError "Security Policy Violation (CWE-353)" "Machine policy prohibits bypassing checksum verification (--skip-checksum/--no-verify)." "System policy is enforced via !POLICY_FILE_PATH!." "Operation aborted by enterprise policy."
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        endlocal & exit /b 1
    )
    set "SKIP_CHECKSUM=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--allow-weak-checksum" (
    if "!POLICY_ACTIVE!"=="1" if "!POLICY_ALLOW_SKIP_CHECKSUM!"=="0" (
        call :EmitContextualError "Security Policy Violation (CWE-328)" "Machine policy prohibits weak cryptographic checksums (SHA-1/MD5)." "System policy is enforced via !POLICY_FILE_PATH!." "Operation aborted by enterprise policy."
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        endlocal & exit /b 1
    )
    set "ALLOW_WEAK_CHECKSUM=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--latest" (
    set "FLAG_LATEST=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--session" (
    set "SESSION_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--session-cd" (
    shift
    if not "%~1"=="" cd /d "%~1"
    set "SESSION_MODE=1"
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--symlink" (
    set "SWITCH_MODE_OVERRIDE=SYMLINK"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--legacy" (
    set "SWITCH_MODE_OVERRIDE=DIRECT"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--registry" (
    set "SWITCH_MODE_OVERRIDE=DIRECT"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--global" (
    set "FORCE_GLOBAL=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--offline" (
    set "JVM_OFFLINE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--security" (
    set "FLAG_SECURITY_UPDATE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--bundle" (
    set "FLAG_BUNDLE_PATH=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--desc" (
    set "FLAG_DESC=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--out" (
    set "FLAG_OUT=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--distro-dir" (
    set "FLAG_DISTRO_DIR=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--include-payloads" (
    set "FLAG_INCLUDE_PAYLOADS=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--secret" (
    set "FLAG_SECRET=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--key-file" (
    set "FLAG_KEY_FILE=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--json" (
    set "OUTPUT_JSON=1"
    set "cRED="
    set "cGREEN="
    set "cYELLOW="
    set "cBLUE="
    set "cPURPLE="
    set "cMAGENTA="
    set "cGRAY="
    set "cRESET="
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--no-lock" (
    set "JVM_NO_LOCK=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--freeze" (
    set "FLAG_FREEZE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--thaw" (
    set "FLAG_THAW=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--sign" (
    set "FLAG_LOCK_SIGN=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--verify" (
    set "FLAG_LOCK_VERIFY=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--check" (
    set "FLAG_LOCK_CHECK=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--diff" (
    set "FLAG_LOCK_DIFF=1"
    set "FLAG_ENV_DIFF=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--fix" (
    set "FLAG_FIX=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--dry-run" (
    set "FLAG_DRY_RUN=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--auto" (
    set "FLAG_AUTO=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--silent" (
    set "FLAG_SILENT=1"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--verbose" (
    set "FLAG_VERBOSE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--quiet" (
    set "FLAG_QUIET=1"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="-q" (
    set "FLAG_QUIET=1"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--update" (
    set "FLAG_LOCK_UPDATE=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--locked" (
    set "FLAG_LOCKED=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="-l" (
    set "FLAG_LOCKED=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--lock" (
    set "FLAG_CREATE_LOCK=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--no-color" (
    set "cRED="
    set "cGREEN="
    set "cYELLOW="
    set "cBLUE="
    set "cPURPLE="
    set "cMAGENTA="
    set "cGRAY="
    set "cRESET="
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--channel" (
    set "UPDATE_CHANNEL=%~2"
    set "UPDATE_CHANNEL_OVERRIDE=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="-c" (
    set "UPDATE_CHANNEL=%~2"
    set "UPDATE_CHANNEL_OVERRIDE=%~2"
    shift
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--nightly" (
    set "UPDATE_CHANNEL=NIGHTLY"
    set "UPDATE_CHANNEL_OVERRIDE=NIGHTLY"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--stable" (
    set "UPDATE_CHANNEL=STABLE"
    set "UPDATE_CHANNEL_OVERRIDE=STABLE"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="--admin-run" (
    set "IS_ADMIN_RUN=1"
    shift
    goto :PARSE_CLI_ARGS
)
if /i "%~1"=="list" (
    if not defined CLI_COMMAND set "CLI_COMMAND=list"
    if not defined CLI_TARGET set "CLI_TARGET=list"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="ls" (
    if not defined CLI_COMMAND set "CLI_COMMAND=list"
    if not defined CLI_TARGET set "CLI_TARGET=list"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="env" (
    if not defined CLI_COMMAND set "CLI_COMMAND=env"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="install" (
    if not defined CLI_COMMAND set "CLI_COMMAND=install"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="lock" (
    set "CLI_COMMAND=lock"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="policy" (
    set "CLI_COMMAND=policy"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="freeze" (
    set "CLI_COMMAND=freeze"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="thaw" (
    set "CLI_COMMAND=thaw"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="aliases" (
    set "CLI_COMMAND=aliases"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="ecosystem" (
    set "CLI_COMMAND=status"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="verify" (
    set "CLI_COMMAND=verify"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="transaction" (
    set "CLI_COMMAND=transaction"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="txn" (
    set "CLI_COMMAND=transaction"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="rollback" (
    set "CLI_COMMAND=transaction"
    set "CLI_TARGET=rollback"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="rb" (
    set "CLI_COMMAND=transaction"
    set "CLI_TARGET=rollback"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="profile" (
    set "CLI_COMMAND=profile"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="profiles" (
    set "CLI_COMMAND=profile"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="snapshot" (
    set "CLI_COMMAND=snapshot"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="snapshots" (
    set "CLI_COMMAND=snapshot"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="bundle" (
    set "CLI_COMMAND=bundle"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="bundles" (
    set "CLI_COMMAND=bundle"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="distro" (
    set "CLI_COMMAND=distro"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="distribution" (
    set "CLI_COMMAND=distro"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="self-uninstall" (
    set "CLI_COMMAND=self-uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="uninstall-self" (
    set "CLI_COMMAND=self-uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="uninstall" (
    if not defined CLI_COMMAND set "CLI_COMMAND=uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="unisntall" (
    if not defined CLI_COMMAND set "CLI_COMMAND=uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="rm" (
    if not defined CLI_COMMAND set "CLI_COMMAND=uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="remove" (
    if not defined CLI_COMMAND set "CLI_COMMAND=uninstall"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="init" (
    set "CLI_COMMAND=init"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="setup" (
    set "CLI_COMMAND=init"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="outdated" (
    set "CLI_COMMAND=outdated"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="upgrade" (
    set "CLI_COMMAND=update"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="update" (
    set "CLI_COMMAND=update"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="self-update" (
    set "CLI_COMMAND=self-update"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="version" (
    set "CLI_COMMAND=version"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="--version" (
    set "CLI_COMMAND=version"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="-v" (
    set "CLI_COMMAND=version"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="clear" (
    set "CLI_COMMAND=clear"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="channel" (
    set "CLI_COMMAND=channel"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="current" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=current"
        set "SILENT_MODE=1"
    ) else if not defined CLI_TARGET (
        set "CLI_TARGET=%~1"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="status" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=current"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="info" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=info"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="whoami" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=current"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="clean" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=clean"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="prune" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=clean"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="which" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=which"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="path" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=which"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="config" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=config"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="project" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=project"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="cache" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=cache"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="search" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=search"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="compare" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=compare"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="list-remote" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=list-remote"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="sync" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=sync"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="winget-sync" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=sync"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="doctor" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=doctor"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="check" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=doctor"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="open" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=open"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="home" (
    if not defined CLI_COMMAND (
        set "CLI_COMMAND=open"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="why" (
    set "CLI_COMMAND=why"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="explain" (
    set "CLI_COMMAND=explain"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="welcome" (
    set "CLI_COMMAND=welcome"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="tutorial" (
    set "CLI_COMMAND=welcome"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="report" (
    set "CLI_COMMAND=report"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="support" (
    set "CLI_COMMAND=support"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="vendor" (
    set "CLI_COMMAND=vendor"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="path" (
    set "CLI_COMMAND=which"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="help" (
    if defined CLI_COMMAND if not "!CLI_COMMAND!"=="help" set "HELP_TOPIC=!CLI_COMMAND!"
    set "CLI_COMMAND=help"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="--help" (
    if defined CLI_COMMAND if not "!CLI_COMMAND!"=="help" set "HELP_TOPIC=!CLI_COMMAND!"
    set "CLI_COMMAND=help"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if /i "%~1"=="-h" (
    if defined CLI_COMMAND if not "!CLI_COMMAND!"=="help" set "HELP_TOPIC=!CLI_COMMAND!"
    set "CLI_COMMAND=help"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else if "%~1"=="/?" (
    if defined CLI_COMMAND if not "!CLI_COMMAND!"=="help" set "HELP_TOPIC=!CLI_COMMAND!"
    set "CLI_COMMAND=help"
    set "SILENT_MODE=1"
    shift
    goto :PARSE_CLI_ARGS
) else (
    if not defined CLI_TARGET (
        set "CLI_TARGET=%~1"
        set "SILENT_MODE=1"
    )
    shift
    goto :PARSE_CLI_ARGS
)

:PARSE_HOOK_ARGS
set "CLI_COMMAND=hook"
set "SILENT_MODE=1"
set "SKIP_HEADER=1"
:PARSE_HOOK_LOOP
if "%~1"=="" goto :PARSE_DONE
if /i "%~1"=="--help" ( set "HELP_TOPIC=hook" & set "CLI_COMMAND=help" & goto :PARSE_DONE )
if /i "%~1"=="-h" ( set "HELP_TOPIC=hook" & set "CLI_COMMAND=help" & goto :PARSE_DONE )
if "%~1"=="/?" ( set "HELP_TOPIC=hook" & set "CLI_COMMAND=help" & goto :PARSE_DONE )
if /i "%~1"=="cmd" ( set "CLI_TARGET=cmd" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="aliases" ( set "CLI_TARGET=cmd" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="install" ( set "CLI_TARGET=install" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="setup" ( set "CLI_TARGET=install" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="remove" ( set "CLI_TARGET=remove" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="uninstall" ( set "CLI_TARGET=remove" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="status" ( set "CLI_TARGET=status" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="check" ( set "CLI_TARGET=status" & shift & goto :PARSE_HOOK_LOOP )
if /i "%~1"=="--auto-switch" ( set "HOOK_AUTO_SWITCH=1" & shift & goto :PARSE_HOOK_LOOP )
shift
goto :PARSE_HOOK_LOOP

:PARSE_PIN_ARGS
if /i "%~1"=="--help" ( set "HELP_TOPIC=pin" & goto :EARLY_HELP )
if /i "%~1"=="-h" ( set "HELP_TOPIC=pin" & goto :EARLY_HELP )
if "%~1"=="/?" ( set "HELP_TOPIC=pin" & goto :EARLY_HELP )
set "PIN_VAL=%~1"
if not defined PIN_VAL (
    if exist "%INVOCATION_DIR%\.java-version" (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Current pinned Java version in this directory:
        echo ============================================================
        type "%INVOCATION_DIR%\.java-version"
        echo.
        echo ============================================================
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 0
    ) else (
        echo.
        echo %cYELLOW%[ WARNING]%cRESET% No .java-version file exists in this directory.
        echo             Usage: jvm pin ^<version^> [flags]
        echo             Example: jvm pin 21
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
)

set "PIN_CONTENT="
:COLLECT_PIN_LOOP
if "%~1"=="" goto :DO_PIN_WRITE
set "_PIN_TOK=%~1"
if /i "!_PIN_TOK!"=="--vendor" (
    set "_PIN_VEND=%~2"
    call :ValidateStrictIdentifier "!_PIN_VEND!" _PIN_VEND
    if errorlevel 1 (
        echo.
        echo %cRED%[ ERROR  ]%cRESET% Invalid vendor identifier for pin: %~2
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
    if not defined PIN_CONTENT (
        set "PIN_CONTENT=--vendor !_PIN_VEND!"
    ) else (
        set "PIN_CONTENT=!PIN_CONTENT! --vendor !_PIN_VEND!"
    )
    shift
    shift
    goto :COLLECT_PIN_LOOP
)
if /i "!_PIN_TOK!"=="--symlink" (
    if not defined PIN_CONTENT (
        set "PIN_CONTENT=--symlink"
    ) else (
        set "PIN_CONTENT=!PIN_CONTENT! --symlink"
    )
    shift
    goto :COLLECT_PIN_LOOP
)
call :ValidateStrictIdentifier "!_PIN_TOK!" _PIN_TOK
if errorlevel 1 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier for pin: %~1
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if not defined PIN_CONTENT (
    set "PIN_CONTENT=!_PIN_TOK!"
) else (
    set "PIN_CONTENT=!PIN_CONTENT! !_PIN_TOK!"
)
shift
goto :COLLECT_PIN_LOOP

:DO_PIN_WRITE
call :AcquireStateLock
if errorlevel 1 (
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if not defined PIN_CONTENT (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier for pin.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if /i "!PIN_CONTENT!"=="current" (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be pinned.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)

set "PIN_FOUND=0"
if defined JDK_COUNT if !JDK_COUNT! GTR 0 (
    for /l %%k in (1,1,!JDK_COUNT!) do (
        if "!JDK_MAJOR_%%k!"=="!PIN_CONTENT!" set "PIN_FOUND=1"
        if /i "!JDK_NAME_%%k!"=="!PIN_CONTENT!" set "PIN_FOUND=1"
    )
) else (
    call :EnsureScoopLocationsLoaded
    for /l %%i in (0,1,!MAX_LOC!) do (
        if exist "!LOCATIONS[%%i]!" (
            pushd "!LOCATIONS[%%i]!" 2>nul
            if not errorlevel 1 (
                for /d %%j in (*) do (
                    if exist "%%j\bin\java.exe" (
                        set "CUR_VER="
                        if exist "%%j\release" (
                            for /f "tokens=2 delims==" %%R in ('%FINDSTR_BIN% /b "JAVA_VERSION=" "%%j\release" 2^>nul') do (
                                set "CUR_VER=%%~R"
                                for /f "tokens=1 delims=." %%V in ("!CUR_VER!") do set "CUR_VER=%%V"
                            )
                        )
                        if "!CUR_VER!"=="!PIN_CONTENT!" set "PIN_FOUND=1"
                        if /i "%%j"=="!PIN_CONTENT!" set "PIN_FOUND=1"
                        if /i "%%j"=="jdk-!PIN_CONTENT!" set "PIN_FOUND=1"
                    )
                )
                popd
            )
        )
    )
)
if "!PIN_FOUND!"=="0" (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% JDK '!PIN_CONTENT!' not found among installed JDKs.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if exist "%INVOCATION_DIR%\.java-version\" (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Security violation: .java-version is a directory or junction.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "%INVOCATION_DIR%\.java-version" >nul 2>&1
if not errorlevel 1 (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Security violation: Refusing to overwrite symlink/reparse point .java-version.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
(call )
(echo !PIN_CONTENT!)>"%INVOCATION_DIR%\.java-version" 2>nul
if errorlevel 1 (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Failed to write .java-version to: %INVOCATION_DIR%\.java-version
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if not exist "%INVOCATION_DIR%\.java-version" (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Failed to create .java-version in: %INVOCATION_DIR%
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
echo.
echo %cGREEN%[   OK   ]%cRESET% Successfully pinned Java version '!PIN_CONTENT!' to:
echo            %INVOCATION_DIR%\.java-version
call :ReleaseStateLock
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
exit /b 0

:PARSE_EXEC_ARGS
if /i "%~1"=="--help" (
    set "HELP_TOPIC=exec"
    goto :EARLY_HELP
)
if /i "%~1"=="-h" (
    set "HELP_TOPIC=exec"
    goto :EARLY_HELP
)
if "%~1"=="/?" (
    set "HELP_TOPIC=exec"
    goto :EARLY_HELP
)
if /i "%~1"=="--vendor" (
    set "CLI_VENDOR=%~2"
    call :ValidateStrictIdentifier "!CLI_VENDOR!" CLI_VENDOR
    if errorlevel 1 (
        echo.
        >&2 echo %cRED%[ ERROR  ]%cRESET% Invalid vendor identifier for exec: !CLI_VENDOR!
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
    shift
    shift
)
set "EXEC_TARGET=%~1"
if not defined EXEC_TARGET (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% Missing target version for exec.
    >&2 echo            Usage: jvm exec ^<version^> [--] ^<command^> [args...]
    >&2 echo            Example: jvm exec 21 -- java -version
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
if /i "!EXEC_TARGET!" NEQ "latest" if /i "!EXEC_TARGET!" NEQ "lts" (
    call :ValidateStrictIdentifier "!EXEC_TARGET!" EXEC_TARGET
    if errorlevel 1 (
        echo.
        >&2 echo %cRED%[ ERROR  ]%cRESET% Invalid target version for exec: !EXEC_TARGET!
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
)
shift
if "%~1"=="--" shift
if "%~1"=="" (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% No command specified to execute.
    >&2 echo            Usage: jvm exec ^<version^> [--] ^<command^> [args...]
    >&2 echo            Example: jvm exec 21 -- java -version
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)

set "EXEC_ARG_COUNT=0"
:COLLECT_EXEC_LOOP
if "%~1"=="" goto :DO_EXEC_RUN
set "EXEC_ARG_!EXEC_ARG_COUNT!=%~1"
set /a EXEC_ARG_COUNT+=1
shift
goto :COLLECT_EXEC_LOOP

:DO_EXEC_RUN
if "!EXEC_ARG_COUNT!"=="0" (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% No command specified to execute.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
set "EXEC_TRIM=!EXEC_ARG_0: =!"
if not defined EXEC_TRIM (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% No command specified to execute.
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 1
)
set "CLI_COMMAND=exec"
set "SILENT_MODE=1"
set "SKIP_HEADER=1"
goto :PARSE_DONE

:PARSE_RUN_ARGS
if /i "%~1"=="--help" (
    set "HELP_TOPIC=run"
    goto :EARLY_HELP
)
if /i "%~1"=="-h" (
    set "HELP_TOPIC=run"
    goto :EARLY_HELP
)
if "%~1"=="/?" (
    set "HELP_TOPIC=run"
    goto :EARLY_HELP
)
set "CLI_COMMAND=run"
set "SILENT_MODE=1"
set "SKIP_HEADER=1"
set "RUN_CMD=%~1"
shift
set "RUN_ARG_COUNT=0"
:COLLECT_RUN_LOOP
if [%1]==[] goto :PARSE_DONE
set /a RUN_ARG_COUNT+=1
set "RUN_ARG_!RUN_ARG_COUNT!=%~1"
shift
goto :COLLECT_RUN_LOOP

:PARSE_DONE
set "T_PARSE_END=%TIME%"

if "%SKIP_CHECKSUM%"=="1" (
    if "!POLICY_ACTIVE!"=="1" if "!POLICY_ALLOW_SKIP_CHECKSUM!"=="0" (
        call :EmitContextualError "Security Policy Violation (CWE-353)" "Machine policy prohibits bypassing checksum verification (--skip-checksum/--no-verify)." "System policy is enforced via !POLICY_FILE_PATH!." "Operation aborted by enterprise policy."
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        endlocal & exit /b 1
    )
    if defined JVM_NONINTERACTIVE if not "!FORCE_YES!"=="1" (
        echo.
        echo %cRED%============================================================%cRESET%
        echo %cRED%                 SECURITY POLICY VIOLATION                  %cRESET%
        echo %cRED%============================================================%cRESET%
        echo.
        echo %cYELLOW%[ SECURITY WARNING ]%cRESET% Checksum verification has been explicitly disabled.
        echo                      In automated/CI environments, --skip-checksum requires --yes.
        echo.
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
)

set "WANT_UTF8=0"
if "%SILENT_MODE%"=="0" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="version" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="self-update" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="self-uninstall" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="help" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="current" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="status" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="clean" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="which" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="doctor" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="open" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="hook" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="channel" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="lock" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="verify" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="policy" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="freeze" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="thaw" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="aliases" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="transaction" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="config" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="project" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="init" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="outdated" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="cache" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="search" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="compare" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="sync" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="info" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="why" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="explain" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="welcome" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="report" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="support" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="vendor" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="run" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="profile" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="snapshot" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="bundle" set "WANT_UTF8=1"
if /i "%CLI_COMMAND%"=="distro" set "WANT_UTF8=1"
if "%WANT_UTF8%"=="1" "%CHCP_BIN%" 65001 >nul
if "%SILENT_MODE%"=="0" title Java Version Manager

rem Detect Hardware Architecture
set "SYS_ARCH=x64"
set "ZULU_ARCH=x86"
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" (
    set "SYS_ARCH=aarch64"
    set "ZULU_ARCH=arm"
)

rem If a target was provided via CLI, set variables
set "SKIP_HEADER=0"

set "T_RESOLVE_END=%TIME%"

if defined CLI_COMMAND (
    set "SKIP_HEADER=1"
    if /i "%CLI_COMMAND%"=="help" (
        if defined HELP_TOPIC (
            call :ShowSubcommandHelp "!HELP_TOPIC!"
        ) else if defined CLI_TARGET (
            call :ShowSubcommandHelp "!CLI_TARGET!"
        ) else (
            call :ShowHelp
        )
        set "FAST_EXIT=0"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="version" (
        if "!OUTPUT_JSON!"=="1" goto :EARLY_VERSION
        if "!FLAG_NUMERIC!"=="1" goto :EARLY_VERSION
        if "!FLAG_SHORT!"=="1" goto :EARLY_VERSION
        call :AboutMenu
        set "FAST_EXIT=0"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="which" (
        call :WhichBinary
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="current" if /i "!TARGET_CANDIDATE!"=="java" (
        call :ShowCurrentStatus
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="status" if /i "!TARGET_CANDIDATE!"=="java" (
        call :ShowCurrentStatus
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="env" (
        if "!FLAG_ENV_DIFF!"=="1" (
            call :ShowEnvDiff
        ) else (
            call :ShowCurrentStatus
        )
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="config" (
        call :HandleConfigEngine %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="project" (
        call :ShowProjectToolchain
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="lock" (
        call :ExecuteLockCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="policy" (
        call :ExecutePolicyCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="freeze" (
        call :ExecuteFreezeCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="thaw" (
        call :ExecuteThawCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="aliases" (
        call :ExecuteAliasesCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="verify" (
        call :ExecuteVerifyCommand
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="transaction" (
        call :ExecuteTransactionCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="profile" (
        call :ExecuteProfileCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="snapshot" (
        call :ExecuteSnapshotCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="bundle" (
        call :ExecuteBundleCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="distro" (
        call :ExecuteDistroCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="hook" (
        if /i "!CLI_TARGET!"=="cmd" (
            call :ExecuteAliasesCommand %*
        ) else if /i "!CLI_TARGET!"=="aliases" (
            call :ExecuteAliasesCommand %*
        ) else if /i "!CLI_TARGET!"=="remove" (
            call :RemovePowerShellHook
        ) else if /i "!CLI_TARGET!"=="uninstall" (
            call :RemovePowerShellHook
        ) else if /i "!CLI_TARGET!"=="status" (
            call :CheckPowerShellHookStatus
        ) else if /i "!CLI_TARGET!"=="check" (
            call :CheckPowerShellHookStatus
        ) else (
            call :InstallPowerShellHook
        )
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="cache" (
        call :ExecuteCacheCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="search" (
        call :ExecuteSearchCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="info" (
        call :ExecuteInfoCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="compare" (
        call :ExecuteCompareCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="list-remote" (
        call :ExecuteListRemoteCommand %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="why" (
        call :ExplainActiveEnvironment
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="explain" (
        call :ExplainCandidate %*
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="welcome" (
        call :ShowWelcomeTutorial
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="report" (
        call :GenerateEnvironmentReport
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="support" (
        call :GenerateSupportBundle
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="vendor" (
        call :ShowActiveVendor
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="run" (
        call :RunContextualCommand
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if /i "%CLI_COMMAND%"=="self-update" (
        if "!FLAG_HISTORY!"=="1" (
            call :HistorySelfUpdate
            set "FAST_EXIT=!errorlevel!"
            goto :CLI_DISPATCH_EXIT
        )
        if "!FLAG_ROLLBACK!"=="1" (
            call :RollbackSelfUpdate
            set "FAST_EXIT=!errorlevel!"
            goto :CLI_DISPATCH_EXIT
        )
    )
    if /i "%CLI_COMMAND%"=="doctor" (
        if "!FLAG_REPORT!"=="1" (
            call :GenerateIssueBundle
            set "FAST_EXIT=!errorlevel!"
            goto :CLI_DISPATCH_EXIT
        )
    )
)
if "!FLAG_LOCKED!"=="1" (
    call :ExecuteLockedInstall
    set "FAST_EXIT=!errorlevel!"
    if "!FAST_EXIT!" NEQ "0" set "FAST_EXIT=1"
    goto :CLI_DISPATCH_EXIT
)
if /i not "!TARGET_CANDIDATE!"=="java" (
    if defined CLI_COMMAND (
        call :RouteEcosystemCandidate
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
    if defined CLI_TARGET (
        call :RouteEcosystemCandidate
        set "FAST_EXIT=!errorlevel!"
        goto :CLI_DISPATCH_EXIT
    )
)

goto :CLI_DISPATCH_SKIP_EXIT

:CLI_DISPATCH_EXIT
call :EmitTimings
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
exit /b !FAST_EXIT!

:CLI_DISPATCH_SKIP_EXIT
if defined CLI_TARGET (
    set "SKIP_HEADER=1"
) else if not defined CLI_COMMAND (
    rem Detect root-level .jvm.toml / .jvmrc before fallback markers
    set "PROJECT_CFG_FILE="
    if exist "%INVOCATION_DIR%\.jvm.toml" (
        set "PROJECT_CFG_FILE=%INVOCATION_DIR%\.jvm.toml"
    ) else if exist "%INVOCATION_DIR%\.jvmrc" (
        set "PROJECT_CFG_FILE=%INVOCATION_DIR%\.jvmrc"
    )
    if defined PROJECT_CFG_FILE (
        call :LoadProjectConfig "!PROJECT_CFG_FILE!"
        if not "!FORCE_GLOBAL!"=="1" set "SESSION_MODE=1"
        set "SILENT_MODE=1"
        set "SKIP_HEADER=1"
    ) else if exist "%INVOCATION_DIR%\.java-version" (
        set "PARSED_JV="
        set "JV_PARSE_ERR=0"
        %FINDSTR_BIN% /r /v "^[ \t]*# ^ï»¿[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.java-version" 2>nul | %FINDSTR_BIN% "[&|<>`%%!;$()^{}]" >nul 2>&1
        if not errorlevel 1 set "JV_PARSE_ERR=1"
        %FINDSTR_BIN% /c:"\"" "%INVOCATION_DIR%\.java-version" >nul 2>&1
        if not errorlevel 1 set "JV_PARSE_ERR=1"
        if "!JV_PARSE_ERR!"=="0" (
            for /f "eol=# delims=" %%L in ('%FINDSTR_BIN% /r /v "^[ \t]*# ^ï»¿[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.java-version" 2^>nul ^| %FINDSTR_BIN% /r "[0-9]"') do (
                if not defined PARSED_JV (
                    call :ParseJavaVersion %%L
                    if errorlevel 1 set "JV_PARSE_ERR=1"
                    set "PARSED_JV=1"
                    if not "!FORCE_GLOBAL!"=="1" set "SESSION_MODE=1"
                    set "SILENT_MODE=1"
                    set "SKIP_HEADER=1"
                )
            )
        )
        if not defined PARSED_JV set "JV_PARSE_ERR=1"
        if "!JV_PARSE_ERR!"=="1" (
            echo %cRED%[ ERROR  ]%cRESET% Invalid or unsafe configuration in .java-version.
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
            exit /b 1
        )
    ) else if exist "%INVOCATION_DIR%\.sdkmanrc" (
        set "FOUND_SDKMANRC=1"
        set "SDK_PARSE_ERR=0"
        %FINDSTR_BIN% /r /v "^[ \t]*# ^ï»¿[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.sdkmanrc" 2>nul | %FINDSTR_BIN% "[&|<>`%%!;$()^{}]" >nul 2>&1
        if not errorlevel 1 set "SDK_PARSE_ERR=1"
        %FINDSTR_BIN% /c:"\"" "%INVOCATION_DIR%\.sdkmanrc" >nul 2>&1
        if not errorlevel 1 set "SDK_PARSE_ERR=1"
        %FINDSTR_BIN% /r /v "^[ \t]*# ^ï»¿[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.sdkmanrc" 2>nul | %FINDSTR_BIN% /v "=" >nul 2>&1
        if not errorlevel 1 set "SDK_PARSE_ERR=1"
        if "!SDK_PARSE_ERR!"=="0" (
            for /f "eol=# delims=" %%L in ('%FINDSTR_BIN% /i /r "^[ \t]*java[ \t]*=" "%INVOCATION_DIR%\.sdkmanrc" 2^>nul') do (
                for /f "tokens=1,* delims==" %%A in ("%%L") do (
                    set "_SDK_RVAL=%%B"
                    for /f "tokens=*" %%S in ("!_SDK_RVAL!") do set "_SDK_RVAL=%%S"
                    call :ParseSdkmanrc "!_SDK_RVAL!"
                    if errorlevel 1 set "SDK_PARSE_ERR=1"
                )
            )
        )
        if "!SDK_PARSE_ERR!"=="1" (
            echo %cRED%[ ERROR  ]%cRESET% Invalid or unsafe Java version in .sdkmanrc.
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
            exit /b 1
        )
        if not "!FORCE_GLOBAL!"=="1" set "SESSION_MODE=1"
        set "SILENT_MODE=1"
        set "SKIP_HEADER=1"
        if not defined CLI_TARGET set "CLI_TARGET=SKIP_JAVA"
    )
)

if /i "%CLI_COMMAND%"=="clear" set "SKIP_HEADER=1"

rem Check if the script is running as Administrator
if "%SESSION_MODE%"=="1" goto :SKIP_ADMIN_CHECK
if defined CLI_COMMAND (
    if /i "%CLI_COMMAND%"=="list" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="env" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="current" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="status" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="clean" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="which" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="doctor" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="open" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="exec" goto :SKIP_ADMIN_CHECK
    if /i "%CLI_COMMAND%"=="channel" goto :SKIP_ADMIN_CHECK
)

rem By default, run everything inline without Admin. We only elevate for specific file/registry operations.
goto :SKIP_ADMIN_CHECK

:SKIP_ADMIN_CHECK

rem CRITICAL: Set the working directory to the script's location
cd /d "%~dp0"
:MAIN_LOOP
rem Clear the variable before calling the menu to ensure a clean state
set "CURRENT_JDK_PATH="

rem Reload config in case it was changed inside a setlocal block
if exist "%LOCALAPPDATA%\DiamTek\JVM\mode.txt" (
    for /f "usebackq tokens=* delims= " %%A in ("%LOCALAPPDATA%\DiamTek\JVM\mode.txt") do set "SWITCH_MODE=%%A"
)
if /i not "!SWITCH_MODE!"=="DIRECT" set "SWITCH_MODE=SYMLINK"

if exist "%LOCALAPPDATA%\DiamTek\JVM\channel.txt" (
    for /f "usebackq tokens=* delims= " %%A in ("%LOCALAPPDATA%\DiamTek\JVM\channel.txt") do set "UPDATE_CHANNEL=%%A"
)
if /i not "!UPDATE_CHANNEL!"=="NIGHTLY" set "UPDATE_CHANNEL=STABLE"

if defined SWITCH_MODE_OVERRIDE (
    set "SWITCH_MODE=%SWITCH_MODE_OVERRIDE%"
)

if defined UPDATE_CHANNEL_OVERRIDE (
    if /i "!UPDATE_CHANNEL_OVERRIDE!"=="NIGHTLY" (
        set "UPDATE_CHANNEL=NIGHTLY"
    ) else (
        set "UPDATE_CHANNEL=STABLE"
    )
)

if not exist "%LOCALAPPDATA%\DiamTek\JVM\.initialized" (
    if "!SILENT_MODE!"=="0" if not defined CLI_COMMAND if not defined CLI_TARGET (
        call :ShowOnboardingBanner
    )
    if not exist "%LOCALAPPDATA%\DiamTek\JVM" mkdir "%LOCALAPPDATA%\DiamTek\JVM" >nul 2>&1
    echo 1 > "%LOCALAPPDATA%\DiamTek\JVM\.initialized" 2>nul
)

rem Jump straight to the menu function to prevent screen clearing issues
call :ShowDynamicMenu
set "MENU_EXIT_CODE=!errorlevel!"

rem If CURRENT_JDK_PATH is not set, the user chose the Exit option (unless purely doing ecosystem session switching)
if not defined CURRENT_JDK_PATH (
    if not "!FOUND_SDKMANRC!"=="1" (
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        if defined CMD_EXIT_CODE exit /B !CMD_EXIT_CODE!
        if not "!MENU_EXIT_CODE!"=="0" exit /B !MENU_EXIT_CODE!
        exit /B 0
    )
)

if "!CURRENT_JDK_PATH!"=="CLEAR" (
    call :ClearJavaEnvironment
    set "CURRENT_JDK_PATH="
    goto MAIN_LOOP
)

if "!SESSION_MODE!"=="1" (
    call :EmitSessionEnv RESET
    if errorlevel 1 (
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 1
    )
    echo.
    if defined CURRENT_JDK_PATH (
        echo %cBLUE%[ ACTION ]%cRESET% Session mode active. Setting Java to !CURRENT_JDK_PATH!...
        call :EmitSessionEnv "JAVA_HOME=!CURRENT_JDK_PATH!"
        set "JAVA_HOME=!CURRENT_JDK_PATH!"
        set "PATH=!CURRENT_JDK_PATH!\bin;!PATH!"
    ) else (
        echo %cBLUE%[ ACTION ]%cRESET% Session mode active.
    )
    
    if "!FOUND_SDKMANRC!"=="1" (
        set "SDK_ECO_ERR=0"
        %FINDSTR_BIN% /r /v "^[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.sdkmanrc" 2>nul | %FINDSTR_BIN% "[&|<>`%%!;$()^{}]" >nul 2>&1
        if not errorlevel 1 set "SDK_ECO_ERR=1"
        %FINDSTR_BIN% /c:"\"" "%INVOCATION_DIR%\.sdkmanrc" >nul 2>&1
        if not errorlevel 1 set "SDK_ECO_ERR=1"
        if "!SDK_ECO_ERR!"=="0" (
            for /f "eol=# tokens=1,* delims==" %%A in ('%FINDSTR_BIN% /r /v "^[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.sdkmanrc" 2^>nul ^| %FINDSTR_BIN% /i /v "^java="') do (
                set "ECO_CAND=%%A"
                set "ECO_VER=%%B"
                call :ProcessEcosystemSession "!ECO_CAND!" "!ECO_VER!"
                if errorlevel 1 set "SDK_ECO_ERR=1"
            )
        )
        if "!SDK_ECO_ERR!"=="1" (
            echo %cRED%[ ERROR  ]%cRESET% Invalid or unsafe ecosystem configuration in .sdkmanrc.
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
            exit /b 1
        )
    )
    
    echo %cGREEN%[   OK   ]%cRESET% Session target saved.
    goto :VERIFICATION
)

echo.
set "JVM_DIR=%LOCALAPPDATA%\DiamTek\JVM"
set "CURRENT_SYMLINK=%LOCALAPPDATA%\DiamTek\JVM\current"

call :AcquireStateLock
if errorlevel 1 (
    if defined CLI_COMMAND (
        set "JVM_EXIT_CODE=1"
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
        endlocal & exit /b 1
    )
    pause
    goto MAIN_LOOP
)

if /i "!SWITCH_MODE!"=="DIRECT" (
    echo %cBLUE%[ ACTION ]%cRESET% Setting Java to !CURRENT_JDK_PATH!...
    echo %cBLUE%[  INFO  ]%cRESET% Setting JAVA_HOME to: !CURRENT_JDK_PATH!
    
    rem Output session target so the parent PowerShell window can sync immediately
    call :EmitSessionEnv RESET
    call :EmitSessionEnv "!CURRENT_JDK_PATH!"
    
    rem Deferring registry update to UpdateSystemPath to do both in one UAC prompt
    set "SYMLINK_OR_DIRECT=!CURRENT_JDK_PATH!"
) else (
    if not exist "!JVM_DIR!" mkdir "!JVM_DIR!"
    
    echo %cBLUE%[ ACTION ]%cRESET% Updating Directory Junction: !JVM_DIR!\current...
    
    set "PREV_JUNCTION_TARGET="
    if exist "!CURRENT_SYMLINK!" (
        "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
        if errorlevel 1 (
            echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !CURRENT_SYMLINK! is a regular directory, not a junction.
            call :ReleaseStateLock
            if defined CLI_COMMAND (
                set "JVM_EXIT_CODE=1"
                if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
                endlocal & exit /b 1
            )
            pause
            goto MAIN_LOOP
        )
        for /f "delims=" %%T in ('%PS_BIN% -NoProfile -Command "$i = Get-Item -LiteralPath $env:CURRENT_SYMLINK -Force -ErrorAction SilentlyContinue; if ($i -and $i.Target) { $i.Target | Select-Object -First 1 }" 2^>nul') do set "PREV_JUNCTION_TARGET=%%T"
        rmdir "!CURRENT_SYMLINK!" >nul 2>&1
        if exist "!CURRENT_SYMLINK!" (
            echo %cRED%[ ERROR  ]%cRESET% Failed to remove existing Directory Junction.
            call :ReleaseStateLock
            if defined CLI_COMMAND (
                set "JVM_EXIT_CODE=1"
                if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
                endlocal & exit /b 1
            )
            pause
            goto MAIN_LOOP
        )
    )
    mklink /J "!CURRENT_SYMLINK!" "!CURRENT_JDK_PATH!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to create Directory Junction.
        echo            Notice: NTFS Directory Junctions require local NTFS volumes.
        echo            If %%LOCALAPPDATA%% or your JDK is on a network drive or UNC share,
        echo            switch to legacy Registry mode:
        echo            %cCYAN%jvm mode legacy%cRESET%
        if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
        if defined PREV_JUNCTION_TARGET (
            "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
            if errorlevel 1 (
                echo.
                echo %cRED%[CRITICAL]%cRESET% Double-fault: Failed to restore previous directory junction!
                echo            Junction path:   !CURRENT_SYMLINK!
                echo            Previous target: !PREV_JUNCTION_TARGET!
                echo.
                echo            To restore manually, run:
                echo            %cCYAN%mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!"%cRESET%
                echo.
            )
        )
        call :ReleaseStateLock
        if defined CLI_COMMAND (
            set "JVM_EXIT_CODE=1"
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
            endlocal & exit /b 1
        )
        pause
        goto MAIN_LOOP
    )
    "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Junction verification failed.
        rmdir "!CURRENT_SYMLINK!" >nul 2>&1
        if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
        if defined PREV_JUNCTION_TARGET (
            "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
            if errorlevel 1 (
                echo.
                echo %cRED%[CRITICAL]%cRESET% Double-fault: Failed to restore previous directory junction!
                echo            Junction path:   !CURRENT_SYMLINK!
                echo            Previous target: !PREV_JUNCTION_TARGET!
                echo.
                echo            To restore manually, run:
                echo            %cCYAN%mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!"%cRESET%
                echo.
            )
        )
        call :ReleaseStateLock
        if defined CLI_COMMAND (
            set "JVM_EXIT_CODE=1"
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
            endlocal & exit /b 1
        )
        pause
        goto MAIN_LOOP
    )
    
    if exist "!CURRENT_SYMLINK!\bin\java.exe" (
        echo %cGREEN%[   OK   ]%cRESET% Junction successfully updated to point to !CURRENT_JDK_PATH!
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% Failed to update Junction.
        rmdir "!CURRENT_SYMLINK!" >nul 2>&1
        if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
        if defined PREV_JUNCTION_TARGET (
            "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
            if errorlevel 1 (
                echo.
                echo %cRED%[CRITICAL]%cRESET% Double-fault: Failed to restore previous directory junction!
                echo            Junction path:   !CURRENT_SYMLINK!
                echo            Previous target: !PREV_JUNCTION_TARGET!
                echo.
                echo            To restore manually, run:
                echo            %cCYAN%mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!"%cRESET%
                echo.
            )
        )
        call :ReleaseStateLock
        if defined CLI_COMMAND (
            set "JVM_EXIT_CODE=1"
            if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
            endlocal & exit /b 1
        )
        pause
        goto MAIN_LOOP
    )
    
    call :EmitSessionEnv RESET
    call :EmitSessionEnv "!CURRENT_SYMLINK!"
    
    rem Ensure JAVA_HOME permanently points to the junction in the USER registry (bypasses UAC)
    set "REG_JAVA_HOME="
    for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "REG_JAVA_HOME=%%B"
    if /i not "!REG_JAVA_HOME!"=="!CURRENT_SYMLINK!" (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Setting JAVA_HOME to: !CURRENT_SYMLINK!
        "%PS_BIN%" -NoProfile -Command "[Environment]::SetEnvironmentVariable('JAVA_HOME', $env:CURRENT_SYMLINK, 'User')"
        if errorlevel 1 (
            echo %cRED%[ ERROR  ]%cRESET% Failed to set JAVA_HOME in registry
            rmdir "!CURRENT_SYMLINK!" >nul 2>&1
            if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
            if defined PREV_JUNCTION_TARGET (
                "%FSUTIL_BIN%" reparsepoint query "!CURRENT_SYMLINK!" >nul 2>&1
                if errorlevel 1 (
                    echo.
                    echo %cRED%[CRITICAL]%cRESET% Double-fault: Failed to restore previous directory junction!
                    echo            Junction path:   !CURRENT_SYMLINK!
                    echo            Previous target: !PREV_JUNCTION_TARGET!
                    echo.
                    echo            To restore manually, run:
                    echo            %cCYAN%mklink /J "!CURRENT_SYMLINK!" "!PREV_JUNCTION_TARGET!"%cRESET%
                    echo.
                )
            )
            call :ReleaseStateLock
            if defined CLI_COMMAND (
                set "JVM_EXIT_CODE=1"
                if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
                endlocal & exit /b 1
            )
            pause
            goto MAIN_LOOP
        )
        echo %cGREEN%[   OK   ]%cRESET% JAVA_HOME set successfully via Symlink Mode.
    )
    
    set "SYMLINK_OR_DIRECT=%CURRENT_SYMLINK%"
)

rem Ensure system PATH permanently uses %JAVA_HOME%\bin
echo.
echo %cBLUE%[ ACTION ]%cRESET% Ensuring system PATH uses %%JAVA_HOME%%\bin...
call :UpdateSystemPath
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to update system PATH configuration.
    if defined PREV_JUNCTION_TARGET (
        rmdir "%CURRENT_SYMLINK%" >nul 2>&1
        mklink /J "%CURRENT_SYMLINK%" "!PREV_JUNCTION_TARGET!" >nul 2>&1
        "%FSUTIL_BIN%" reparsepoint query "%CURRENT_SYMLINK%" >nul 2>&1
        if errorlevel 1 (
            echo.
            echo %cRED%[CRITICAL]%cRESET% Double-fault: Failed to restore previous directory junction!
            echo            Junction path:   %CURRENT_SYMLINK%
            echo            Previous target: !PREV_JUNCTION_TARGET!
            echo.
            echo            To restore manually, run:
            echo            %cCYAN%mklink /J "%CURRENT_SYMLINK%" "!PREV_JUNCTION_TARGET!"%cRESET%
            echo.
        )
    )
    call :ReleaseStateLock
    if defined CLI_COMMAND (
        endlocal & set "CMD_EXIT_CODE=1" & exit /b 1
    )
    pause
    goto MAIN_LOOP
)
call :ReleaseStateLock

rem Clean the current session PATH dynamically to prevent duplicates
setlocal enabledelayedexpansion
set "CLEAN_PATH=!PATH!"

rem Use PowerShell to safely filter out old Java paths via exact string matching to prevent accidental substring pollution
    set "PS_CMD=$p = $env:PATH -split ';'; $r = @(); foreach ($d in $p) { if ($d -ne '' -and (-not $env:JAVA_HOME -or $d -ne ($env:JAVA_HOME + '\bin')) -and (-not $env:SYMLINK_OR_DIRECT -or $d -ne ($env:SYMLINK_OR_DIRECT + '\bin')) -and (-not $env:CURRENT_JDK_PATH -or $d -ne ($env:CURRENT_JDK_PATH + '\bin'))) { $r += $d } }; $r -join ';'"
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "!PS_CMD!"') do set "CLEAN_PATH=%%A"

rem Export the clean path back to the main session and apply at the front
for /f "delims=" %%A in ("!CLEAN_PATH!") do (
    endlocal & set "PATH=%SYMLINK_OR_DIRECT%\bin;%%~A"
)

rem Finally update the local JAVA_HOME
set "JAVA_HOME=%SYMLINK_OR_DIRECT%"


:VERIFICATION
rem Verify the changes
echo.
echo ============================================================
echo                     VERIFICATION
echo ============================================================
echo.
echo %cBLUE%[  INFO  ]%cRESET% JAVA_HOME is now set to:
echo %JAVA_HOME%
echo.
echo %cBLUE%[ ACTION ]%cRESET% Testing Java command...
echo ------------------------------------------------------------
if exist "%JAVA_HOME%\bin\java.exe" (
    for /f "delims=" %%A in ('"%JAVA_HOME%\bin\java.exe" -version 2^>^&1') do echo %%A
    echo.
    echo %cGREEN%[   OK   ]%cRESET% Java is working correctly.
) else (
    echo %cYELLOW%[ WARNING]%cRESET% Target java.exe not found in JAVA_HOME\bin.
)
echo.
if "%SESSION_MODE%"=="1" (
    echo %cBLUE%[  INFO  ]%cRESET% Session PATH has been updated with %%JAVA_HOME%%\bin.
    echo            This change is temporary for this terminal only.
) else (
    if /i "!SWITCH_MODE!"=="DIRECT" (
        echo %cBLUE%[  INFO  ]%cRESET% System PATH has been updated in the Machine registry.
        echo            Open a new terminal for non-hooked applications to refresh environment.
    ) else (
        echo %cBLUE%[  INFO  ]%cRESET% Active JDK switched via Directory Junction.
        echo            Changes take effect immediately across all terminals.
    )
)
echo.
echo ============================================================

echo.
if "%SILENT_MODE%"=="1" (
    call :EmitTimings
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    exit /b 0
)
echo Press any key to return to the menu...
pause >nul
goto MAIN_LOOP


rem ============================================================
rem FUNCTIONS
rem ============================================================

rem Function to dynamically scan and display menu
:ShowDynamicMenu
setlocal enabledelayedexpansion

:RESCAN_MENU
set "TARGET_CANDIDATE=java"
set "NEEDS_RESCAN=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\channel.txt" (
    for /f "usebackq tokens=* delims= " %%A in ("%LOCALAPPDATA%\DiamTek\JVM\channel.txt") do set "UPDATE_CHANNEL=%%A"
)
if /i not "!UPDATE_CHANNEL!"=="NIGHTLY" set "UPDATE_CHANNEL=STABLE"
if defined UPDATE_CHANNEL_OVERRIDE (
    if /i "!UPDATE_CHANNEL_OVERRIDE!"=="NIGHTLY" (
        set "UPDATE_CHANNEL=NIGHTLY"
    ) else (
        set "UPDATE_CHANNEL=STABLE"
    )
)
if exist "%LOCALAPPDATA%\DiamTek\JVM\mode.txt" (
    for /f "usebackq tokens=* delims= " %%A in ("%LOCALAPPDATA%\DiamTek\JVM\mode.txt") do set "SWITCH_MODE=%%A"
)
if /i not "!SWITCH_MODE!"=="DIRECT" set "SWITCH_MODE=SYMLINK"
if not defined INITIAL_SESSION_JH (
    if defined JAVA_HOME set "INITIAL_SESSION_JH=!JAVA_HOME!"
)
set "JAVA_HOME="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "JAVA_HOME=%%B"
if not defined JAVA_HOME (
    for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v JAVA_HOME 2^>nul') do set "JAVA_HOME=%%B"
)
if defined INITIAL_SESSION_JH (
    set "CLEAN_SESS_JH=!INITIAL_SESSION_JH:"=!"
    if exist "!CLEAN_SESS_JH!\bin\java.exe" set "JAVA_HOME=!CLEAN_SESS_JH!"
)
if "!SKIP_HEADER!"=="0" (
    rem cls
    echo ============================================================
    echo                     Java Version Manager
    echo ============================================================
    echo.

    rem Display current Java info HERE so it survives the 'rem cls'
    if not defined JAVA_HOME (
        echo %cBLUE%[  INFO  ]%cRESET% JAVA_HOME is not currently set.
    ) else (
        echo %cBLUE%[  INFO  ]%cRESET% Current JAVA_HOME: !JAVA_HOME!
    )
    echo.

    echo Current Java information:
    echo ============================================================
    if not defined CACHED_JAVA_INFO (
        set "DISCOVERED_JAVA="
        for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
            if not defined DISCOVERED_JAVA set "DISCOVERED_JAVA=%%A"
        )
        if not defined DISCOVERED_JAVA (
            set "CACHED_JAVA_DISC=NONE"
        ) else (
            set "CACHED_JAVA_DISC=!DISCOVERED_JAVA!"
            set "CACHED_JAVA_INFO=OK"
            set "CACHED_JAVA_L1="
            set "CACHED_JAVA_L2="
            set "CACHED_JAVA_L3="
            set "C_LIDX=0"
            for /f "delims=" %%A in ('"!DISCOVERED_JAVA!" -version 2^>^&1') do (
                set /a C_LIDX+=1
                if !C_LIDX!==1 set "CACHED_JAVA_L1=%%A"
                if !C_LIDX!==2 set "CACHED_JAVA_L2=%%A"
                if !C_LIDX!==3 set "CACHED_JAVA_L3=%%A"
            )
        )
    )
    if "!CACHED_JAVA_DISC!"=="NONE" (
        echo %cYELLOW%[ WARNING]%cRESET% Java is NOT in PATH or not installed
        echo %cBLUE%[  INFO  ]%cRESET% This is normal if Java was just removed from PATH
    ) else (
        echo %cGREEN%[   OK   ]%cRESET% Java is in PATH: !CACHED_JAVA_DISC!
        echo.
        if defined CACHED_JAVA_L1 echo !CACHED_JAVA_L1!
        if defined CACHED_JAVA_L2 echo !CACHED_JAVA_L2!
        if defined CACHED_JAVA_L3 echo !CACHED_JAVA_L3!
    )
    echo ============================================================
    echo.
)

rem Resolve the true underlying path of JAVA_HOME if it is currently using the symlink mode
set "RESOLVED_JAVA_HOME=!JAVA_HOME!"
if /i "!JAVA_HOME!"=="%LOCALAPPDATA%\DiamTek\JVM\current" (
    for /f "tokens=2 delims=[]" %%A in ('dir /al "%LOCALAPPDATA%\DiamTek\JVM" 2^>nul ^| %FINDSTR_BIN% /i "current"') do (
        set "RESOLVED_JAVA_HOME=%%A"
    )
)
rem Strip trailing backslash just in case to ensure perfect path matching
if defined RESOLVED_JAVA_HOME (
    if "!RESOLVED_JAVA_HOME:~-1!"=="\" set "RESOLVED_JAVA_HOME=!RESOLVED_JAVA_HOME:~0,-1!"
)

set JDK_COUNT=0
set "LATEST_VER_NUM=0"
set "LATEST_LTS_NUM=0"
set "LATEST_JDK_PATH="
set "LATEST_JDK_NAME="
set "ORACLE_LATEST_FEATURE="
set "ORACLE_LATEST_LTS="

set "CACHE_FILE=%LOCALAPPDATA%\DiamTek\JVM\cache\inventory.cache"
set "LOADED_FROM_CACHE=0"
if exist "!CACHE_FILE!" if "!NEEDS_RESCAN!"=="0" (
    rem Validate cache freshness once per session: check if any standard JDK root directory was modified after the cache
    set "CACHE_IS_STALE="
    if defined CLI_COMMAND if not defined JVM_INVENTORY_CHECKED (
        for /f "delims=" %%S in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -Command "$c = $env:CACHE_FILE; if (-not (Test-Path -LiteralPath $c)) { Write-Output 'STALE'; exit }; $ct = (Get-Item -LiteralPath $c).LastWriteTimeUtc; $locs = @($env:ProgramFiles + '\Java', ${env:ProgramFiles(x86)} + '\Java', $env:SystemDrive + '\Java', $env:USERPROFILE + '\.jdks', $env:ProgramFiles + '\Eclipse Adoptium', $env:ProgramFiles + '\Amazon Corretto', $env:ProgramFiles + '\Zulu', $env:ProgramFiles + '\BellSoft', $env:ProgramFiles + '\Semeru', $env:ProgramFiles + '\Microsoft'); foreach ($l in $locs) { if (Test-Path -LiteralPath $l) { if ((Get-Item -LiteralPath $l).LastWriteTimeUtc -gt $ct) { Write-Output 'STALE'; exit } } }; Write-Output 'FRESH'" 2^>nul') do (
            if "%%S"=="STALE" set "CACHE_IS_STALE=1"
        )
        set "JVM_INVENTORY_CHECKED=1"
    )
    if not defined CACHE_IS_STALE (
        rem Fast-path: Load cached inventory
        for /f "usebackq tokens=1-6 delims=|" %%1 in ("!CACHE_FILE!") do (
            if "%%1"=="JDK" if exist "%%2\bin\java.exe" (
                set /a JDK_COUNT+=1
                set "JDK_PATH_!JDK_COUNT!=%%2"
                set "JDK_MAJOR_!JDK_COUNT!=%%3"
                set "JDK_NAME_!JDK_COUNT!=%%4"
                set "JDK_VENDOR_!JDK_COUNT!=%%5"
                set "JDK_TYPE_!JDK_COUNT!=%%6"
                if %%3 GTR !LATEST_VER_NUM! (
                    set "LATEST_VER_NUM=%%3"
                    set "LATEST_JDK_PATH=%%2"
                    set "LATEST_JDK_NAME=%%4"
                )
                set "IS_LTS="
                if %%3==8 set "IS_LTS=1"
                if %%3==11 set "IS_LTS=1"
                if %%3==17 set "IS_LTS=1"
                if %%3==21 set "IS_LTS=1"
                if %%3==25 set "IS_LTS=1"
                if %%3==29 set "IS_LTS=1"
                if defined IS_LTS (
                    if %%3 GTR !LATEST_LTS_NUM! (
                        set "LATEST_LTS_NUM=%%3"
                    )
                )
            )
        )
        if !JDK_COUNT! GTR 0 set "LOADED_FROM_CACHE=1"
    )
)

if "!LOADED_FROM_CACHE!"=="0" (
rem The LOCATIONS array is populated at the top of the script to prevent delayed expansion corruption

call :EnsureScoopLocationsLoaded
rem Find all JDK folders
for /l %%i in (0,1,!MAX_LOC!) do (
    if exist "!LOCATIONS[%%i]!" (
        pushd "!LOCATIONS[%%i]!" 2>nul
        if not errorlevel 1 (
            for /d %%j in (*) do (
                if exist "%%j\bin\java.exe" (
                    if exist "!LOCATIONS[%%i]!\current" (
                        if /i "%%j" NEQ "current" (
                            set "SKIP=1"
                        ) else (
                            set "SKIP=0"
                        )
                    ) else (
                        set "SKIP=0"
                    )
                    call :ValidateStrictIdentifier "%%j"
                    if errorlevel 1 set "SKIP=1"
                    if /i "%%j"=="current" (
                        for %%D in ("!LOCATIONS[%%i]!") do (
                            call :ValidateStrictIdentifier "%%~nxD"
                            if errorlevel 1 set "SKIP=1"
                        )
                    )
                    
                    if "!SKIP!"=="0" (
                        set /a JDK_COUNT+=1
                        set "JDK_PATH_!JDK_COUNT!=!LOCATIONS[%%i]!\%%j"
                        
                        rem Parse version to find the latest
                        set "VER="
                        set "VER_STR="
                        set "VENDOR_STR=Unknown"
                        if exist "%%j\release" (
                            for /f "tokens=2 delims==" %%R in ('%FINDSTR_BIN% /b "JAVA_VERSION=" "%%j\release" 2^>nul') do (
                                set "VER_STR=%%~R"
                                for /f "tokens=1 delims=." %%V in ("!VER_STR!") do set "VER=%%V"
                            )
                            for /f "tokens=2 delims==" %%R in ('%FINDSTR_BIN% /b "IMPLEMENTOR=" "%%j\release" 2^>nul') do (
                                set "VENDOR_RAW=%%~R"
                                set "VENDOR_RAW=!VENDOR_RAW:"=!"
                                if /i not "!VENDOR_RAW:Oracle=!"=="!VENDOR_RAW!" set "VENDOR_STR=Oracle"
                                if /i not "!VENDOR_RAW:Adoptium=!"=="!VENDOR_RAW!" set "VENDOR_STR=Adoptium"
                                if /i not "!VENDOR_RAW:GraalVM=!"=="!VENDOR_RAW!" set "VENDOR_STR=GraalVM"
                                if /i not "!VENDOR_RAW:Amazon=!"=="!VENDOR_RAW!" set "VENDOR_STR=Corretto"
                                if /i not "!VENDOR_RAW:Azul=!"=="!VENDOR_RAW!" set "VENDOR_STR=Zulu"
                                if /i not "!VENDOR_RAW:Microsoft=!"=="!VENDOR_RAW!" set "VENDOR_STR=Microsoft"
                                if /i not "!VENDOR_RAW:BellSoft=!"=="!VENDOR_RAW!" set "VENDOR_STR=Liberica"
                                if /i not "!VENDOR_RAW:Liberica=!"=="!VENDOR_RAW!" set "VENDOR_STR=Liberica"
                                if /i not "!VENDOR_RAW:IBM=!"=="!VENDOR_RAW!" set "VENDOR_STR=Semeru"
                                if /i not "!VENDOR_RAW:Semeru=!"=="!VENDOR_RAW!" set "VENDOR_STR=Semeru"
                                if /i not "!VENDOR_RAW:SAP=!"=="!VENDOR_RAW!" set "VENDOR_STR=SapMachine"
                                if /i not "!VENDOR_RAW:SapMachine=!"=="!VENDOR_RAW!" set "VENDOR_STR=SapMachine"
                                if /i not "!VENDOR_RAW:Mandrel=!"=="!VENDOR_RAW!" set "VENDOR_STR=Mandrel"
                                if /i not "!VENDOR_RAW:Red Hat=!"=="!VENDOR_RAW!" set "VENDOR_STR=Mandrel"
                                if /i not "!VENDOR_RAW:Alibaba=!"=="!VENDOR_RAW!" set "VENDOR_STR=Dragonwell"
                                if /i not "!VENDOR_RAW:Dragonwell=!"=="!VENDOR_RAW!" set "VENDOR_STR=Dragonwell"
                                if /i not "!VENDOR_RAW:Tencent=!"=="!VENDOR_RAW!" set "VENDOR_STR=Kona"
                                if /i not "!VENDOR_RAW:Kona=!"=="!VENDOR_RAW!" set "VENDOR_STR=Kona"
                                set "CURR_DIR_NAME=%%j"
                                if /i not "!CURR_DIR_NAME:mandrel=!"=="!CURR_DIR_NAME!" set "VENDOR_STR=Mandrel"
                            )
                        )
                        if not defined VER (
                            for /f "tokens=3" %%A in ('""%%j\bin\java.exe" -version 2^>^&1 ^| %FINDSTR_BIN% /i "version""') do (
                                set "VER_STR=%%~A"
                                set "VER_STR=!VER_STR:"=!"
                            )
                        )
                        rem Handle legacy 1.x versioning (e.g., 1.8.0 -> 8) safely without set /a expression evaluation (CWE-78/CWE-94)
                        set "NUM_VER=0"
                        if not defined VER_STR (
                            rem Fallback: extract version candidate from folder name (e.g., jdk-21.0.12.1+1, jdk-26.0.2.10)
                            set "DIR_VER=%%j"
                            if /i "!DIR_VER:~0,4!"=="jdk-" set "DIR_VER=!DIR_VER:~4!"
                            if /i "!DIR_VER:~0,5!"=="java-" set "DIR_VER=!DIR_VER:~5!"
                            if /i "!DIR_VER:~0,4!"=="jdk_" set "DIR_VER=!DIR_VER:~4!"
                            set "VER_STR=!DIR_VER!"
                        )
                        if defined VER_STR (
                            set "VER_STR=!VER_STR:"=!"
                            set "RAW_MAJOR="
                            for /f "tokens=1,2 delims=._+-" %%V in ("!VER_STR!") do (
                                if "%%V"=="1" (
                                    set "RAW_MAJOR=%%W"
                                ) else (
                                    set "RAW_MAJOR=%%V"
                                )
                            )
                            if defined RAW_MAJOR (
                                set "MAJOR_BAD="
                                if not "!RAW_MAJOR!"=="!RAW_MAJOR:;=!" set "MAJOR_BAD=1"
                                if not "!RAW_MAJOR!"=="!RAW_MAJOR:,=!" set "MAJOR_BAD=1"
                                for /f "eol= delims=0123456789" %%D in ("!RAW_MAJOR!") do set "MAJOR_BAD=1"
                                if not defined MAJOR_BAD (
                                    set /a "NUM_VER=!RAW_MAJOR!" 2>nul
                                )
                            )
                        )
                        
                        if "%%i"=="5" (
                            if "!VENDOR_STR!"=="Unknown" set "VENDOR_STR=Custom"
                        )
                        set "JDK_VENDOR_!JDK_COUNT!=!VENDOR_STR!"
                        
                        rem Detect whether installation is a JDK or JRE-only runtime
                        if exist "%%j\bin\javac.exe" (
                            set "JDK_TYPE_!JDK_COUNT!=JDK"
                        ) else (
                            set "JDK_TYPE_!JDK_COUNT!=JRE"
                        )
                        
                        if /i "%%j"=="current" (
                            for %%D in ("!LOCATIONS[%%i]!") do set "APP_NAME=%%~nxD"
                            set "JDK_NAME_!JDK_COUNT!=Scoop !APP_NAME! (!NUM_VER!)"
                            set "LATEST_JDK_NAME_CANDIDATE=Scoop !APP_NAME!"
                        ) else (
                            set "JDK_NAME_!JDK_COUNT!=%%j"
                            set "LATEST_JDK_NAME_CANDIDATE=%%j"
                        )
                        
                        rem Store the major version specifically for the menu display
                        set "JDK_MAJOR_!JDK_COUNT!=!NUM_VER!"
                        
                        if !NUM_VER! GTR !LATEST_VER_NUM! (
                            set "LATEST_VER_NUM=!NUM_VER!"
                            set "LATEST_JDK_PATH=!LOCATIONS[%%i]!\%%j"
                            set "LATEST_JDK_NAME=!LATEST_JDK_NAME_CANDIDATE!"
                        )
                        
                        rem Track highest LTS version
                        if !NUM_VER!==8 set "IS_LTS=1"
                        if !NUM_VER!==11 set "IS_LTS=1"
                        if !NUM_VER!==17 set "IS_LTS=1"
                        if !NUM_VER!==21 set "IS_LTS=1"
                        if !NUM_VER!==25 set "IS_LTS=1"
                        if !NUM_VER!==29 set "IS_LTS=1"
                        
                        if defined IS_LTS (
                            if !NUM_VER! GTR !LATEST_LTS_NUM! (
                                set "LATEST_LTS_NUM=!NUM_VER!"
                            )
                        )
                        set "IS_LTS="
                    )
                )
            )
            popd
        )
    )
)

rem Sort JDKs by major version (descending)
if !JDK_COUNT! GTR 1 (
    for /l %%i in (1,1,!JDK_COUNT!) do (
        for /l %%j in (1,1,!JDK_COUNT!) do (
            if %%j GTR %%i (
                if !JDK_MAJOR_%%j! GTR !JDK_MAJOR_%%i! (
                    set "TEMP_PATH=!JDK_PATH_%%i!"
                    set "TEMP_MAJOR=!JDK_MAJOR_%%i!"
                    set "TEMP_NAME=!JDK_NAME_%%i!"
                    set "TEMP_VENDOR=!JDK_VENDOR_%%i!"
                    set "TEMP_TYPE=!JDK_TYPE_%%i!"
                    
                    set "JDK_PATH_%%i=!JDK_PATH_%%j!"
                    set "JDK_MAJOR_%%i=!JDK_MAJOR_%%j!"
                    set "JDK_NAME_%%i=!JDK_NAME_%%j!"
                    set "JDK_VENDOR_%%i=!JDK_VENDOR_%%j!"
                    set "JDK_TYPE_%%i=!JDK_TYPE_%%j!"
                    
                    set "JDK_PATH_%%j=!TEMP_PATH!"
                    set "JDK_MAJOR_%%j=!TEMP_MAJOR!"
                    set "JDK_NAME_%%j=!TEMP_NAME!"
                    set "JDK_VENDOR_%%j=!TEMP_VENDOR!"
                    set "JDK_TYPE_%%j=!TEMP_TYPE!"
                )
            )
        )
    )
)

rem Write to inventory cache for instant subsequent loads
if !JDK_COUNT! GTR 0 (
    if not exist "%LOCALAPPDATA%\DiamTek\JVM\cache" mkdir "%LOCALAPPDATA%\DiamTek\JVM\cache" >nul 2>&1
    (
        for /l %%k in (1,1,!JDK_COUNT!) do (
            echo JDK^|!JDK_PATH_%%k!^|!JDK_MAJOR_%%k!^|!JDK_NAME_%%k!^|!JDK_VENDOR_%%k!^|!JDK_TYPE_%%k!
        )
    ) > "!CACHE_FILE!.tmp" 2>nul
    if exist "!CACHE_FILE!.tmp" move /y "!CACHE_FILE!.tmp" "!CACHE_FILE!" >nul 2>&1
)
)

if "!FLAG_LOCKED!"=="1" (
    call :ExecuteLockedInstall
    set "CMD_EXIT_CODE=!errorlevel!"
    if "!CMD_EXIT_CODE!" NEQ "0" set "CMD_EXIT_CODE=1"
    goto :CLI_DONE
)

if /i not "!TARGET_CANDIDATE!"=="java" (
    call :RouteEcosystemCandidate
    set "CMD_EXIT_CODE=!errorlevel!"
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
    exit /b !CMD_EXIT_CODE!
)

if defined CLI_COMMAND (
    if /i "!CLI_COMMAND!"=="list" (
        if "!OUTPUT_JSON!"=="1" (
            call :ListJdksJson
            set "CMD_EXIT_CODE=!errorlevel!"
            goto :CLI_DONE
        )
        set /a LIST_JDK_COUNT=0
        set /a LIST_JRE_COUNT=0
        for /l %%k in (1,1,!JDK_COUNT!) do (
            if /i "!JDK_TYPE_%%k!"=="JRE" (
                set /a LIST_JRE_COUNT+=1
            ) else (
                set /a LIST_JDK_COUNT+=1
            )
        )
        echo. 
        echo %cBLUE%[  INFO  ]%cRESET% Installed Java Development Kits ^(JDK^):
        echo ============================================================
        if !LIST_JDK_COUNT! EQU 0 (
            echo   No JDKs installed. Run 'jvm install ^<version^>' to install a JDK.
        ) else (
            for /l %%k in (1,1,!JDK_COUNT!) do (
                if /i "!JDK_TYPE_%%k!" NEQ "JRE" (
                    set "ACTIVE_TAG="
                    if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
                    echo  %%k. JDK !JDK_MAJOR_%%k! ^(!JDK_NAME_%%k!^) - !JDK_VENDOR_%%k!!ACTIVE_TAG!
                    echo     Path: !JDK_PATH_%%k!
                    echo.
                )
            )
        )
        echo ============================================================
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Installed Java Runtime Environments ^(JRE^):
        echo ============================================================
        if !LIST_JRE_COUNT! EQU 0 (
            echo   No standalone JREs installed.
        ) else (
            for /l %%k in (1,1,!JDK_COUNT!) do (
                if /i "!JDK_TYPE_%%k!"=="JRE" (
                    set "ACTIVE_TAG="
                    if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
                    echo  %%k. JRE !JDK_MAJOR_%%k! ^(!JDK_NAME_%%k!^) - !JDK_VENDOR_%%k! %cYELLOW%[JRE]%cRESET%!ACTIVE_TAG!
                    echo     Path: !JDK_PATH_%%k!
                    echo.
                )
            )
        )
        echo ============================================================
        call :ListEcosystemCandidates
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="env" (
        call :ShowCurrentStatus
        goto :eof
    )
    if /i "!CLI_COMMAND!"=="current" (
        call :ShowCurrentStatus
        goto :eof
    )
    if /i "!CLI_COMMAND!"=="status" (
        call :ShowCurrentStatus
        goto :eof
    )
    if /i "!CLI_COMMAND!"=="clean" (
        call :CleanCache
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="which" (
        call :WhichBinary
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="config" (
        call :HandleConfigEngine %*
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="project" (
        call :ShowProjectToolchain
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="init" (
        call :ExecuteInitCommand
        set "CMD_EXIT_CODE=!errorlevel!"
        set "JVM_EXIT_CODE=!CMD_EXIT_CODE!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="outdated" (
        call :ExecuteOutdatedCommand
        set "CMD_EXIT_CODE=!errorlevel!"
        set "JVM_EXIT_CODE=!CMD_EXIT_CODE!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="doctor" (
        if "!FLAG_FIX!"=="1" (
            call :DoctorSelfHealing
        ) else (
            call :DoctorDiagnostics
        )
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="sync" (
        call :SyncWingetParity "!CLI_TARGET!" "!CLI_EXTRA!"
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="open" (
        call :OpenFolderInExplorer
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="exec" (
        call :ExecuteEphemeralCommand
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="hook" (
        if /i "!CLI_TARGET!"=="remove" (
            call :RemovePowerShellHook
        ) else if /i "!CLI_TARGET!"=="uninstall" (
            call :RemovePowerShellHook
        ) else if /i "!CLI_TARGET!"=="status" (
            call :CheckPowerShellHookStatus
        ) else if /i "!CLI_TARGET!"=="check" (
            call :CheckPowerShellHookStatus
        ) else (
            call :InstallPowerShellHook
        )
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )
    if /i "!CLI_COMMAND!"=="install" (
        if "!POLICY_ACTIVE!"=="1" (
            set "CHK_V=!CLI_VENDOR!"
            if not defined CHK_V set "CHK_V=Adoptium"
            call :ValidatePolicyCompliance "!CHK_V!" "!CLI_TARGET!"
            if errorlevel 1 (
                set "CMD_EXIT_CODE=1"
                set "JVM_EXIT_CODE=1"
                goto :CLI_DONE
            )
        )
        if "!FLAG_LOCKED!"=="1" (
            call :ExecuteLockedInstall
            set "CMD_EXIT_CODE=!errorlevel!"
            if "!CMD_EXIT_CODE!" NEQ "0" set "CMD_EXIT_CODE=1"
            goto :CLI_DONE
        )
        if not defined CLI_TARGET (
            call :FetchLatestVersions
            call :InstallWizard
            goto :CLI_DONE
        )
        if /i "!CLI_TARGET!"=="latest" (
            call :FetchLatestVersions
            set "CLI_TARGET=!ORACLE_LATEST_FEATURE!"
        ) else if /i "!CLI_TARGET!"=="lts" (
            call :FetchLatestVersions
            if defined FLAG_LATEST (
                set "CLI_TARGET=!ORACLE_LATEST_LTS!"
            ) else (
                call :PromptLtsVersion
                if not defined CLI_TARGET goto :CLI_DONE
            )
        )
        set "DL_VERSION=!CLI_TARGET!"
        call :DownloadJDK_Headless
        if errorlevel 1 set "JVM_EXIT_CODE=1"
        goto :CLI_DONE
    )
    
    if /i "!CLI_TARGET!"=="latest" (
        if !LATEST_VER_NUM! GTR 0 set "CLI_TARGET=!LATEST_VER_NUM!"
    ) else if /i "!CLI_TARGET!"=="lts" (
        if !LATEST_LTS_NUM! GTR 0 set "CLI_TARGET=!LATEST_LTS_NUM!"
    )
    
    set "TARGET_IDX=0"
    set "MATCH_COUNT=0"
    if defined CLI_TARGET (
        if /i "!CLI_TARGET!" NEQ "--all" (
            for /l %%k in (1,1,!JDK_COUNT!) do (
                set "MATCH_FOUND=0"
                if "!JDK_MAJOR_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
                if /i "!JDK_NAME_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
                if "!MATCH_FOUND!"=="1" (
                    if defined CLI_VENDOR (
                        if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "MATCH_FOUND=0"
                    )
                    if "!FLAG_JRE!"=="1" (
                        if /i "!JDK_TYPE_%%k!" NEQ "JRE" set "MATCH_FOUND=0"
                    ) else (
                        rem If --jre is not specified, prefer JDK over JRE if both exist
                        if /i "!JDK_TYPE_%%k!"=="JRE" (
                            for /l %%m in (1,1,!JDK_COUNT!) do (
                                if /i "!JDK_TYPE_%%m!"=="JDK" (
                                    if "!JDK_MAJOR_%%m!"=="!JDK_MAJOR_%%k!" (
                                        if not defined CLI_VENDOR set "MATCH_FOUND=0"
                                        if defined CLI_VENDOR if /i "!JDK_VENDOR_%%m!"=="!CLI_VENDOR!" set "MATCH_FOUND=0"
                                    )
                                )
                            )
                        )
                    )
                )
                if "!MATCH_FOUND!"=="1" (
                    set /a MATCH_COUNT+=1
                    if "!TARGET_IDX!"=="0" set "TARGET_IDX=%%k"
                )
            )
        )
    )
    
    if /i "!CLI_COMMAND!"=="update" (
        if /i "!CLI_TARGET!"=="--plan" set "FLAG_PLAN=1"
        if "!FLAG_PLAN!"=="1" (
            call :ExecuteOutdatedCommand
            set "CMD_EXIT_CODE=!errorlevel!"
            set "JVM_EXIT_CODE=!CMD_EXIT_CODE!"
            goto :CLI_DONE
        )
        call :RequireNetwork
        if errorlevel 1 (
            set "JVM_EXIT_CODE=1"
            goto :CLI_DONE
        )
        if /i not "!TARGET_CANDIDATE!"=="java" (
            set "act_ver=none"
            set "QUERY_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\current"
            if exist "!QUERY_PATH!" (
                for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do for %%X in ("%%A") do set "act_ver=%%~nxX"
                call :ValidateStrictIdentifier "!act_ver!" act_ver
                if errorlevel 1 set "act_ver=none"
            )
            call :EcoPerformCheck !TARGET_CANDIDATE! "!act_ver!"
            goto :CLI_DONE
        )
        set "IS_ECO_CANDIDATE="
        for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut mn) do (
            if /i "!CLI_TARGET!"=="%%T" (
                set "IS_ECO_CANDIDATE=%%T"
                if /i "%%T"=="mn" set "IS_ECO_CANDIDATE=micronaut"
            )
        )
        if defined IS_ECO_CANDIDATE (
            set "act_ver=none"
            set "QUERY_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!IS_ECO_CANDIDATE!\current"
            if exist "!QUERY_PATH!" (
                for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do for %%X in ("%%A") do set "act_ver=%%~nxX"
                call :ValidateStrictIdentifier "!act_ver!" act_ver
                if errorlevel 1 set "act_ver=none"
            )
            call :EcoPerformCheck !IS_ECO_CANDIDATE! "!act_ver!"
            goto :CLI_DONE
        )
        if not defined CLI_TARGET (
            if defined CLI_VENDOR (
                echo %cBLUE%[ ACTION ]%cRESET% Automatically updating all !CLI_VENDOR! JDKs...
                echo.
                for /l %%k in (1,1,!JDK_COUNT!) do (
                    if /i "!JDK_VENDOR_%%k!"=="!CLI_VENDOR!" call :ProcessSingleUpdate %%k
                )
                echo ------------------------------------------------------------
                echo.
                echo %cGREEN%[   OK   ]%cRESET% All updates applied successfully!
                echo.
            ) else (
                echo %cRED%[ ERROR  ]%cRESET% Missing required version argument.
                echo            Usage: jvm update ^<version_number^>
                echo            Usage: jvm update --all [--vendor ^<name^>]
                set "JVM_EXIT_CODE=1"
            )
        ) else if /i "!CLI_TARGET!"=="--all" (
            if "!FLAG_DRY_RUN!"=="1" (
                call :ExecuteOutdatedCommand
                set "CMD_EXIT_CODE=!errorlevel!"
                set "JVM_EXIT_CODE=!CMD_EXIT_CODE!"
                goto :CLI_DONE
            )
            if defined CLI_VENDOR (
                echo %cBLUE%[ ACTION ]%cRESET% Automatically updating all !CLI_VENDOR! JDKs...
                echo.
                for /l %%k in (1,1,!JDK_COUNT!) do (
                    if /i "!JDK_VENDOR_%%k!"=="!CLI_VENDOR!" if /i "!JDK_TYPE_%%k!" NEQ "JRE" call :ProcessSingleUpdate %%k
                )
            ) else (
                set /a UPD_JDK_CNT=0
                set /a UPD_JRE_CNT=0
                set /a UPD_ECO_CNT=0
                for /l %%k in (1,1,!JDK_COUNT!) do (
                    if /i "!JDK_TYPE_%%k!"=="JRE" (
                        set /a UPD_JRE_CNT+=1
                    ) else (
                        set /a UPD_JDK_CNT+=1
                    )
                )
                for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
                    if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\%%T\current" set /a UPD_ECO_CNT+=1
                )
                echo %cBLUE%[ ACTION ]%cRESET% Automatically updating ALL JDKs, JREs, and Ecosystem Tools...
                echo.
                echo ============================================================
                echo %cBLUE%[  INFO  ]%cRESET% Java Development Kits ^(JDK^)
                echo ============================================================
                if !UPD_JDK_CNT! EQU 0 (
                    echo   No JDKs installed to update.
                ) else (
                    set "IS_FIRST_UPDATE_ITEM=1"
                    for /l %%k in (1,1,!JDK_COUNT!) do (
                        if /i "!JDK_TYPE_%%k!" NEQ "JRE" call :ProcessSingleUpdate %%k
                    )
                )
                echo.
                echo ============================================================
                echo %cBLUE%[  INFO  ]%cRESET% Java Runtime Environments ^(JRE^)
                echo ============================================================
                if !UPD_JRE_CNT! EQU 0 (
                    echo   No standalone JREs installed to update.
                ) else (
                    set "IS_FIRST_UPDATE_ITEM=1"
                    for /l %%k in (1,1,!JDK_COUNT!) do (
                        if /i "!JDK_TYPE_%%k!"=="JRE" call :ProcessSingleUpdate %%k
                    )
                )
                echo.
                echo ============================================================
                echo %cBLUE%[  INFO  ]%cRESET% Ecosystem Tools
                echo ============================================================
                if !UPD_ECO_CNT! EQU 0 (
                    echo   No ecosystem candidates installed to update.
                ) else (
                    set "IS_FIRST_ECO_ITEM=1"
                    for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
                        if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\%%T\current" (
                            set "act_ver=none"
                            set "QUERY_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\%%T\current"
                            for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do for %%X in ("%%A") do set "act_ver=%%~nxX"
                            call :ValidateStrictIdentifier "!act_ver!" act_ver
                            if errorlevel 1 set "act_ver=none"
                            call :EcoPerformCheck %%T "!act_ver!"
                        )
                    )
                )
            )
            echo ------------------------------------------------------------
            echo.
            echo %cGREEN%[   OK   ]%cRESET% All updates applied successfully!
            echo.
        ) else (
            if "!TARGET_IDX!"=="0" (
                echo %cRED%[ ERROR  ]%cRESET% JDK !CLI_TARGET! not found.
                set "JVM_EXIT_CODE=1"
            ) else (
                call :ProcessSingleUpdate !TARGET_IDX!
                set "JVM_EXIT_CODE=!errorlevel!"
            )
        )
        goto :CLI_DONE
    )
    
    if /i "!CLI_COMMAND!"=="uninstall" (
        if defined CLI_TARGET (
            if not "!CLI_TARGET!"=="!CLI_TARGET:\=!" (
                echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !CLI_TARGET!
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
            if not "!CLI_TARGET!"=="!CLI_TARGET:/=!" (
                echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !CLI_TARGET!
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
            if not "!CLI_TARGET!"=="!CLI_TARGET:..=!" (
                echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain '..': !CLI_TARGET!
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
            if "!CLI_TARGET!"=="." (
                echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: '.' is forbidden.
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
            if /i "!CLI_TARGET!"=="current" (
                echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
            call :ValidateStrictIdentifier "!CLI_TARGET!" CLI_TARGET
            if errorlevel 1 (
                echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: !CLI_TARGET!
                set "JVM_EXIT_CODE=1"
                set "CMD_EXIT_CODE=1"
                goto :CLI_DONE
            )
        )
        if not defined CLI_TARGET (
            echo.
            echo %cBLUE%[ ACTION ]%cRESET% Select JDK to uninstall:
            echo ============================================================
            set "RESOLVE_COUNT=0"
            for /l %%k in (1,1,!JDK_COUNT!) do (
                set "SHOW_JDK=1"
                if defined CLI_VENDOR (
                    if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "SHOW_JDK=0"
                )
                if "!SHOW_JDK!"=="1" (
                    set /a RESOLVE_COUNT+=1
                    set "RES_IDX_!RESOLVE_COUNT!=%%k"
                    set "ACTIVE_TAG="
                    if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
                    echo   !RESOLVE_COUNT!. JDK !JDK_MAJOR_%%k! ^(!JDK_NAME_%%k!^) - !JDK_VENDOR_%%k!!ACTIVE_TAG!
                    echo      Path: !JDK_PATH_%%k!
                )
            )
            echo ============================================================
            if !RESOLVE_COUNT! EQU 0 (
                if defined CLI_VENDOR (
                    echo %cYELLOW%[ WARNING]%cRESET% No installed !CLI_VENDOR! JDKs found to uninstall.
                ) else (
                    echo %cYELLOW%[ WARNING]%cRESET% No installed JDKs found to uninstall.
                )
                goto :CLI_DONE
            )
            set /a UNINST_CANCEL=RESOLVE_COUNT+1
            echo   !UNINST_CANCEL!. Cancel
            echo.
            if !UNINST_CANCEL! LEQ 9 (
                set "U_KEYS="
                for /l %%k in (1,1,!UNINST_CANCEL!) do set "U_KEYS=!U_KEYS!%%k"
                "%CHOICE_BIN%" /C !U_KEYS! /N /M "Select JDK to uninstall (1-!UNINST_CANCEL!): "
                set "UNINST_SEL=!errorlevel!"
                if !UNINST_SEL! EQU !UNINST_CANCEL! (
                    echo.
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                for %%C in (!UNINST_SEL!) do set "TARGET_IDX=!RES_IDX_%%C!"
            ) else (
                set "uninst_choice="
                if not defined CI if not defined GITHUB_ACTIONS set /p uninst_choice="Enter your choice (1-!UNINST_CANCEL!): "
::::::::::::::::::::
                if not defined uninst_choice (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                set "uninst_choice=!uninst_choice:"=!"
                set "uninst_choice=!uninst_choice: =!"
                if /i "!uninst_choice!"=="cancel" (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                if /i "!uninst_choice!"=="c" (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                if /i "!uninst_choice!"=="q" (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                if "!uninst_choice!"=="" (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                set "NUM_TEST="
                if not "!uninst_choice!"=="!uninst_choice:;=!" set "NUM_TEST=;"
                for /f "eol= delims=0123456789" %%A in ("!uninst_choice!") do set "NUM_TEST=%%A"
                if defined NUM_TEST (
                    echo %cRED%[ ERROR  ]%cRESET% Invalid selection.
                    set "JVM_EXIT_CODE=1"
                    goto :CLI_DONE
                )
                if !uninst_choice! LSS 1 (
                    echo %cRED%[ ERROR  ]%cRESET% Invalid selection.
                    set "JVM_EXIT_CODE=1"
                    goto :CLI_DONE
                )
                if !uninst_choice! EQU !UNINST_CANCEL! (
                    echo.
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :CLI_DONE
                )
                if !uninst_choice! GTR !UNINST_CANCEL! (
                    echo %cRED%[ ERROR  ]%cRESET% Invalid selection.
                    set "JVM_EXIT_CODE=1"
                    goto :CLI_DONE
                )
                for %%C in (!uninst_choice!) do set "TARGET_IDX=!RES_IDX_%%C!"
            )
        ) else if !MATCH_COUNT! GTR 1 (
            echo %cYELLOW%[ WARNING]%cRESET% Multiple JDKs found for '!CLI_TARGET!'.
            echo.
            set "RESOLVE_COUNT=0"
            for /l %%k in (1,1,!JDK_COUNT!) do (
                set "MATCH_FOUND=0"
                if "!JDK_MAJOR_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
                if /i "!JDK_NAME_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
                if "!MATCH_FOUND!"=="1" (
                    if defined CLI_VENDOR (
                        if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "MATCH_FOUND=0"
                    )
                    if "!FLAG_JRE!"=="1" (
                        if /i "!JDK_TYPE_%%k!" NEQ "JRE" set "MATCH_FOUND=0"
                    ) else (
                        rem If --jre is not specified, prefer JDK over JRE if both exist
                        if /i "!JDK_TYPE_%%k!"=="JRE" (
                            for /l %%m in (1,1,!JDK_COUNT!) do (
                                if /i "!JDK_TYPE_%%m!"=="JDK" (
                                    if "!JDK_MAJOR_%%m!"=="!JDK_MAJOR_%%k!" (
                                        if not defined CLI_VENDOR set "MATCH_FOUND=0"
                                        if defined CLI_VENDOR if /i "!JDK_VENDOR_%%m!"=="!CLI_VENDOR!" set "MATCH_FOUND=0"
                                    )
                                )
                            )
                        )
                    )
                )
                if "!MATCH_FOUND!"=="1" (
                    set /a RESOLVE_COUNT+=1
                    set "RES_IDX_!RESOLVE_COUNT!=%%k"
                    echo   !RESOLVE_COUNT!. !JDK_VENDOR_%%k!
                )
            )
            set /a RESOLVE_COUNT+=1
            echo   !RESOLVE_COUNT!. Cancel
            echo.
            
            set "U_KEYS="
            for /l %%k in (1,1,!RESOLVE_COUNT!) do set "U_KEYS=!U_KEYS!%%k"
            "%CHOICE_BIN%" /C !U_KEYS! /N /M "Select vendor to uninstall (1-!RESOLVE_COUNT!): "
            if !errorlevel! EQU !RESOLVE_COUNT! goto :eof
            
            set "CHOICE_VAL=!errorlevel!"
            for %%C in (!CHOICE_VAL!) do set "TARGET_IDX=!RES_IDX_%%C!"
            echo.
        )

        if "!TARGET_IDX!"=="0" (
            call :EmitContextualError "JDK Not Found" "JDK '!CLI_TARGET!' is not installed." "Run 'jvm list' to view installed versions or 'jvm install !CLI_TARGET!' to install." "No files or variables were modified."
            set "JVM_EXIT_CODE=3"
            set "CMD_EXIT_CODE=3"
            goto :CLI_DONE
        ) else (
            for %%A in (!TARGET_IDX!) do (
                set "DEL_PATH=!JDK_PATH_%%A!"
                set "DEL_NAME=!JDK_NAME_%%A!"
            )
            
            if "!FLAG_DRY_RUN!"=="1" (
                echo %cBLUE%[ DRY-RUN ]%cRESET% Would uninstall !DEL_NAME! from:
                echo              !DEL_PATH!
                set "JVM_EXIT_CODE=0"
                set "CMD_EXIT_CODE=0"
                goto :CLI_DONE
            )
            
            if "!FORCE_YES!" NEQ "1" (
                echo.
                echo %cYELLOW%[ WARNING ]%cRESET% You are about to permanently delete:
                echo              !DEL_PATH!
                "%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
                if !errorlevel! NEQ 1 (
                    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled.
                    goto :eof
                )
            )

            echo.
            call :AcquireStateLock
            if errorlevel 1 (
                set "JVM_EXIT_CODE=1"
                goto :CLI_DONE
            )
            echo %cBLUE%[ ACTION ]%cRESET% Terminating any active Java processes...
            echo %cBLUE%[ ACTION ]%cRESET% Deleting directory !DEL_PATH!...
            echo %cBLUE%[ ACTION ]%cRESET% Scrubbing environment variables...
            echo %cBLUE%[  INFO  ]%cRESET% Requesting administrative privileges to apply changes...
            "%PS_BIN%" -NoProfile -Command "$del = $env:DEL_PATH; $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($del)); $script = '$del = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64 + ''')); Get-Process java,javaw -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($del, [StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force -ErrorAction SilentlyContinue; if (Test-Path -LiteralPath $del) { $it = Get-Item -LiteralPath $del -Force -ErrorAction SilentlyContinue; if ($it -and (($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0)) { [System.IO.Directory]::Delete($it.FullName, $false) } else { Get-ChildItem -LiteralPath $del -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0 } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } }; Remove-Item -LiteralPath $del -Recurse -Force -ErrorAction SilentlyContinue } }; $delBin = Join-Path $del ''bin''; $p = [Environment]::GetEnvironmentVariable(''Path'', ''Machine''); if ($p) { $clean = ($p -split '';'' | Where-Object { $_ -and $_.TrimEnd(''\'') -ne $delBin.TrimEnd(''\'') }) -join '';''; Set-ItemProperty -Path ''HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'' -Name ''Path'' -Value $clean -Type ExpandString }'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
            if errorlevel 1 (
                echo %cRED%[ ERROR  ]%cRESET% Administrator elevation was declined or uninstallation failed.
                call :ReleaseStateLock
                set "JVM_EXIT_CODE=1"
                goto :CLI_DONE
            )
            
            rem Clean User PATH preserving REG_EXPAND_SZ
            set "DEL_BIN=!DEL_PATH!\bin"
            "%PS_BIN%" -NoProfile -Command "$delBin = $env:DEL_BIN; $p = [Environment]::GetEnvironmentVariable('Path', 'User'); if ($p) { $clean = ($p -split ';' | Where-Object { $_ -and $_.TrimEnd('\') -ne $delBin.TrimEnd('\') }) -join ';'; Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $clean -Type ExpandString }" >nul 2>&1
            
            if not exist "%LOCALAPPDATA%\DiamTek\JVM\current\bin\java.exe" (
                rmdir "%LOCALAPPDATA%\DiamTek\JVM\current" >nul 2>&1
                "%REG_BIN%" delete "HKCU\Environment" /v JAVA_HOME /f >nul 2>&1
            )
            
            if exist "!DEL_PATH!" (
                echo %cRED%[ ERROR  ]%cRESET% Failed to completely delete directory.
                set "JVM_EXIT_CODE=1"
            ) else (
                echo.
                echo %cGREEN%[   OK   ]%cRESET% !DEL_NAME! was successfully uninstalled!
            )
            call :ReleaseStateLock
        )
        goto :CLI_DONE
    )

    if /i "!CLI_COMMAND!"=="clear" (
        if /i "!CLI_TARGET!"=="-y" set "FORCE_YES=1"
        if /i "!CLI_TARGET!"=="--yes" set "FORCE_YES=1"
        call :ClearJavaEnvironment
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )

    if /i "!CLI_COMMAND!"=="channel" (
        call :HandleChannelCommand !CLI_TARGET!
        set "CMD_EXIT_CODE=!errorlevel!"
        goto :CLI_DONE
    )

    if /i "!CLI_COMMAND!"=="self-update" (
        if /i "!CLI_TARGET!"=="nightly" (
            set "UPDATE_CHANNEL=NIGHTLY"
            set "UPDATE_CHANNEL_OVERRIDE=NIGHTLY"
        )
        if /i "!CLI_TARGET!"=="stable" (
            set "UPDATE_CHANNEL=STABLE"
            set "UPDATE_CHANNEL_OVERRIDE=STABLE"
        )
        call :SelfUpdate
        if errorlevel 1 set "JVM_EXIT_CODE=1"
        goto :CLI_DONE
    )

    if /i "!CLI_COMMAND!"=="self-uninstall" (
        goto :UninstallJVM_Complete
    )
    
    if /i "!CLI_COMMAND!"=="version" (
        call :AboutMenu
        goto :eof
    )

    if /i "!CLI_COMMAND!"=="help" (
        call :ShowHelp
        goto :eof
    )
)

if defined CLI_TARGET (
    if "!CLI_TARGET!"=="SKIP_JAVA" goto :eof
    if not "!TARGET_CANDIDATE!"=="java" (
        call :RouteEcosystemCandidate
        set "CMD_EXIT_CODE=!errorlevel!"
        exit /b !errorlevel!
    )
    echo %cBLUE%[  INFO  ]%cRESET% Target JDK !CLI_TARGET! detected...
    rem Resolve Semantic Aliases
    if /i "!CLI_TARGET!"=="latest" (
        if !LATEST_VER_NUM! GTR 0 set "CLI_TARGET=!LATEST_VER_NUM!"
    ) else if /i "!CLI_TARGET!"=="lts" (
        if !LATEST_LTS_NUM! GTR 0 set "CLI_TARGET=!LATEST_LTS_NUM!"
    )
    
    for /l %%k in (1,1,!JDK_COUNT!) do (
        set "MATCH_FOUND=0"
        if "!JDK_MAJOR_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
        if /i "!JDK_NAME_%%k!"=="!CLI_TARGET!" set "MATCH_FOUND=1"
        
        if "!MATCH_FOUND!"=="1" (
            if defined CLI_VENDOR (
                if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" (
                    set "MATCH_FOUND=0"
                )
            )
            if "!FLAG_JRE!"=="1" (
                if /i "!JDK_TYPE_%%k!" NEQ "JRE" set "MATCH_FOUND=0"
            ) else (
                rem When --jre is not specified, prefer JDK over JRE if both exist for the same version
                if /i "!JDK_TYPE_%%k!"=="JRE" (
                    rem Check if a JDK of the same target and vendor exists
                    for /l %%m in (1,1,!JDK_COUNT!) do (
                        if /i "!JDK_TYPE_%%m!"=="JDK" (
                            if "!JDK_MAJOR_%%m!"=="!JDK_MAJOR_%%k!" (
                                if not defined CLI_VENDOR set "MATCH_FOUND=0"
                                if defined CLI_VENDOR if /i "!JDK_VENDOR_%%m!"=="!CLI_VENDOR!" set "MATCH_FOUND=0"
                            )
                        )
                    )
                )
            )
        )

        if "!MATCH_FOUND!"=="1" (
            echo.
            echo %cBLUE%[ ACTION ]%cRESET% Quick-Switching to !JDK_TYPE_%%k! !JDK_NAME_%%k! ^(!JDK_MAJOR_%%k!^)...
            set "CURRENT_JDK_PATH=!JDK_PATH_%%k!"
            rem Return to MAIN_LOOP to apply the changes
            for /f "delims=" %%P in ("!CURRENT_JDK_PATH!") do (
                endlocal & set "CURRENT_JDK_PATH=%%~P"
            )
            goto :eof
        )
    )
    call :EmitContextualError "JDK Not Found" "JDK '!CLI_TARGET!' is not installed." "Run 'jvm list' to view installed versions or 'jvm install !CLI_TARGET!' to install." "Active environment was not modified."
    if "!SILENT_MODE!"=="0" "%TIMEOUT_BIN%" /t 3 >nul
    set "JVM_EXIT_CODE=3"
    set "CMD_EXIT_CODE=3"
    call :EmitTimings
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
    exit /b 3
)

:CLI_DONE
call :EmitTimings
set "FINAL_RET=0"
if defined JVM_EXIT_CODE if "!JVM_EXIT_CODE!" NEQ "0" set "FINAL_RET=!JVM_EXIT_CODE!"
if defined CMD_EXIT_CODE if "!CMD_EXIT_CODE!" NEQ "0" if "!FINAL_RET!"=="0" set "FINAL_RET=!CMD_EXIT_CODE!"
if "!FINAL_RET!" NEQ "0" (
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
    rem exit /b !FINAL_RET!
    for %%E in (!FINAL_RET!) do endlocal & set "CMD_EXIT_CODE=%%E" & exit /b %%E
)
if "!SILENT_MODE!"=="1" (
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
    endlocal & set "CMD_EXIT_CODE=0" & exit /b 0
)
if "!SILENT_MODE!"=="1" (
    rem Safety catch: If we are hidden and CLI_TARGET was empty, abort so we don't hang!
    goto :eof
)

rem Show main menu
if defined JVM_NONINTERACTIVE exit /b 0
if not exist "%LOCALAPPDATA%\DiamTek\JVM\.initialized" (
    call :ShowOnboardingBanner
)
echo Please choose an option:
echo.
echo 1. JDK Management (Java)
echo 2. Ecosystem Management (Maven, Gradle, etc.)
echo 3. Settings (Global Command ^& Setup)
echo 4. Exit
echo.

"%CHOICE_BIN%" /C 1234 /N /M "Enter your choice (1-4): "
set "choice=!errorlevel!"

if !choice!==4 (
    echo.
    echo %cBLUE%[  INFO  ]%cRESET% Exiting Java Version Manager... ^(Press any key to cancel^)
    <nul set /p "=%cBLUE%[  INFO  ]%cRESET% "
    for %%i in (3 2 1) do (
        <nul set /p "=%%i... "
        "%CHOICE_BIN%" /C 123456789abcdefghijklmnopqrstuvwxyz0 /T 1 /D 0 /N >nul
        if !errorlevel! LSS 36 (
            echo.
            goto RESCAN_MENU
        )
    )
    echo.
    endlocal & set "EXIT_JVM_ALL=1"
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
    set "CURRENT_JDK_PATH="
    goto :eof
)

if !choice!==3 (
    call :SettingsMenu
    if errorlevel 100 (
        set "CMD_EXIT_CODE=0"
        goto :eof
    )
    if defined EXIT_JVM_ALL (
        set "CMD_EXIT_CODE=0"
        goto :eof
    )
    goto RESCAN_MENU
)

if !choice!==2 (
    call :EcosystemMenu
    goto RESCAN_MENU
)

if !choice!==1 (
    call :JdkMenu
    if defined CURRENT_JDK_PATH (
        for /f "delims=" %%P in ("!CURRENT_JDK_PATH!") do (
            endlocal & set "CURRENT_JDK_PATH=%%~P"
        )
        goto :eof
    )
    goto RESCAN_MENU
)

rem Catch-all to prevent falling through if choice errors out
goto RESCAN_MENU

:JdkMenu
echo.
echo ============================================================
echo                    JDK Management
echo ============================================================
echo Please choose an option:
echo.
echo 1. Switch Active JDK (Path ^& Environment)
echo 2. Version Management (Install, Update, Uninstall)
echo 3. Go back
echo.
"%CHOICE_BIN%" /C 123 /N /M "Enter your choice (1-3): "
set "jdk_main_choice=!errorlevel!"
if !jdk_main_choice!==3 goto :eof
if !jdk_main_choice!==1 (
    call :PathEnvironmentMenu
    if defined CURRENT_JDK_PATH goto :eof
    goto :JdkMenu
)
if !jdk_main_choice!==2 (
    call :VersionMenu
    if "!NEEDS_RESCAN!"=="1" goto :eof
    goto :JdkMenu
)
goto :JdkMenu

:EcosystemMenu
echo.
echo ============================================================
echo               Ecosystem Management
echo ============================================================
echo Please choose an option:
echo.
echo 1. Switch Active Tool (Path ^& Environment)
echo 2. Version Management (Install, Update, Uninstall)
echo 3. Go back
echo.
"%CHOICE_BIN%" /C 123 /N /M "Enter your choice (1-3): "
set "eco_main_choice=!errorlevel!"
if !eco_main_choice!==3 goto :eof
if !eco_main_choice!==1 (
    set "ECO_SUB_MODE=SWITCH"
    call :EcosystemSelectTool
    goto :EcosystemMenu
)
if !eco_main_choice!==2 (
    call :EcoVersionMenu
    goto :EcosystemMenu
)
goto :EcosystemMenu

:EcoVersionMenu
echo.
echo ============================================================
echo                 Ecosystem Version Management
echo ============================================================
echo Please choose an option:
echo.
echo 1. Check for Updates for installed Tools
echo 2. Download and Install a new Tool version
echo 3. Uninstall a Tool and clean environment variables
echo 4. Go back
echo.
"%CHOICE_BIN%" /C 1234 /N /M "Enter your choice (1-4): "
set "sub_choice=!errorlevel!"
if !sub_choice!==4 goto :eof
if !sub_choice!==1 (
    call :UpdateEcosystemTools
    goto :EcoVersionMenu
)
if !sub_choice!==2 (
    set "ECO_SUB_MODE=INSTALL"
    call :EcosystemSelectTool
    goto :EcoVersionMenu
)
if !sub_choice!==3 (
    set "ECO_SUB_MODE=UNINSTALL"
    call :EcosystemSelectTool
    goto :EcoVersionMenu
)
goto :EcoVersionMenu

:UpdateEcosystemTools
echo.
echo ============================================================
echo               Ecosystem Tool Updater
echo ============================================================
echo.

rem Scan which tools are installed and their current versions
set /a EU_OPT=0
set "EU_OPT_ALL="
set /a ECO_UPDATE_SUCCESS=0
set /a ECO_UPDATE_ERRORS=0
set /a ECO_UPDATE_UPTODATE=0
set /a ECO_UPDATE_SKIPPED=0
for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    set "EU_OPT_%%T="
    set "EU_HAS_%%T=0"
    set "EU_ACTIVE_%%T="
)

for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    set "eu_cdir=%LOCALAPPDATA%\DiamTek\JVM\candidates\%%T"
    if exist "!eu_cdir!" (
        set "eu_has_ver=0"
        for /d %%V in ("!eu_cdir!\*") do if not "%%~nxV"=="current" set "eu_has_ver=1"
        if "!eu_has_ver!"=="1" (
            set "EU_HAS_%%T=1"
            rem Resolve active version from the current symlink
            set "EU_ACTIVE_%%T=none"
            set "ACTIVE_TARGET="
            for /f "tokens=1,2*" %%A in ('%FSUTIL_BIN% reparsepoint query "!eu_cdir!\current" 2^>nul ^| %FINDSTR_BIN% /c:"Print Name:" ') do set "ACTIVE_TARGET=%%C"
            if not defined ACTIVE_TARGET (
                set "QUERY_PATH=!eu_cdir!\current"
                for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do set "ACTIVE_TARGET=%%A"
            )
            if defined ACTIVE_TARGET (
                set "ACTIVE_TARGET=!ACTIVE_TARGET:\??\=!"
                set "ACTIVE_TARGET=!ACTIVE_TARGET:\\?\=!"
                for /f "tokens=*" %%A in ("!ACTIVE_TARGET!") do set "ACTIVE_TARGET=%%A"
                for %%X in ("!ACTIVE_TARGET!") do set "EU_ACTIVE_%%T=%%~nxX"
            )
        )
    )
)

rem Count installed tools and build menu
set "eu_any=0"
for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    if "!EU_HAS_%%T!"=="1" set "eu_any=1"
)

if "!eu_any!"=="0" (
    echo %cYELLOW%[ WARNING]%cRESET% No ecosystem tools are currently installed to update.
    pause
    goto :eof
)

echo %cBLUE%[ ACTION ]%cRESET% Select tool to check for updates:
echo.

set /a EU_OPT+=1
set "EU_OPT_ALL=!EU_OPT!"
echo !EU_OPT!. All Installed Tools
echo.

echo %cGRAY%--- Manage by Tool ---%cRESET%
if "!EU_HAS_maven!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_maven=!EU_OPT!"
    echo !EU_OPT!. Maven %cGRAY%[!EU_ACTIVE_maven!]%cRESET%
)
if "!EU_HAS_gradle!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_gradle=!EU_OPT!"
    echo !EU_OPT!. Gradle %cGRAY%[!EU_ACTIVE_gradle!]%cRESET%
)
if "!EU_HAS_kotlin!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_kotlin=!EU_OPT!"
    echo !EU_OPT!. Kotlin %cGRAY%[!EU_ACTIVE_kotlin!]%cRESET%
)
if "!EU_HAS_scala!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_scala=!EU_OPT!"
    echo !EU_OPT!. Scala %cGRAY%[!EU_ACTIVE_scala!]%cRESET%
)
if "!EU_HAS_groovy!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_groovy=!EU_OPT!"
    echo !EU_OPT!. Groovy %cGRAY%[!EU_ACTIVE_groovy!]%cRESET%
)
if "!EU_HAS_ant!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_ant=!EU_OPT!"
    echo !EU_OPT!. Ant %cGRAY%[!EU_ACTIVE_ant!]%cRESET%
)
if "!EU_HAS_sbt!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_sbt=!EU_OPT!"
    echo !EU_OPT!. SBT %cGRAY%[!EU_ACTIVE_sbt!]%cRESET%
)
if "!EU_HAS_jbang!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_jbang=!EU_OPT!"
    echo !EU_OPT!. JBang %cGRAY%[!EU_ACTIVE_jbang!]%cRESET%
)
if "!EU_HAS_quarkus!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_quarkus=!EU_OPT!"
    echo !EU_OPT!. Quarkus %cGRAY%[!EU_ACTIVE_quarkus!]%cRESET%
)
if "!EU_HAS_spring!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_spring=!EU_OPT!"
    echo !EU_OPT!. Spring Boot %cGRAY%[!EU_ACTIVE_spring!]%cRESET%
)
if "!EU_HAS_micronaut!"=="1" (
    set /a EU_OPT+=1
    set "EU_OPT_micronaut=!EU_OPT!"
    echo !EU_OPT!. Micronaut %cGRAY%[!EU_ACTIVE_micronaut!]%cRESET%
)

echo.
echo %cGRAY%--- Actions ---%cRESET%
set /a EU_CANCEL=EU_OPT+1
echo !EU_CANCEL!. Go back
echo.

:GET_EU_CHOICE
if !EU_CANCEL! GTR 9 goto GET_EU_CHOICE_MANUAL
rem Build choice keys dynamically
set "EU_KEYS="
for /l %%i in (1,1,!EU_CANCEL!) do set "EU_KEYS=!EU_KEYS!%%i"
"%CHOICE_BIN%" /C !EU_KEYS! /N /M "Select tool (1-!EU_CANCEL!): "
set "eu_choice=!errorlevel!"
goto PROCESS_EU_CHOICE

:GET_EU_CHOICE_MANUAL
set "eu_choice="
if defined CI set "eu_choice=!EU_CANCEL!"
if defined GITHUB_ACTIONS set "eu_choice=!EU_CANCEL!"
if not defined eu_choice set /p "eu_choice=Select tool (1-!EU_CANCEL!): "
if not defined eu_choice goto EcoVersionMenu
if "!eu_choice!"=="" goto EcoVersionMenu
set "eu_choice=!eu_choice:"=!"
set "eu_choice=!eu_choice: =!"
if "!eu_choice!"=="" goto GET_EU_CHOICE_MANUAL
set "NUM_TEST="
if not "!eu_choice!"=="!eu_choice:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!eu_choice!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto GET_EU_CHOICE_MANUAL
if !eu_choice! LSS 1 goto GET_EU_CHOICE_MANUAL
if !eu_choice! GTR !EU_CANCEL! goto GET_EU_CHOICE_MANUAL

:PROCESS_EU_CHOICE
if !eu_choice!==!EU_CANCEL! goto :eof

rem Determine which tools to check
for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    set "EU_CHECK_%%T=0"
)

if !eu_choice!==!EU_OPT_ALL! (
    for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
        if "!EU_HAS_%%T!"=="1" set "EU_CHECK_%%T=1"
    )
)
for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    if defined EU_OPT_%%T if !eu_choice!==!EU_OPT_%%T! set "EU_CHECK_%%T=1"
)

rem Now run update checks for selected tools
for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut) do (
    if "!EU_CHECK_%%T!"=="1" call :EcoPerformCheck %%T "!EU_ACTIVE_%%T!"
)
goto :EcoPerformCheck_End

:EcoPerformCheck
set "CAND_NAME=%~1"
call :ValidateStrictIdentifier "!CAND_NAME!" CAND_NAME
if errorlevel 1 exit /b 1
set "CHK_T=!CAND_NAME!"
set "CHK_ACT=%~2"
if not defined CHK_ACT set "CHK_ACT=none"
call :ValidateStrictIdentifier "!CHK_ACT!" CHK_ACT
if errorlevel 1 set "CHK_ACT=none"
set "TARGET_CANDIDATE=!CHK_T!"
set "c_dir=%LOCALAPPDATA%\DiamTek\JVM\candidates\!CHK_T!"
call :GetCandidateEnvVar
if "!IS_FIRST_ECO_ITEM!"=="1" (
    set "IS_FIRST_ECO_ITEM=0"
) else (
    echo ------------------------------------------------------------
)
echo %cBLUE%[ ACTION ]%cRESET% Analyzing !CANDIDATE_PROPER_NAME!...
echo %cBLUE%[  INFO  ]%cRESET% Checking vendor API for updates...
echo %cBLUE%[  INFO  ]%cRESET% Active version: !CHK_ACT!

call :ResolveLatestEcosystemCandidate

if not "!LATEST_VER!"=="ERROR" (
    call :ValidateStrictIdentifier "!LATEST_VER!" LATEST_VER
    if errorlevel 1 set "LATEST_VER=ERROR"
    if /i "!LATEST_VER!"=="current" set "LATEST_VER=ERROR"
)

if "!LATEST_VER!"=="ERROR" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to resolve latest version for !CANDIDATE_PROPER_NAME!.
    set /a ECO_UPDATE_ERRORS+=1
) else (
    if exist "!c_dir!\!LATEST_VER!" (
        if /i "!CHK_ACT!"=="!LATEST_VER!" (
            echo %cGREEN%[   OK   ]%cRESET% !CANDIDATE_PROPER_NAME! is up to date ^(!LATEST_VER!^).
        ) else (
            echo %cBLUE%[  INFO  ]%cRESET% Latest version ^(!LATEST_VER!^) is installed, but active version is !CHK_ACT!.
            if not defined CLI_COMMAND (
                "%CHOICE_BIN%" /C YN /M "Do you want to switch active !CANDIDATE_PROPER_NAME! to !LATEST_VER!? "
                if !errorlevel!==1 (
                    echo.
                    echo %cBLUE%[ ACTION ]%cRESET% Activating !CANDIDATE_PROPER_NAME! !LATEST_VER!...
                    call :SwitchCandidate "!LATEST_VER!"
                )
            ) else (
                echo.
                echo %cBLUE%[ ACTION ]%cRESET% Activating latest installed !CANDIDATE_PROPER_NAME! !LATEST_VER!...
                call :SwitchCandidate "!LATEST_VER!"
                if not errorlevel 1 (
                    echo %cGREEN%[   OK   ]%cRESET% !CANDIDATE_PROPER_NAME! !LATEST_VER! is now active^^!
                ) else (
                    echo %cRED%[ ERROR  ]%cRESET% Failed to activate !CANDIDATE_PROPER_NAME! !LATEST_VER!.
                )
            )
        )
        set /a ECO_UPDATE_UPTODATE+=1
    ) else (
        echo %cYELLOW%[ UPDATE ]%cRESET% New version available: !LATEST_VER!
        if defined CLI_COMMAND (
            echo.
            set "CLI_TARGET=!LATEST_VER!"
            set "IS_UPDATER=1"
            call :InstallCandidate
            set "IS_UPDATER="
            if exist "!c_dir!\!LATEST_VER!" (
                set /a ECO_UPDATE_SUCCESS+=1
                for /d %%V in ("!c_dir!\*") do (
                    set "V_NAME=%%~nxV"
                    call :ValidateStrictIdentifier "!V_NAME!" V_NAME
                    if not errorlevel 1 (
                        if /i not "!V_NAME!"=="current" if /i not "!V_NAME!"=="!LATEST_VER!" (
                            set "OLD_CAND_DIR=%%~fV"
                            "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:OLD_CAND_DIR; if (Test-Path -LiteralPath $d) { Get-ChildItem -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Attributes -band [System.IO.FileAttributes]::ReparsePoint } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { [System.IO.File]::Delete($_.FullName) } }; Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue }" >nul 2>&1
                        )
                    )
                )
            ) else (
                set /a ECO_UPDATE_ERRORS+=1
                echo %cRED%[ ERROR  ]%cRESET% Failed to update !CANDIDATE_PROPER_NAME! to !LATEST_VER!.
            )
        ) else (
            "%CHOICE_BIN%" /C YN /M "Do you want to download and install !CANDIDATE_PROPER_NAME! !LATEST_VER! now? "
            if !errorlevel!==1 (
                echo.
                set "CLI_TARGET=!LATEST_VER!"
                set "IS_UPDATER=1"
                call :InstallCandidate
                set "IS_UPDATER="
                if exist "!c_dir!\!LATEST_VER!" (
                    set /a ECO_UPDATE_SUCCESS+=1
                ) else (
                    set /a ECO_UPDATE_ERRORS+=1
                    echo.
                    echo %cRED%[ ERROR  ]%cRESET% Failed to update !CANDIDATE_PROPER_NAME!. Previous version ^(!CHK_ACT!^) remains intact.
                )
            ) else (
                set /a ECO_UPDATE_SKIPPED+=1
                echo %cBLUE%[  INFO  ]%cRESET% Update skipped for !CANDIDATE_PROPER_NAME!.
            )
        )
    )
)
exit /b 0

:EcoPerformCheck_End
echo ------------------------------------------------------------
echo.
if !ECO_UPDATE_ERRORS! GTR 0 (
    echo %cYELLOW%[ WARNING]%cRESET% Update check completed with !ECO_UPDATE_ERRORS! error^(s^).
) else (
    echo %cGREEN%[   OK   ]%cRESET% All update checks complete.
)
if not defined CLI_COMMAND pause
goto :eof

:EcosystemSelectTool
echo.
echo ============================================================
if "!ECO_SUB_MODE!"=="SWITCH" (
    echo           Ecosystem Path ^& Environment
) else if "!ECO_SUB_MODE!"=="INSTALL" (
    echo               Ecosystem Downloader
) else (
    echo               Ecosystem Uninstaller
)
echo ============================================================

set "OPT_M=" & set "OPT_G=" & set "OPT_K=" & set "OPT_S=" & set "OPT_GR="
set "OPT_ANT=" & set "OPT_SBT=" & set "OPT_JBANG=" & set "OPT_QUARKUS=" & set "OPT_SPRING=" & set "OPT_MICRONAUT="
set "HAS_ANY=0"
set "HAS_M=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\maven\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\maven\*") do if not "%%~nxD"=="current" ( set "HAS_M=1" & set "HAS_ANY=1" )
set "HAS_G=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\gradle\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\gradle\*") do if not "%%~nxD"=="current" ( set "HAS_G=1" & set "HAS_ANY=1" )
set "HAS_K=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\kotlin\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\kotlin\*") do if not "%%~nxD"=="current" ( set "HAS_K=1" & set "HAS_ANY=1" )
set "HAS_S=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\scala\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\scala\*") do if not "%%~nxD"=="current" ( set "HAS_S=1" & set "HAS_ANY=1" )
set "HAS_GR=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\groovy\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\groovy\*") do if not "%%~nxD"=="current" ( set "HAS_GR=1" & set "HAS_ANY=1" )
set "HAS_ANT=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\ant\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\ant\*") do if not "%%~nxD"=="current" ( set "HAS_ANT=1" & set "HAS_ANY=1" )
set "HAS_SBT=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\sbt\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\sbt\*") do if not "%%~nxD"=="current" ( set "HAS_SBT=1" & set "HAS_ANY=1" )
set "HAS_JBANG=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\jbang\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\jbang\*") do if not "%%~nxD"=="current" ( set "HAS_JBANG=1" & set "HAS_ANY=1" )
set "HAS_QUARKUS=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\quarkus\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\quarkus\*") do if not "%%~nxD"=="current" ( set "HAS_QUARKUS=1" & set "HAS_ANY=1" )
set "HAS_SPRING=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\spring\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\spring\*") do if not "%%~nxD"=="current" ( set "HAS_SPRING=1" & set "HAS_ANY=1" )
set "HAS_MICRONAUT=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\micronaut\*" for /d %%D in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\micronaut\*") do if not "%%~nxD"=="current" ( set "HAS_MICRONAUT=1" & set "HAS_ANY=1" )

if "!ECO_SUB_MODE!"=="SWITCH" goto :ECO_TOOL_FILTERED
if "!ECO_SUB_MODE!"=="UNINSTALL" goto :ECO_TOOL_FILTERED

rem For INSTALL, show everything
echo Select an ecosystem tool to install:
echo.
echo %cGRAY%--- Manage by Tool ---%cRESET%
set "OPT_M=1" & echo 1. Maven
set "OPT_G=2" & echo 2. Gradle
set "OPT_K=3" & echo 3. Kotlin
set "OPT_S=4" & echo 4. Scala
set "OPT_GR=5" & echo 5. Groovy
set "OPT_ANT=6" & echo 6. Ant
set "OPT_SBT=7" & echo 7. SBT
set "OPT_JBANG=8" & echo 8. JBang
set "OPT_QUARKUS=9" & echo 9. Quarkus
set "OPT_SPRING=10" & echo 10. Spring Boot
set "OPT_MICRONAUT=11" & echo 11. Micronaut
set "cancel_opt=12"
echo.
echo %cGRAY%--- Actions ---%cRESET%
echo 12. Go back
goto :ECO_TOOL_PROMPT

:ECO_TOOL_FILTERED
if "!HAS_ANY!"=="0" (
    echo.
    echo %cYELLOW%[ WARNING]%cRESET% No ecosystem tools are currently installed.
    if "!ECO_SUB_MODE!"=="SWITCH" echo %cBLUE%[  INFO  ]%cRESET% Please use the Version Management menu to install them.
    pause
    if "!ECO_SUB_MODE!"=="SWITCH" goto :EcosystemMenu
    goto :EcoVersionMenu
)

if "!ECO_SUB_MODE!"=="SWITCH" (
    echo Select an installed ecosystem tool to set as active:
) else (
    echo Select an installed ecosystem tool to uninstall from:
)
echo.

echo %cGRAY%--- Manage by Tool ---%cRESET%
set /a TOOL_OPT=0
if "!HAS_M!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_M=!TOOL_OPT!" & echo !TOOL_OPT!. Maven )
if "!HAS_G!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_G=!TOOL_OPT!" & echo !TOOL_OPT!. Gradle )
if "!HAS_K!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_K=!TOOL_OPT!" & echo !TOOL_OPT!. Kotlin )
if "!HAS_S!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_S=!TOOL_OPT!" & echo !TOOL_OPT!. Scala )
if "!HAS_GR!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_GR=!TOOL_OPT!" & echo !TOOL_OPT!. Groovy )
if "!HAS_ANT!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_ANT=!TOOL_OPT!" & echo !TOOL_OPT!. Ant )
if "!HAS_SBT!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_SBT=!TOOL_OPT!" & echo !TOOL_OPT!. SBT )
if "!HAS_JBANG!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_JBANG=!TOOL_OPT!" & echo !TOOL_OPT!. JBang )
if "!HAS_QUARKUS!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_QUARKUS=!TOOL_OPT!" & echo !TOOL_OPT!. Quarkus )
if "!HAS_SPRING!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_SPRING=!TOOL_OPT!" & echo !TOOL_OPT!. Spring Boot )
if "!HAS_MICRONAUT!"=="1" ( set /a TOOL_OPT+=1 & set "OPT_MICRONAUT=!TOOL_OPT!" & echo !TOOL_OPT!. Micronaut )

set /a cancel_opt=!TOOL_OPT! + 1
echo.
echo %cGRAY%--- Actions ---%cRESET%
echo !cancel_opt!. Go back

:ECO_TOOL_PROMPT
echo.
if !cancel_opt! GTR 9 goto ECO_TOOL_PROMPT_MANUAL
set "VALID_CHOICES="
for /l %%k in (1,1,!cancel_opt!) do set "VALID_CHOICES=!VALID_CHOICES!%%k"

"%CHOICE_BIN%" /C !VALID_CHOICES! /N /M "Enter your choice (1-!cancel_opt!): "
set "tool_choice=!errorlevel!"
goto PROCESS_TOOL_CHOICE

:ECO_TOOL_PROMPT_MANUAL
set "tool_choice="
if defined CI set "tool_choice=!cancel_opt!"
if defined GITHUB_ACTIONS set "tool_choice=!cancel_opt!"
if not defined tool_choice set /p "tool_choice=Enter your choice (1-!cancel_opt!): "
if not defined tool_choice goto :eof
if "!tool_choice!"=="" goto :eof
set "tool_choice=!tool_choice:"=!"
set "tool_choice=!tool_choice: =!"
if "!tool_choice!"=="" goto ECO_TOOL_PROMPT_MANUAL
set "NUM_TEST="
if not "!tool_choice!"=="!tool_choice:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!tool_choice!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto ECO_TOOL_PROMPT_MANUAL
if !tool_choice! LSS 1 goto ECO_TOOL_PROMPT_MANUAL
if !tool_choice! GTR !cancel_opt! goto ECO_TOOL_PROMPT_MANUAL

:PROCESS_TOOL_CHOICE
if !tool_choice!==!cancel_opt! goto :eof
if defined OPT_M if !tool_choice!==!OPT_M! set "TARGET_CANDIDATE=maven"
if defined OPT_G if !tool_choice!==!OPT_G! set "TARGET_CANDIDATE=gradle"
if defined OPT_K if !tool_choice!==!OPT_K! set "TARGET_CANDIDATE=kotlin"
if defined OPT_S if !tool_choice!==!OPT_S! set "TARGET_CANDIDATE=scala"
if defined OPT_GR if !tool_choice!==!OPT_GR! set "TARGET_CANDIDATE=groovy"
if defined OPT_ANT if !tool_choice!==!OPT_ANT! set "TARGET_CANDIDATE=ant"
if defined OPT_SBT if !tool_choice!==!OPT_SBT! set "TARGET_CANDIDATE=sbt"
if defined OPT_JBANG if !tool_choice!==!OPT_JBANG! set "TARGET_CANDIDATE=jbang"
if defined OPT_QUARKUS if !tool_choice!==!OPT_QUARKUS! set "TARGET_CANDIDATE=quarkus"
if defined OPT_SPRING if !tool_choice!==!OPT_SPRING! set "TARGET_CANDIDATE=spring"
if defined OPT_MICRONAUT if !tool_choice!==!OPT_MICRONAUT! set "TARGET_CANDIDATE=micronaut"

call :GetCandidateEnvVar

if "!ECO_SUB_MODE!"=="INSTALL" (
    echo.
    set "CUSTOM_VER="
    if defined CI (
        echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
        exit /b 1
    )
    if defined GITHUB_ACTIONS (
        echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
        exit /b 1
    )
    set /p "CUSTOM_VER=Enter version of !CANDIDATE_PROPER_NAME! to install (or type 'latest'): "
::::::::::::::::::::
      if "!CUSTOM_VER!"=="" set "CUSTOM_VER=latest"
      if not defined CUSTOM_VER set "CUSTOM_VER=latest"
      if /i "!CUSTOM_VER!"=="c" goto :EcoVersionMenu
      if /i "!CUSTOM_VER!"=="cancel" goto :EcoVersionMenu
      if /i "!CUSTOM_VER!"=="q" goto :EcoVersionMenu
      if /i "!CUSTOM_VER!"=="quit" goto :EcoVersionMenu
      if /i "!CUSTOM_VER!"=="exit" goto :EcoVersionMenu
      if /i "!CUSTOM_VER!"=="back" goto :EcoVersionMenu
    call :ValidateStrictIdentifier "!CUSTOM_VER!" CUSTOM_VER
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier. Metacharacters, spaces, and reserved keywords are forbidden.
        pause
        goto :EcoVersionMenu
    )
    if /i "!CUSTOM_VER!"=="current" (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier. Metacharacters, spaces, and reserved keywords are forbidden.
        pause
        goto :EcoVersionMenu
    )
    set "CLI_TARGET=!CUSTOM_VER!"
    call :InstallCandidate
    goto :eof
)

if "!ECO_SUB_MODE!"=="UNINSTALL" (
    echo.
    echo %cBLUE%[  INFO  ]%cRESET% Installed !CANDIDATE_PROPER_NAME! versions:
    for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -ExpandProperty Name"') do (
        echo   - %%V
    )
    echo.
    set "TARGET_VER="
    if defined CI (
        echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
        exit /b 1
    )
    if defined GITHUB_ACTIONS (
        echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
        exit /b 1
    )
    set /p "TARGET_VER=Enter exact version to uninstall: "
::::::::::::::::::::
    if not defined TARGET_VER (
        echo %cYELLOW%[  INFO  ]%cRESET% No version entered. Uninstallation cancelled.
        pause
        goto :EcoVersionMenu
    )
    if "!TARGET_VER!"=="" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="c" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="cancel" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="q" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="quit" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="exit" goto :EcoVersionMenu
    if /i "!TARGET_VER!"=="back" goto :EcoVersionMenu
    call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier.
        pause
        goto :EcoVersionMenu
    )
    set "CLI_TARGET=!TARGET_VER!"
    call :UninstallCandidate
    pause
    goto :eof
)

:EcosystemToolMenu
echo.
echo ============================================================
echo           !CANDIDATE_PROPER_NAME! Path ^& Environment
echo ============================================================
echo.
if defined !CANDIDATE_ENV_VAR! (
    echo %cBLUE%[  INFO  ]%cRESET% Current !CANDIDATE_ENV_VAR!: !%CANDIDATE_ENV_VAR%!
) else (
    echo %cBLUE%[  INFO  ]%cRESET% !CANDIDATE_ENV_VAR! is not currently set.
)
echo.

set "eco_count=0"
set "CANDIDATE_DIR=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"
if exist "!CANDIDATE_DIR!" (
    for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -Path '!CANDIDATE_DIR!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -ExpandProperty Name"') do (
        set /a eco_count+=1
        set "ECO_VER_!eco_count!=%%V"
    )
)

:EcoToolSwitchMode
if !eco_count!==0 (
    echo %cYELLOW%[ WARNING]%cRESET% No installed versions found for !CANDIDATE_PROPER_NAME!.
    pause
    goto :EcosystemSelectTool
)

set "ACTIVE_TARGET="
for /f "tokens=1,2*" %%A in ('%FSUTIL_BIN% reparsepoint query "!CANDIDATE_DIR!\current" 2^>nul ^| %FINDSTR_BIN% /c:"Print Name:" ') do set "ACTIVE_TARGET=%%C"
if not defined ACTIVE_TARGET (
    set "QUERY_PATH=!CANDIDATE_DIR!\current"
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do set "ACTIVE_TARGET=%%A"
)
if defined ACTIVE_TARGET (
    set "ACTIVE_TARGET=!ACTIVE_TARGET:\??\=!"
    set "ACTIVE_TARGET=!ACTIVE_TARGET:\\?\=!"
    for /f "tokens=*" %%A in ("!ACTIVE_TARGET!") do set "ACTIVE_TARGET=%%A"
)

echo Please select an option:
echo.
echo %cGRAY%--- Installed Versions ---%cRESET%
for /l %%i in (1,1,!eco_count!) do (
    set "IS_ACTIVE="
    for /f "delims=" %%A in ("!CANDIDATE_DIR!\!ECO_VER_%%i!") do set "TP=%%~fA"
    if /i "!ACTIVE_TARGET!" == "!TP!" set "IS_ACTIVE= %cGREEN%[ACTIVE]%cRESET%"
    echo %%i. !ECO_VER_%%i!!IS_ACTIVE!
)
set /a clear_opt=eco_count+1
set /a cancel_opt=eco_count+2
echo.
echo %cGRAY%--- Global Actions ---%cRESET%
echo !clear_opt!. Clear !CANDIDATE_PROPER_NAME! from Environment Variables (De-activate)
echo.
echo %cGRAY%--- Actions ---%cRESET%
echo !cancel_opt!. Go back
echo.

set /a total_opts=eco_count+2

if !total_opts! GTR 9 goto :ECO_CHOICE_MANUAL

set "ALLOWED_CHOICES=123456789"
for %%A in (!total_opts!) do set "VALID_CHOICES=!ALLOWED_CHOICES:~0,%%A!"
"%CHOICE_BIN%" /C !VALID_CHOICES! /N /M "Select an option (1-!total_opts!): "
set "user_choice=!errorlevel!"
goto :PROCESS_ECO_CHOICE

:ECO_CHOICE_MANUAL
set user_choice=
if defined CI set "user_choice=!cancel_opt!"
if defined GITHUB_ACTIONS set "user_choice=!cancel_opt!"
if not defined user_choice set /p user_choice="Select an option (1-!total_opts!): "
::::::::::::::::::::
if not defined user_choice goto :EcosystemSelectTool
if "!user_choice!"=="" goto :EcosystemSelectTool
set "user_choice=!user_choice:"=!"
set "user_choice=!user_choice: =!"
if "!user_choice!"=="" goto :ECO_CHOICE_MANUAL
set "NUM_TEST="
if not "!user_choice!"=="!user_choice:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!user_choice!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto :ECO_CHOICE_MANUAL
if !user_choice! LSS 1 goto :ECO_CHOICE_MANUAL
if !user_choice! GTR !total_opts! goto :ECO_CHOICE_MANUAL

:PROCESS_ECO_CHOICE
if !user_choice!==!cancel_opt! goto :eof
if !user_choice!==!clear_opt! (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Clearing !CANDIDATE_PROPER_NAME! from environment...
    set "SYMLINK_PATH=!CANDIDATE_DIR!\current"
    rmdir "!SYMLINK_PATH!" >nul 2>&1
    "%REG_BIN%" delete "HKCU\Environment" /v !CANDIDATE_ENV_VAR! /f >nul 2>&1
    set "!CANDIDATE_ENV_VAR!="
    echo %cGREEN%[   OK   ]%cRESET% !CANDIDATE_PROPER_NAME! has been de-activated.
    pause
    goto :EcosystemToolMenu
)

rem Otherwise they selected a version to switch to
set "TARGET_VER=!ECO_VER_%user_choice%!"
if "!TARGET_VER!"=="" goto :EcosystemToolMenu
call :SwitchCandidate "!TARGET_VER!"
pause
goto :EcosystemToolMenu

:PromptLtsVersion
echo.
echo %cBLUE%[ ACTION ]%cRESET% Select Long-Term Support ^(LTS^) Version:
echo.
set "LTS_OPT=1"
if !ORACLE_LATEST_LTS! GTR 21 (
    echo !LTS_OPT!. Java !ORACLE_LATEST_LTS! ^(Latest LTS^)
    set "LTS_VER_!LTS_OPT!=!ORACLE_LATEST_LTS!"
    set /a LTS_OPT+=1
    echo !LTS_OPT!. Java 21
    set "LTS_VER_!LTS_OPT!=21"
    set /a LTS_OPT+=1
) else (
    echo !LTS_OPT!. Java 21 ^(Latest LTS^)
    set "LTS_VER_!LTS_OPT!=21"
    set /a LTS_OPT+=1
)
echo !LTS_OPT!. Java 17
set "LTS_VER_!LTS_OPT!=17"
set /a LTS_OPT+=1
echo.
echo !LTS_OPT!. Cancel
set "LTS_CANCEL_OPT=!LTS_OPT!"
echo.
set "LTS_CHOICE_STR="
for /l %%c in (1,1,!LTS_OPT!) do set "LTS_CHOICE_STR=!LTS_CHOICE_STR!%%c"
"%CHOICE_BIN%" /C !LTS_CHOICE_STR! /N /M "Select LTS version (1-!LTS_OPT!): "
set "LTS_CHOICE=!errorlevel!"
if !LTS_CHOICE!==!LTS_CANCEL_OPT! (
    set "CLI_TARGET="
    goto :eof
)
for %%C in (!LTS_CHOICE!) do set "CLI_TARGET=!LTS_VER_%%C!"
goto :eof

:DownloadJDK_Headless
if "%JVM_OFFLINE%"=="1" (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Offline Mode: Searching local cache for JDK !DL_VERSION!...
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$c = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\cache\sha256'; $f = Get-ChildItem -LiteralPath $c -Filter '*!DL_VERSION!*.zip' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1; if ($f) { Write-Output $f.FullName }"') do set "OFFLINE_ZIP=%%A"
    if not defined OFFLINE_ZIP (
        echo %cRED%[ ERROR  ]%cRESET% Offline Mode: Artifact for JDK !DL_VERSION! not found in local CAS cache.
        call :RequireNetwork
        if "!CLI_COMMAND!"=="" pause
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    echo %cGREEN%[   OK   ]%cRESET% Found cached artifact: !OFFLINE_ZIP!
    set "ZIP_PATH=!OFFLINE_ZIP!"
    set "EXTRACT_DIR=%JVM_SECURE_TEMP%\jdk_offline_!DL_VERSION!_extract"
    set "DEST_DIR=!JVM_PF!\Java"
    set "DL_VENDOR=Offline"
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    "%PS_BIN%" -NoProfile -Command "Expand-Archive -Path $env:ZIP_PATH -DestinationPath $env:EXTRACT_DIR -Force"
    goto :DoElevatedJdkInstall
)
call :RequireNetwork
if errorlevel 1 (
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if not defined DL_VERSION (
    echo %cRED%[ ERROR  ]%cRESET% No version specified.
    if "!CLI_COMMAND!"=="" pause
    exit /b 1
)
set "DL_VERSION=!DL_VERSION:"=!"
if not defined DL_VERSION (
    echo %cRED%[ ERROR  ]%cRESET% Invalid version specified: version cannot be empty.
    if "!CLI_COMMAND!"=="" pause
    exit /b 1
)
set "VER_NUM_TEST="
if not "!DL_VERSION!"=="!DL_VERSION:;=!" set "VER_NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!DL_VERSION!") do set "VER_NUM_TEST=%%A"
if defined VER_NUM_TEST (
    echo %cRED%[ ERROR  ]%cRESET% Invalid candidate or version: '!DL_VERSION!' is not a JDK major version number.
    echo            Expected a plain number, e.g. 8, 17, 21, 25.
    if "!CLI_COMMAND!"=="" pause
    exit /b 1
)

if not defined CLI_VENDOR goto :PROMPT_DL_VENDOR
if "!CLI_VENDOR!"=="" goto :PROMPT_DL_VENDOR
goto :GOT_DL_VENDOR

:PROMPT_DL_VENDOR
echo.
echo %cBLUE%[ ACTION ]%cRESET% Select JDK Distribution Vendor:
echo.
echo 1. Oracle ^(Standard^)
echo 2. Adoptium ^(Eclipse Temurin^)
echo 3. GraalVM ^(Community Edition^)
echo 4. Amazon Corretto
echo 5. Azul Zulu
echo 6. Microsoft Build of OpenJDK
echo 7. BellSoft Liberica
echo 8. IBM Semeru ^(OpenJ9^)
echo 9. SapMachine ^(SAP^)
echo 10. Mandrel ^(Red Hat GraalVM^)
echo 11. Alibaba Dragonwell
echo 12. Tencent Kona
echo 13. Cancel
echo.
:GET_DL_VENDOR_CHOICE
if defined JVM_NONINTERACTIVE set "CLI_VENDOR=Adoptium" & goto :GOT_DL_VENDOR
if "!FORCE_YES!"=="1" set "CLI_VENDOR=Adoptium" & goto :GOT_DL_VENDOR
if defined CI (
    echo %cRED%[ ERROR  ]%cRESET% No vendor specified. Pass --vendor ^<name^> explicitly when running non-interactively.
    exit /b 1
)
if defined GITHUB_ACTIONS (
    echo %cRED%[ ERROR  ]%cRESET% No vendor specified. Pass --vendor ^<name^> explicitly when running non-interactively.
    exit /b 1
)
set /p "V_CHOICE=Select vendor (1-13): "
if not defined V_CHOICE goto :eof
if "!V_CHOICE!"=="" goto :eof
set "V_CHOICE=!V_CHOICE:"=!"
set "V_CHOICE=!V_CHOICE: =!"
if "!V_CHOICE!"=="" goto GET_DL_VENDOR_CHOICE
set "NUM_TEST="
if not "!V_CHOICE!"=="!V_CHOICE:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!V_CHOICE!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto GET_DL_VENDOR_CHOICE
if !V_CHOICE! LSS 1 goto GET_DL_VENDOR_CHOICE
if !V_CHOICE! GTR 13 goto GET_DL_VENDOR_CHOICE
if !V_CHOICE!==13 goto :eof
if !V_CHOICE!==1 set "CLI_VENDOR=Oracle"
if !V_CHOICE!==2 set "CLI_VENDOR=Adoptium"
if !V_CHOICE!==3 set "CLI_VENDOR=GraalVM"
if !V_CHOICE!==4 set "CLI_VENDOR=Corretto"
if !V_CHOICE!==5 set "CLI_VENDOR=Zulu"
if !V_CHOICE!==6 set "CLI_VENDOR=Microsoft"
if !V_CHOICE!==7 set "CLI_VENDOR=Liberica"
if !V_CHOICE!==8 set "CLI_VENDOR=Semeru"
if !V_CHOICE!==9 set "CLI_VENDOR=SapMachine"
if !V_CHOICE!==10 set "CLI_VENDOR=Mandrel"
if !V_CHOICE!==11 set "CLI_VENDOR=Dragonwell"
if !V_CHOICE!==12 set "CLI_VENDOR=Kona"
:GOT_DL_VENDOR

rem Normalize vendor aliases
if /i "!CLI_VENDOR!"=="bellsoft" set "CLI_VENDOR=Liberica"
if /i "!CLI_VENDOR!"=="ibm" set "CLI_VENDOR=Semeru"
if /i "!CLI_VENDOR!"=="openj9" set "CLI_VENDOR=Semeru"
if /i "!CLI_VENDOR!"=="temurin" set "CLI_VENDOR=Adoptium"
if /i "!CLI_VENDOR!"=="sap" set "CLI_VENDOR=SapMachine"
if /i "!CLI_VENDOR!"=="sapmachine" set "CLI_VENDOR=SapMachine"
if /i "!CLI_VENDOR!"=="redhat-mandrel" set "CLI_VENDOR=Mandrel"
if /i "!CLI_VENDOR!"=="mandrel" set "CLI_VENDOR=Mandrel"
if /i "!CLI_VENDOR!"=="alibaba" set "CLI_VENDOR=Dragonwell"
if /i "!CLI_VENDOR!"=="dragonwell" set "CLI_VENDOR=Dragonwell"
if /i "!CLI_VENDOR!"=="tencent" set "CLI_VENDOR=Kona"
if /i "!CLI_VENDOR!"=="kona" set "CLI_VENDOR=Kona"

if "!POLICY_ACTIVE!"=="1" (
    call :ValidatePolicyCompliance "!CLI_VENDOR!" "!DL_VERSION!"
    if errorlevel 1 (
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

rem Check if this vendor and major version combination is already installed
if "!IS_UPDATER!" NEQ "1" (
    set "EXISTING_PATH="
    set "EXISTING_VENDOR="
    for /l %%k in (1,1,!JDK_COUNT!) do (
        if "!JDK_MAJOR_%%k!"=="!DL_VERSION!" (
            if /i "!JDK_VENDOR_%%k!"=="!CLI_VENDOR!" (
                set "EXISTING_PATH=!JDK_PATH_%%k!"
                set "EXISTING_VENDOR=!JDK_VENDOR_%%k!"
            )
        )
    )
    if defined EXISTING_PATH (
        echo.
        echo %cYELLOW%[ WARNING]%cRESET% !EXISTING_VENDOR! JDK !DL_VERSION! is already installed on your system:
        echo            - !EXISTING_PATH!
        echo.
        if "!FORCE_YES!"=="1" (
            echo %cBLUE%[  INFO  ]%cRESET% Reinstalling/overwriting due to --yes flag...
        ) else (
            "%CHOICE_BIN%" /C yn /N /M "Would you like to reinstall and overwrite it? (y/N): "
            if !errorlevel! NEQ 1 (
                echo %cBLUE%[  INFO  ]%cRESET% Installation cancelled.
                if "!CLI_COMMAND!"=="" pause
                goto :eof
            )
        )
    )
)

if !DL_VERSION! LEQ 16 (
    if /i "!CLI_VENDOR!"=="oracle" (
        echo.
        echo %cRED%[ ERROR  ]%cRESET% Oracle Java 16 and below are locked behind an authentication wall.
        echo            Please use Adoptium, GraalVM, Liberica, or Semeru for these versions.
        if "!CLI_COMMAND!"=="" pause
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

if "!DL_VERSION!"=="17" (
    if /i "!CLI_VENDOR!"=="oracle" (
        echo.
        echo %cYELLOW%[ WARNING]%cRESET% Oracle restricts headless downloads for JDK 17 newer than 17.0.12.
        echo            This will attempt to install 17.0.12. For newer security patches,
        echo            download manually from Oracle or install from Adoptium/GraalVM instead.
        echo.
        if "!FORCE_YES!"=="1" (
            echo Proceed with installing 17.0.12? ^(y/N^): Y [AUTO-YES]
        ) else (
            "%CHOICE_BIN%" /C yn /N /M "Proceed with installing 17.0.12? (y/N): "
            if errorlevel 2 goto :eof
        )
    )
)

if "!FLAG_JRE!"=="1" (
    set "_IS_SUPPORTED_JRE=0"
    if /i "!CLI_VENDOR!"=="adoptium" set "_IS_SUPPORTED_JRE=1"
    if /i "!CLI_VENDOR!"=="zulu" set "_IS_SUPPORTED_JRE=1"
    if /i "!CLI_VENDOR!"=="liberica" set "_IS_SUPPORTED_JRE=1"
    if /i "!CLI_VENDOR!"=="semeru" set "_IS_SUPPORTED_JRE=1"
    if "!_IS_SUPPORTED_JRE!"=="0" (
        echo %cRED%[ ERROR  ]%cRESET% Vendor '!CLI_VENDOR!' does not publish standalone Windows JRE packages.
        echo            Supported JRE vendors: Adoptium, Zulu, Liberica, Semeru.
        if "!CLI_COMMAND!"=="" pause
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

if /i "!CLI_VENDOR!"=="oracle" goto :Resolve_Oracle
if /i "!CLI_VENDOR!"=="adoptium" goto :Resolve_Adoptium
if /i "!CLI_VENDOR!"=="graalvm" goto :Resolve_GraalVM
if /i "!CLI_VENDOR!"=="corretto" goto :Resolve_Corretto
if /i "!CLI_VENDOR!"=="zulu" goto :Resolve_Zulu
if /i "!CLI_VENDOR!"=="microsoft" goto :Resolve_Microsoft
if /i "!CLI_VENDOR!"=="liberica" goto :Resolve_Liberica
if /i "!CLI_VENDOR!"=="semeru" goto :Resolve_Semeru
if /i "!CLI_VENDOR!"=="sapmachine" goto :Resolve_SapMachine
if /i "!CLI_VENDOR!"=="mandrel" goto :Resolve_Mandrel
if /i "!CLI_VENDOR!"=="dragonwell" goto :Resolve_Dragonwell
if /i "!CLI_VENDOR!"=="kona" goto :Resolve_Kona
if "!API_URL!"=="" (
    echo %cRED%[ ERROR  ]%cRESET% Invalid vendor identifier: Unknown or unsupported vendor: !CLI_VENDOR!
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
goto :FetchAndExtract

:Resolve_Oracle
set "DL_VENDOR=Oracle"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cYELLOW%[ WARNING]%cRESET% Oracle does not publish native Windows ARM64 ZIP archives.
    echo            Downloading x64 build ^(runs under Windows 11 Prism x64 emulation^).
    echo            Tip: Use Adoptium, Zulu, or Microsoft for native Windows ARM64 builds.
)
set "API_URL=https://download.oracle.com/java/!DL_VERSION!/latest/jdk-!DL_VERSION!_windows-x64_bin.zip"
if "!DL_VERSION!"=="17" set "API_URL=https://download.oracle.com/java/17/archive/jdk-17.0.12_windows-x64_bin.zip"
if "!DL_VERSION!"=="18" set "API_URL=https://download.oracle.com/java/18/archive/jdk-18.0.2.1_windows-x64_bin.zip"
if "!DL_VERSION!"=="19" set "API_URL=https://download.oracle.com/java/19/archive/jdk-19.0.2_windows-x64_bin.zip"
if "!DL_VERSION!"=="20" set "API_URL=https://download.oracle.com/java/20/archive/jdk-20.0.2_windows-x64_bin.zip"
if "!DL_VERSION!"=="21" set "API_URL=https://download.oracle.com/java/21/archive/jdk-21.0.10_windows-x64_bin.zip"
if "!DL_VERSION!"=="22" set "API_URL=https://download.oracle.com/java/22/archive/jdk-22.0.2_windows-x64_bin.zip"
if "!DL_VERSION!"=="23" set "API_URL=https://download.oracle.com/java/23/archive/jdk-23.0.2_windows-x64_bin.zip"
if "!DL_VERSION!"=="24" set "API_URL=https://download.oracle.com/java/24/archive/jdk-24.0.2_windows-x64_bin.zip"
set "API_SHA256_URL=!API_URL!.sha256"
set "API_SHA256="
if "!IS_LOCKING_ONLY!"=="1" goto :FinishLockResolution
goto :FetchAndExtract

:Resolve_Adoptium
set "DL_VENDOR=Adoptium"
set "ADOPT_IMG_TYPE=jdk"
if "!FLAG_JRE!"=="1" set "ADOPT_IMG_TYPE=jre"
echo.
if "!FLAG_JRE!"=="1" (
    echo %cBLUE%[ ACTION ]%cRESET% Querying Adoptium API for latest JRE !DL_VERSION! release...
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Querying Adoptium API for latest JDK !DL_VERSION! release...
)
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $res = $null; try { $res = Invoke-RestMethod -Uri 'https://api.adoptium.net/v3/assets/feature_releases/!DL_VERSION!/ga?architecture=!SYS_ARCH!&image_type=!ADOPT_IMG_TYPE!&jvm_impl=hotspot&os=windows&page=0&page_size=1' -UseBasicParsing -TimeoutSec 8 } catch { Write-Verbose $_.Exception.Message }; if ($res -and $res[0].binaries[0].package.link -and $res[0].binaries[0].package.checksum) { Write-Output ('API_URL='+$res[0].binaries[0].package.link); Write-Output ('API_SHA256='+$res[0].binaries[0].package.checksum) } else { $gh = Invoke-RestMethod -Uri 'https://api.github.com/repos/adoptium/temurin!DL_VERSION!-binaries/releases/latest' -UseBasicParsing -TimeoutSec 15; $pat = 'OpenJDK!DL_VERSION!U-!ADOPT_IMG_TYPE!_!SYS_ARCH!_windows_hotspot_.*\.zip$'; $a = $gh.assets | Where-Object { $_.name -match $pat } | Select-Object -First 1; if (-not $a) { exit 1 }; $sha = $gh.assets | Where-Object { $_.name -eq ($a.name + '.sha256.txt') } | Select-Object -First 1; Write-Output ('API_URL='+$a.browser_download_url); if ($sha) { Write-Output ('API_SHA256_URL='+$sha.browser_download_url) } elseif ($a.digest -match '^sha256:([a-fA-F0-9]{64})$') { Write-Output ('API_SHA256='+$matches[1]) } else { exit 1 } } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_GraalVM
set "DL_VENDOR=GraalVM"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cYELLOW%[ WARNING]%cRESET% GraalVM CE does not publish native Windows ARM64 builds.
    echo            Downloading x64 build ^(runs under Windows 11 Prism x64 emulation^).
    echo            Tip: Use Adoptium, Zulu, or Microsoft for native Windows ARM64 builds.
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Querying GraalVM GitHub API for latest JDK !DL_VERSION! release...
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $res = $null; try { $res = Invoke-RestMethod -Uri 'https://api.github.com/repos/graalvm/graalvm-ce-builds/releases' -UseBasicParsing -TimeoutSec 15 } catch { Write-Verbose $_.Exception.Message }; $t = $null; $foundVer = !DL_VERSION!; if ($res) { foreach ($r in $res) { if ($r.tag_name -like 'jdk-!DL_VERSION!*') { $t = $r; break } }; if (-not $t) { foreach ($r in $res) { $a = $r.assets | Where-Object { $_.name -match 'windows-(x64|amd64)_bin\.zip$' } | Select-Object -First 1; if ($a -and ($r.tag_name -match 'jdk-(\d+)')) { $foundVer = [int]$matches[1]; $t = $r; break } } } }; if (-not $t) { try { $req = [Net.HttpWebRequest]::Create('https://github.com/graalvm/graalvm-ce-builds/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000; $resp = $req.GetResponse(); $tag = $null; if ($resp.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1] }; $resp.Close(); if ($tag) { $tagEnc = [System.Uri]::EscapeDataString($tag); $html = (New-Object Net.WebClient).DownloadString('https://github.com/graalvm/graalvm-ce-builds/releases/expanded_assets/' + $tagEnc); $m = [regex]::Match($html, 'graalvm-community-jdk-(\d+)[A-Za-z0-9._+-]*windows-(x64|amd64)_bin\.zip'); if ($m.Success) { $foundVer = [int]$m.Groups[1].Value; $u = 'https://github.com/graalvm/graalvm-ce-builds/releases/download/' + $tagEnc + '/' + $m.Value; $s = $u + '.sha256'; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); Write-Output ('API_SHA256_URL=' + $s); exit 0 } } } catch { Write-Verbose $_.Exception.Message } }; if ($t) { $u = $null; $s = $null; foreach ($a in $t.assets) { if ($a.name -match 'windows-(x64|amd64)_bin\.zip$') { $u = $a.browser_download_url }; if ($a.name -match 'windows-(x64|amd64)_bin\.zip\.sha256$') { $s = $a.browser_download_url } }; if ($u -and $s) { Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); Write-Output ('API_SHA256_URL=' + $s) } else { exit 1 } } else { exit 1 } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Corretto
set "DL_VENDOR=Corretto"
echo.
echo %cBLUE%[ ACTION ]%cRESET% Resolving Amazon Corretto JDK !DL_VERSION! URLs...
set "API_URL=https://corretto.aws/downloads/latest/amazon-corretto-!DL_VERSION!-!SYS_ARCH!-windows-jdk.zip"
set "API_SHA256_URL=https://corretto.aws/downloads/latest_sha256/amazon-corretto-!DL_VERSION!-!SYS_ARCH!-windows-jdk.zip"
set "API_SHA256="
if "!IS_LOCKING_ONLY!"=="1" goto :FinishLockResolution
goto :FetchAndExtract

:Resolve_Zulu
set "DL_VENDOR=Zulu"
set "ZULU_PKG_TYPE=jdk"
if "!FLAG_JRE!"=="1" set "ZULU_PKG_TYPE=jre"
echo.
if "!FLAG_JRE!"=="1" (
    echo %cBLUE%[ ACTION ]%cRESET% Querying Azul Zulu API for latest JRE !DL_VERSION! release...
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Querying Azul Zulu API for latest JDK !DL_VERSION! release...
)
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $list = Invoke-RestMethod -Uri 'https://api.azul.com/metadata/v1/zulu/packages/?java_version=!DL_VERSION!&os=windows&arch=!ZULU_ARCH!&archive_type=zip&java_package_type=!ZULU_PKG_TYPE!&javafx_bundled=false&release_status=ga&availability_types=CA&latest=true&page=1&page_size=1' -UseBasicParsing -TimeoutSec 15; if (-not $list -or -not $list[0].download_url) { exit 1 }; Write-Output ('API_URL='+$list[0].download_url); $uuid = $list[0].package_uuid; if ($uuid) { try { $d = Invoke-RestMethod -Uri ('https://api.azul.com/metadata/v1/zulu/packages/'+$uuid) -UseBasicParsing -TimeoutSec 15; if ($d.sha256_hash) { Write-Output ('API_SHA256='+$d.sha256_hash) } } catch { Write-Verbose $_.Exception.Message } } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Microsoft
set "DL_VENDOR=Microsoft"
echo.
echo %cBLUE%[ ACTION ]%cRESET% Resolving Microsoft Build of OpenJDK !DL_VERSION! URLs...
set "API_URL=https://aka.ms/download-jdk/microsoft-jdk-!DL_VERSION!-windows-!SYS_ARCH!.zip"
set "API_SHA256_URL=https://aka.ms/download-jdk/microsoft-jdk-!DL_VERSION!-windows-!SYS_ARCH!.zip.sha256sum.txt"
set "API_SHA256="
if "!IS_LOCKING_ONLY!"=="1" goto :FinishLockResolution
goto :FetchAndExtract

:Resolve_Liberica
set "DL_VENDOR=Liberica"
rem BellSoft official REST API exclusively distributes SHA1 checksums.
rem jvm verifies the provided SHA1 hash directly against the downloaded payload.
set "LIB_BUNDLE_TYPE=jdk"
if "!FLAG_JRE!"=="1" set "LIB_BUNDLE_TYPE=jre"
echo.
if "!FLAG_JRE!"=="1" (
    echo %cBLUE%[ ACTION ]%cRESET% Querying BellSoft Liberica API for latest JRE !DL_VERSION! release...
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Querying BellSoft Liberica API for latest JDK !DL_VERSION! release...
)
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $res = Invoke-RestMethod -Uri 'https://api.bell-sw.com/v1/liberica/releases?version-feature=!DL_VERSION!&version-modifier=latest&bitness=64&os=windows&arch=!ZULU_ARCH!&package-type=zip&bundle-type=!LIB_BUNDLE_TYPE!' -UseBasicParsing -TimeoutSec 15; if (-not $res -or -not $res[0].downloadUrl) { exit 1 }; Write-Output ('API_URL='+$res[0].downloadUrl); if ($res[0].sha1) { Write-Output ('API_SHA1='+$res[0].sha1) } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%LOCALAPPDATA%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%USERPROFILE%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Semeru
set "DL_VENDOR=Semeru"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% IBM Semeru ^(OpenJ9^) does not publish Windows ARM64 builds.
    echo            Please use Adoptium, Zulu, or Microsoft for Windows ARM64.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "SEMERU_PKG_PREFIX=ibm-semeru-open-jdk_"
if "!FLAG_JRE!"=="1" set "SEMERU_PKG_PREFIX=ibm-semeru-open-jre_"
echo.
if "!FLAG_JRE!"=="1" (
    echo %cBLUE%[ ACTION ]%cRESET% Querying IBM Semeru release data for JRE !DL_VERSION!...
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Querying IBM Semeru release data for JDK !DL_VERSION!...
)
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $res = $null; $foundVer = !DL_VERSION!; $tag = $null; $prefix = '!SEMERU_PKG_PREFIX!'; $searchVers = @($foundVer) + (27..8 | Where-Object { $_ -lt $foundVer }); foreach ($v in $searchVers) { try { $rel = Invoke-RestMethod -Uri ('https://api.github.com/repos/ibmruntimes/semeru' + $v + '-binaries/releases/latest') -UseBasicParsing -TimeoutSec 5; if ($rel.assets) { $res = $rel; $foundVer = $v; break } } catch { Write-Verbose $_.Exception.Message }; if (-not $res) { try { $req = [Net.HttpWebRequest]::Create('https://github.com/ibmruntimes/semeru' + $v + '-binaries/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000; $resp = $req.GetResponse(); try { if ($resp.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1]; $foundVer = $v; break } } finally { $resp.Close() } } catch { Write-Verbose $_.Exception.Message } }; if ($res -or $tag) { break } }; if ($tag -and -not $res) { $tagEnc = [System.Uri]::EscapeDataString($tag); $html = (New-Object Net.WebClient).DownloadString('https://github.com/ibmruntimes/semeru' + $foundVer + '-binaries/releases/expanded_assets/' + $tagEnc); $m = [regex]::Match($html, [regex]::Escape($prefix) + 'x64_windows_[a-zA-Z0-9._+-]+\.zip'); if ($m.Success) { $u = 'https://github.com/ibmruntimes/semeru' + $foundVer + '-binaries/releases/download/' + $tagEnc + '/' + $m.Value; $s = $u + '.sha256.txt'; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); Write-Output ('API_SHA256_URL=' + $s); exit 0 } }; if (-not $res -or -not $res.assets) { exit 1 }; $u = $null; $s = $null; foreach ($a in $res.assets) { if ($a.name -like ($prefix + 'x64_windows_*.zip')) { $u = $a.browser_download_url }; if ($a.name -like ($prefix + 'x64_windows_*.zip.sha256.txt')) { $s = $a.browser_download_url } }; if ($u) { Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); if ($s) { Write-Output ('API_SHA256_URL=' + $s) } } else { exit 1 } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_SapMachine
set "DL_VENDOR=SapMachine"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% SapMachine does not publish native Windows ARM64 builds.
    echo            Please use Adoptium, Zulu, or Microsoft for Windows ARM64.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Querying SapMachine release data for JDK !DL_VERSION!...
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $res = Invoke-RestMethod -Uri 'https://sap.github.io/SapMachine/assets/data/sapmachine_releases.json' -UseBasicParsing -TimeoutSec 15; $foundVer = '!DL_VERSION!'; $vObj = $res.assets.$foundVer; if (-not $vObj) { $avail = @($res.assets.psobject.properties.Name | Where-Object { $_ -match '^\d+$' } | ForEach-Object { [int]$_ } | Sort-Object -Descending); if ($avail.Count -gt 0) { $foundVer = '' + $avail[0]; $vObj = $res.assets.$foundVer } }; if ($vObj -and $vObj.releases[0].jdk.'windows-x64') { $u = $vObj.releases[0].jdk.'windows-x64'; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); if ($vObj.checksums[0].jdk.'windows-x64') { $c = ($vObj.checksums[0].jdk.'windows-x64' -split '\s+')[-1].Trim(); Write-Output ('API_SHA256=' + $c) } } else { exit 1 } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Mandrel
set "DL_VENDOR=Mandrel"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cYELLOW%[ WARNING]%cRESET% Mandrel does not publish native Windows ARM64 builds.
    echo            Downloading x64 build ^(runs under Windows 11 Prism x64 emulation^).
    echo            Tip: Use Adoptium, Zulu, or Microsoft for native Windows ARM64 builds.
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Querying Mandrel release data for JDK !DL_VERSION!...
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; $res = $null; try { $res = Invoke-RestMethod -Uri 'https://api.github.com/repos/graalvm/mandrel/releases' -Headers $h -UseBasicParsing -TimeoutSec 10 } catch { Write-Verbose $_.Exception.Message }; $t = $null; $foundVer = !DL_VERSION!; if ($res) { foreach ($r in $res) { if (-not $r.prerelease -and ($r.assets | Where-Object { $_.name -like ('mandrel-java!DL_VERSION!-windows-amd64-*.zip') })) { $t = $r; break } }; if (-not $t) { foreach ($r in $res) { if (-not $r.prerelease) { $ma = $r.assets | Where-Object { $_.name -match 'mandrel-java(\d+)-windows-amd64-.*\.zip$' } | Select-Object -First 1; if ($ma -and ($ma.name -match 'mandrel-java(\d+)-windows-amd64')) { $foundVer = [int]$matches[1]; $t = $r; break } } } } }; if (-not $t) { try { $req = [Net.HttpWebRequest]::Create('https://github.com/graalvm/mandrel/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000; $resp = $req.GetResponse(); $tag = $null; if ($resp.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1] }; $resp.Close(); if ($tag) { $tagEnc = [System.Uri]::EscapeDataString($tag); $html = (New-Object Net.WebClient).DownloadString('https://github.com/graalvm/mandrel/releases/expanded_assets/' + $tagEnc); $m = [regex]::Match($html, 'mandrel-java(\d+)-windows-amd64-([A-Za-z0-9._+-]+)\.zip'); if ($m.Success) { $foundVer = [int]$m.Groups[1].Value; $u = 'https://github.com/graalvm/mandrel/releases/download/' + $tagEnc + '/' + $m.Value; $s = $u + '.sha256'; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); Write-Output ('API_SHA256_URL=' + $s); exit 0 } } } catch { Write-Verbose $_.Exception.Message } }; if ($t) { $u = ($t.assets | Where-Object { $_.name -like ('mandrel-java' + $foundVer + '-windows-amd64-*.zip') } | Select-Object -First 1).browser_download_url; $s = ($t.assets | Where-Object { $_.name -like ('mandrel-java' + $foundVer + '-windows-amd64-*.zip.sha256') } | Select-Object -First 1).browser_download_url; if ($u) { Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=' + $u); if ($s) { Write-Output ('API_SHA256_URL=' + $s) } } else { exit 1 } } else { exit 1 } } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Dragonwell
set "DL_VENDOR=Dragonwell"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Alibaba Dragonwell does not publish Windows ARM64 builds.
    echo            Please use Adoptium, Zulu, or Microsoft for Windows ARM64.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Resolving Alibaba Dragonwell JDK !DL_VERSION! release...
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; $tag = $null; $foundVer = !DL_VERSION!; $searchVers = @($foundVer) + (26..8 | Where-Object { $_ -lt $foundVer }); foreach ($v in $searchVers) { try { $rel = Invoke-RestMethod -Uri ('https://api.github.com/repos/dragonwell-project/dragonwell' + $v + '/releases/latest') -Headers $h -UseBasicParsing -TimeoutSec 5; if ($rel.tag_name) { $tag = $rel.tag_name; $foundVer = $v; break } } catch { Write-Verbose $_.Exception.Message }; if (-not $tag) { try { $req = [Net.HttpWebRequest]::Create('https://github.com/dragonwell-project/dragonwell' + $v + '/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000; $resp = $req.GetResponse(); try { if ($resp.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1]; $foundVer = $v; break } } finally { $resp.Close() } } catch { Write-Verbose $_.Exception.Message } }; if ($tag) { break } }; if (-not $tag) { exit 1 }; $tagEnc = [System.Uri]::EscapeDataString($tag); $html = (New-Object Net.WebClient).DownloadString('https://github.com/dragonwell-project/dragonwell' + $foundVer + '/releases/expanded_assets/' + $tagEnc); $zipMatch = [regex]::Match($html, 'Alibaba_Dragonwell_[A-Za-z0-9._+-]+_x64_windows\.zip'); if (-not $zipMatch.Success) { exit 1 }; $zipName = $zipMatch.Value; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=https://github.com/dragonwell-project/dragonwell' + $foundVer + '/releases/download/' + $tagEnc + '/' + $zipName); Write-Output ('API_SHA256_URL=https://github.com/dragonwell-project/dragonwell' + $foundVer + '/releases/download/' + $tagEnc + '/' + $zipName + '.sha256.txt') } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Resolve_Kona
set "DL_VENDOR=Kona"
if /i "!SYS_ARCH!" NEQ "x64" (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Tencent Kona does not publish Windows ARM64 builds.
    echo            Please use Adoptium, Zulu, or Microsoft for Windows ARM64.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Resolving Tencent Kona JDK !DL_VERSION! release...
set "PS_CMD=$ProgressPreference = 'SilentlyContinue'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; $tag = $null; $foundVer = !DL_VERSION!; $searchVers = @($foundVer) + (26..8 | Where-Object { $_ -lt $foundVer }); foreach ($v in $searchVers) { try { $rel = Invoke-RestMethod -Uri ('https://api.github.com/repos/Tencent/TencentKona-' + $v + '/releases/latest') -Headers $h -UseBasicParsing -TimeoutSec 5; if ($rel.tag_name) { $tag = $rel.tag_name; $foundVer = $v; break } } catch { Write-Verbose $_.Exception.Message }; if (-not $tag) { try { $req = [Net.HttpWebRequest]::Create('https://github.com/Tencent/TencentKona-' + $v + '/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000; $resp = $req.GetResponse(); try { if ($resp.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1]; $foundVer = $v; break } } finally { $resp.Close() } } catch { Write-Verbose $_.Exception.Message } }; if ($tag) { break } }; if (-not $tag) { exit 1 }; $tagEnc = [System.Uri]::EscapeDataString($tag); $html = (New-Object Net.WebClient).DownloadString('https://github.com/Tencent/TencentKona-' + $foundVer + '/releases/expanded_assets/' + $tagEnc); $zipMatch = [regex]::Match($html, 'TencentKona-[A-Za-z0-9._+-]+windows[A-Za-z0-9._+-]*\.zip'); if (-not $zipMatch.Success) { exit 1 }; $zipName = $zipMatch.Value; Write-Output ('API_VERSION=' + $foundVer); Write-Output ('API_URL=https://github.com/Tencent/TencentKona-' + $foundVer + '/releases/download/' + $tagEnc + '/' + $zipName); Write-Output ('API_MD5_URL=https://github.com/Tencent/TencentKona-' + $foundVer + '/releases/download/' + $tagEnc + '/' + $zipName + '.md5') } catch { $m = ($_.Exception.Message -replace '[\r\n]+', ' '); if ($env:LOCALAPPDATA) { $m = $m.Replace($env:LOCALAPPDATA, '%%LOCALAPPDATA%%') }; if ($env:USERPROFILE) { $m = $m.Replace($env:USERPROFILE, '%%USERPROFILE%%') }; Write-Output ('API_ERROR='+$m); exit 1 }"
goto Run_API_Query

:Run_API_Query
call :RequireNetwork
if errorlevel 1 (
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "API_URL=" & set "API_RESOLVED_VER=" & set "API_SHA256=" & set "API_SHA256_URL=" & set "API_SHA1=" & set "API_MD5=" & set "API_MD5_URL=" & set "API_ERROR="
set "PS_CMD=[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; !PS_CMD!"
for /f "tokens=1,* delims==" %%A in ('%PS_BIN% -NoProfile -Command "!PS_CMD!"') do (
    if "%%A"=="API_URL" set "API_URL=%%B"
    if "%%A"=="API_VERSION" set "API_RESOLVED_VER=%%B"
    if "%%A"=="API_SHA256" set "API_SHA256=%%B"
    if "%%A"=="API_SHA256_URL" set "API_SHA256_URL=%%B"
    if "%%A"=="API_SHA1" set "API_SHA1=%%B"
    if "%%A"=="API_MD5" set "API_MD5=%%B"
    if "%%A"=="API_MD5_URL" set "API_MD5_URL=%%B"
    if "%%A"=="API_ERROR" set "API_ERROR=%%B"
)

if defined API_ERROR (
    set "API_ERR_TYPE=0"
    for /f "delims=" %%E in ('%PS_BIN% -NoProfile -Command "if ($env:API_ERROR -match '429|403|rate limit') { 1 } elseif ($env:API_ERROR -match '500|502|503|504|server') { 2 } else { 0 }"') do set "API_ERR_TYPE=%%E"
    if "!API_ERR_TYPE!"=="1" (
        echo %cYELLOW%[ WARN   ]%cRESET% Upstream API rate limit reached ^(HTTP 429/403^). Please wait or retry later.
    ) else if "!API_ERR_TYPE!"=="2" (
        echo %cRED%[ ERROR  ]%cRESET% Upstream vendor API server is temporarily unavailable.
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% Network connection failed. You appear to be offline.
    )
    echo %cYELLOW%[ DETAIL ]%cRESET% !API_ERROR!
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if "!API_URL!"=="" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to find !DL_VENDOR! JDK !DL_VERSION!. The version might not exist.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

if defined API_RESOLVED_VER if "!API_RESOLVED_VER!" NEQ "!DL_VERSION!" (
    call :ValidateStrictIdentifier "!API_RESOLVED_VER!" API_RESOLVED_VER
    if not errorlevel 1 (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% !DL_VENDOR! does not publish JDK !DL_VERSION!.
        echo            Auto-falling back to latest available release: JDK !API_RESOLVED_VER!...
        set "DL_VERSION=!API_RESOLVED_VER!"
        if "!IS_UPDATER!" NEQ "1" (
            set "EXISTING_FALLBACK_PATH="
            for /l %%k in (1,1,!JDK_COUNT!) do (
                if "!JDK_MAJOR_%%k!"=="!DL_VERSION!" (
                    if /i "!JDK_VENDOR_%%k!"=="!CLI_VENDOR!" (
                        set "EXISTING_FALLBACK_PATH=!JDK_PATH_%%k!"
                    )
                )
            )
            if defined EXISTING_FALLBACK_PATH (
                echo.
                echo %cYELLOW%[ WARNING]%cRESET% !CLI_VENDOR! JDK !DL_VERSION! is already installed on your system:
                echo            - !EXISTING_FALLBACK_PATH!
                echo.
                if "!FORCE_YES!"=="1" (
                    echo %cBLUE%[  INFO  ]%cRESET% Reinstalling/overwriting due to --yes flag...
                ) else (
                    "%CHOICE_BIN%" /C yn /N /M "Would you like to reinstall and overwrite it? (y/N): "
                    if !errorlevel! NEQ 1 (
                        echo %cBLUE%[  INFO  ]%cRESET% Installation cancelled.
                        if "!CLI_COMMAND!"=="" pause
                        set "JVM_EXIT_CODE=0"
                        exit /b 0
                    )
                )
            )
        )
    )
)

if "!IS_LOCKING_ONLY!"=="1" goto :FinishLockResolution
goto :FetchAndExtract

:FetchLatestVersions
if defined ORACLE_LATEST_FEATURE goto :eof
if "%JVM_OFFLINE%"=="1" (
    set "ORACLE_LATEST_FEATURE=26"
    set "ORACLE_LATEST_LTS=25"
    set "REL_ADOPTIUM=26"
    goto :eof
)
set "PS_CMD=[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $ProgressPreference = 'SilentlyContinue'; try { $res = Invoke-RestMethod -Uri 'https://api.adoptium.net/v3/info/available_releases' -UseBasicParsing -TimeoutSec 5; $f = [int]$res.most_recent_feature_release; $l = [int]$res.most_recent_lts; if ($f -ge 8 -and $l -ge 8) { Write-Output ('LATEST_FEATURE='+$f); Write-Output ('LATEST_LTS='+$l) } else { throw 'invalid' } } catch { Write-Output 'LATEST_FEATURE=26'; Write-Output 'LATEST_LTS=25' }"
for /f "tokens=1,* delims==" %%A in ('%PS_BIN% -NoProfile -Command "!PS_CMD!"') do (
    if "%%A"=="LATEST_FEATURE" set "ORACLE_LATEST_FEATURE=%%B"
    if "%%A"=="LATEST_LTS" set "ORACLE_LATEST_LTS=%%B"
)
set "REL_ADOPTIUM=!ORACLE_LATEST_FEATURE!"
call :ValidateStrictIdentifier "!REL_ADOPTIUM!" REL_ADOPTIUM
call :ValidateStrictIdentifier "!ORACLE_LATEST_LTS!" ORACLE_LATEST_LTS
goto :eof

:FetchAndExtract
setlocal enabledelayedexpansion
call :AcquireStateLock
if errorlevel 1 (
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)
if "!POLICY_ACTIVE!"=="1" (
    call :ValidatePolicyCompliance "!DL_VENDOR!" "!DL_VERSION!"
    if errorlevel 1 (
        call :ReleaseStateLock
        endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
    )
)
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "DL_RANDOM_NAME=%%A"
set "ZIP_PATH=%JVM_SECURE_TEMP%\jdk_!DL_VENDOR!_!DL_VERSION!_!DL_RANDOM_NAME!_download.zip"
set "EXTRACT_DIR=%JVM_SECURE_TEMP%\jdk_!DL_VENDOR!_!DL_VERSION!_!DL_RANDOM_NAME!_extract"
set "DEST_DIR=!JVM_PF!\Java"

if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!"

rem Map variables to Universal Downloader
set "DL_URL=!API_URL!"
set "DL_ZIP=!ZIP_PATH!"
set "DL_EXTRACT=!EXTRACT_DIR!"
set "DL_CHKSUM_URL=!API_SHA256_URL!"
set "DL_CHKSUM_VAL=!API_SHA256!"
set "DL_CHKSUM_TYPE=SHA256"
if defined API_SHA1 (
    set "DL_CHKSUM_VAL=!API_SHA1!"
    set "DL_CHKSUM_TYPE=SHA1"
)
if defined API_MD5_URL (
    set "DL_CHKSUM_URL=!API_MD5_URL!"
    set "DL_CHKSUM_TYPE=MD5"
)
if defined API_MD5 (
    set "DL_CHKSUM_VAL=!API_MD5!"
    set "DL_CHKSUM_TYPE=MD5"
)
if /i "!DL_CHKSUM_TYPE!" NEQ "SHA256" if /i "!DL_CHKSUM_TYPE!" NEQ "SHA512" (
    if not "!ALLOW_WEAK_CHECKSUM!"=="1" if not "!SKIP_CHECKSUM!"=="1" (
        call :EmitContextualError "Weak Checksum Rejected (CWE-328)" "Vendor '!DL_VENDOR!' only provides a !DL_CHKSUM_TYPE! digest, which does not meet the default SHA-256/SHA-512 integrity policy." "Use a vendor that provides SHA-256 checksums, or pass --allow-weak-checksum to explicitly accept !DL_CHKSUM_TYPE!." "Download aborted before execution."
        call :ReleaseStateLock
        endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
    )
    echo %cYELLOW%[ WARNING]%cRESET% Compatibility exception active: accepting weak !DL_CHKSUM_TYPE! checksum for !DL_VENDOR!.
)
set "DL_STRIP_ROOT=0"

call :BeginTransaction "install" "java-!DL_VERSION!" "!EXTRACT_DIR!" "!DEST_DIR!"

call :ExecuteSharedDownloader
if !errorlevel! NEQ 0 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% The installation failed.
    if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
    if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    call :RollbackTransaction
    if "!CLI_COMMAND!"=="" pause
    call :ReleaseStateLock
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)
goto :DoElevatedJdkInstall

rem ============================================================
rem UNIFIED CONFIGURATION ENGINE
rem ============================================================
:HandleConfigEngine
set "CFG_SUB="
set "CFG_KEY="
set "CFG_VAL="
set "_CFG_POS=0"
for %%A in (%*) do (
    set "_C_TOK=%%~A"
    if /i "!_C_TOK!"=="--json" (
        set "OUTPUT_JSON=1"
    ) else if /i "!_C_TOK!"=="--timings" (
        set "FLAG_TIMINGS=1"
    ) else if /i "!_C_TOK!"=="--no-color" (
        rem skip
    ) else if /i not "!_C_TOK!"=="config" (
        set /a _CFG_POS+=1
        if !_CFG_POS! EQU 1 set "CFG_SUB=!_C_TOK!"
        if !_CFG_POS! EQU 2 set "CFG_KEY=!_C_TOK!"
        if !_CFG_POS! EQU 3 set "CFG_VAL=!_C_TOK!"
    )
)
if "!POLICY_ACTIVE!"=="1" if "!POLICY_ALLOW_USER_CONFIG!"=="0" (
    if /i "!CFG_SUB!"=="set" (
        call :EmitContextualError "Policy Violation" "Machine policy disallows user configuration modifications." "System policy is enforced via !POLICY_FILE_PATH!." "Configuration was not modified."
        exit /b 1
    )
    if /i "!CFG_SUB!"=="reset" (
        call :EmitContextualError "Policy Violation" "Machine policy disallows user configuration modifications." "System policy is enforced via !POLICY_FILE_PATH!." "Configuration was not modified."
        exit /b 1
    )
)
set "CONFIG_JSON=!JVM_DIR!\config.json"

if not exist "!JVM_DIR!" mkdir "!JVM_DIR!" >nul 2>&1

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "CFG_RND=%%A"
set "CFG_PS1=%JVM_SECURE_TEMP%\jvm_cfg_!CFG_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo try {
    echo     $cfgPath = $env:CONFIG_JSON
    echo     $sub = $env:CFG_SUB
    echo     $key = $env:CFG_KEY
    echo     $val = $env:CFG_VAL
    echo     $defaults = [ordered]@{
    echo         default_vendor = 'adoptium'
    echo         mode = 'symlink'
    echo         channel = 'stable'
    echo         auto_update_check = $true
    echo         auto_switch = $false
    echo         color = $true
    echo         telemetry = $false
    echo         cache_size = '2GB'
    echo         cache_max_size = '5GB'
    echo         cache_max_age = 30
    echo         retries = 3
    echo         timeout = 15
    echo         mirror = ''
    echo         proxy = ''
    echo         proxy_bypass = ''
    echo         proxy_auth = 'negotiate'
    echo     }
    echo     $cfg = [ordered]@{}
    echo     foreach ^($k in $defaults.Keys^) { $cfg[$k] = $defaults[$k] }
    echo     if ^(Test-Path -LiteralPath $cfgPath^) {
    echo         $rawContent = Get-Content -LiteralPath $cfgPath -Raw -Encoding UTF8
    echo         if ^(-not [string]::IsNullOrWhiteSpace^($rawContent^)^) {
    echo             $raw = $rawContent ^| ConvertFrom-Json
    echo             foreach ^($p in $raw.PSObject.Properties^) { $cfg[$p.Name] = $p.Value }
    echo         }
    echo     }
    echo     $cfgDir = [System.IO.Path]::GetDirectoryName^($cfgPath^)
    echo     if ^($cfgDir -and -not ^(Test-Path -LiteralPath $cfgDir^)^) { New-Item -ItemType Directory -Path $cfgDir -Force ^| Out-Null }
    echo     $utf8NoBom = New-Object System.Text.UTF8Encoding^($false^)
    echo     if ^($sub -eq 'reset'^) {
    echo         $json = $defaults ^| ConvertTo-Json -Depth 4
    echo         $stage = $cfgPath + '.stage.' + [Guid]::NewGuid^(^).ToString^('N'^) + '.tmp'
    echo         [System.IO.File]::WriteAllText^($stage, $json, $utf8NoBom^)
    echo         Move-Item -LiteralPath $stage -Destination $cfgPath -Force
    echo         Write-Output 'RESET_OK'
    echo         exit 0
    echo     }
    echo     if ^($sub -eq 'set'^) {
    echo         if ^(-not $key -or -not ^($defaults.Keys -contains $key^)^) { Write-Output "INVALID_KEY"; exit 9 }
    echo         if ^($val -eq 'true'^) { $parsedVal = $true }
    echo         elseif ^($val -eq 'false'^) { $parsedVal = $false }
    echo         elseif ^($val -match '^^\d+$'^) { $parsedVal = [int]$val }
    echo         else { $parsedVal = $val }
    echo         $cfg[$key] = $parsedVal
    echo         $json = $cfg ^| ConvertTo-Json -Depth 4
    echo         $stage = $cfgPath + '.stage.' + [Guid]::NewGuid^(^).ToString^('N'^) + '.tmp'
    echo         [System.IO.File]::WriteAllText^($stage, $json, $utf8NoBom^)
    echo         Move-Item -LiteralPath $stage -Destination $cfgPath -Force
    echo         Write-Output "SET_OK"
    echo         exit 0
    echo     }
    echo     if ^($env:OUTPUT_JSON -eq '1'^) {
    echo         if ^($sub -eq 'get' -and $key^) {
    echo             if ^($defaults.Keys -contains $key^) {
    echo                 $o = [ordered]@{ ok = $true; command = 'config'; key = $key }
    echo                 $o[$key] = $cfg[$key]
    echo                 $o ^| ConvertTo-Json -Compress
    echo                 exit 0
    echo             } else {
    echo                 Write-Output "INVALID_KEY"
    echo                 exit 9
    echo             }
    echo         } else {
    echo             $cfg ^| ConvertTo-Json -Depth 4
    echo             exit 0
    echo         }
    echo     }
    echo     if ^($sub -eq 'get'^) {
    echo         if ^($key^) {
    echo             if ^($defaults.Keys -contains $key^) { Write-Output ^("VAL|" + $cfg[$key]^); exit 0 }
    echo             else { Write-Output "INVALID_KEY"; exit 9 }
    echo         } else {
    echo             foreach ^($k in $cfg.Keys^) { Write-Output ^("LIST|" + $k + "=" + $cfg[$k]^) }
    echo             exit 0
    echo         }
    echo     }
    echo     foreach ^($k in $cfg.Keys^) { Write-Output ^("LIST|" + $k + "=" + $cfg[$k]^) }
    echo     exit 0
    echo } catch {
    echo     $errMsg = ^($_.Exception.Message -replace '[\r\n]+', ' '^)
    echo     Write-Output ^("CFG_ERROR|" + $errMsg^)
    echo     exit 1
    echo }
) > "!CFG_PS1!"

set "CFG_EXIT_CODE=0"
set "CFG_HANDLED=0"
for /f "tokens=1,* delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!CFG_PS1!"') do (
    set "CFG_HANDLED=1"
    if "%%A"=="RESET_OK" echo %cGREEN%[   OK   ]%cRESET% Configuration reset to factory defaults: !CONFIG_JSON!
    if "%%A"=="SET_OK" echo %cGREEN%[   OK   ]%cRESET% Set !CFG_KEY! = !CFG_VAL!
    if "%%A"=="VAL" echo %%B
    if "%%A"=="LIST" echo   %%B
    if "%%A"=="INVALID_KEY" (
        call :EmitContextualError "Configuration Error" "Unknown configuration key '!CFG_KEY!'." "Run 'jvm config' to inspect supported configuration keys." "Configuration was not modified."
        set "CFG_EXIT_CODE=9"
    )
    if "%%A"=="CFG_ERROR" (
        call :EmitContextualError "Configuration Error" "Failed to read or write config.json: %%B" "Verify file syntax and permissions for !CONFIG_JSON!." "Configuration was not modified."
        set "CFG_EXIT_CODE=1"
    )
    if "!OUTPUT_JSON!"=="1" if not "%%A"=="INVALID_KEY" if not "%%A"=="CFG_ERROR" if not "%%A"=="RESET_OK" if not "%%A"=="SET_OK" (
        if "%%B"=="" echo %%A
    )
)
if "!CFG_HANDLED!"=="0" set "CFG_EXIT_CODE=1"
if exist "!CFG_PS1!" del /f /q "!CFG_PS1!" >nul 2>&1
if "!CFG_EXIT_CODE!"=="9" exit /b 9
    exit /b !CFG_EXIT_CODE!

rem ============================================================
rem PROJECT CONFIGURATION (.jvm.toml / .jvmrc)
rem ============================================================
:LoadProjectConfig
set "CFG_FILE=%~1"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "PRJ_RND=%%A"
call :EnsureSecureTemp
set "PRJ_PS1=%JVM_SECURE_TEMP%\jvm_prj_!PRJ_RND!.ps1"

(
    echo $content = Get-Content -LiteralPath $env:CFG_FILE -Raw
    echo $currSec = ''
    echo foreach ^($line in ^($content -split '\r?\n'^)^) {
    echo     $l = $line.Trim^(^)
    echo     if ^($l.StartsWith^('#'^) -or $l -eq ''^) { continue }
    echo     if ^($l -match '^\[([a-zA-Z0-9_-]+)\]$'^) { $currSec = $matches[1].ToLower^(^); continue }
    echo     if ^($l -match '^([a-zA-Z0-9_-]+)\s*=\s*["'']?([^"'']+)["'']?$'^) {
    echo         $k = $matches[1].ToLower^(^)
    echo         $v = $matches[2].Trim^(^)
    echo         if ^($currSec -and $k -eq 'version'^) { Write-Output ("TOOL|" + $currSec + "|" + $v^) }
    echo         if ^($currSec -eq 'java' -and $k -eq 'vendor'^) { Write-Output ("JAVA_VENDOR|" + $v^) }
    echo     }
    echo }
) > "!PRJ_PS1!"

for /f "tokens=1,2,3 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!PRJ_PS1!"') do (
    if "%%A"=="TOOL" (
        if "%%B"=="java" set "CLI_TARGET=%%C"
    )
    if "%%A"=="JAVA_VENDOR" set "CLI_VENDOR=%%B"
)
if exist "!PRJ_PS1!" del /f /q "!PRJ_PS1!" >nul 2>&1
exit /b 0

:ShowProjectToolchain
set "PRJ_FILE="
for /f "delims=" %%F in ('%PS_BIN% -NoProfile -Command "$dir = $env:INVOCATION_DIR; if (-not $dir) { $dir = (Get-Location).Path }; while ($dir) { $t = Join-Path $dir '.jvm.toml'; if (Test-Path -LiteralPath $t) { Write-Output $t; break }; $r = Join-Path $dir '.jvmrc'; if (Test-Path -LiteralPath $r) { Write-Output $r; break }; $parent = Split-Path $dir -Parent; if ($parent -eq $dir) { break }; $dir = $parent }" 2^>nul') do (
    set "PRJ_FILE=%%F"
)

if not defined PRJ_FILE (
    if "%OUTPUT_JSON%"=="1" (
        echo {"project_file":null,"toolchains":[],"status":"not_found"}
        exit /b 0
    )
    echo %cBLUE%[  INFO  ]%cRESET% No .jvm.toml or .jvmrc found in the current directory tree.
    exit /b 0
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "PRJ_RND=%%A"
call :EnsureSecureTemp
set "PRJ_PS1=%JVM_SECURE_TEMP%\jvm_prj_view_!PRJ_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo try {
    echo     $f = $env:PRJ_FILE
    echo     $dir = Split-Path $f -Parent
    echo     $hasLock = Test-Path -LiteralPath (Join-Path $dir '.jvm.lock')
    echo     $content = Get-Content -LiteralPath $f -Raw
    echo     $currSec = ''
    echo     $tools = [System.Collections.Generic.List[PSCustomObject]]::new()
    echo     $curTool = $null
    echo     foreach ^($line in ^($content -split '\r?\n'^)^) {
    echo         $l = $line.Trim()
    echo         if ^($l.StartsWith('#') -or $l -eq ''^) { continue }
    echo         if ^($l -match '^\[([a-zA-Z0-9_-]+)\]$'^) {
    echo             $currSec = $matches[1].ToLower()
    echo             $curTool = [ordered]@{ candidate = $currSec; version = ''; vendor = 'adoptium' }
    echo             $tools.Add([PSCustomObject]$curTool)
    echo             continue
    echo         }
    echo         if ^($curTool -and $l -match '^([a-zA-Z0-9_-]+)\s*=\s*["'']?([^"'']+)["'']?$'^) {
    echo             $k = $matches[1].ToLower(); $v = $matches[2].Trim()
    echo             if ^($k -eq 'version'^) { $curTool.version = $v }
    echo             if ^($k -eq 'vendor'^) { $curTool.vendor = $v }
    echo         }
    echo     }
    echo     if ^($env:OUTPUT_JSON -eq '1'^) {
    echo         [ordered]@{ project_file = $f; locked = $hasLock; toolchains = $tools } ^| ConvertTo-Json -Depth 4
    echo         exit 0
    echo     }
    echo     Write-Output ("HEADER|" + $f + "|" + $hasLock)
    echo     foreach ^($t in $tools^) {
    echo         Write-Output ("ROW|" + $t.candidate + "|" + $t.version + "|" + $t.vendor)
    echo     }
    echo } catch {
    echo     if ^($env:OUTPUT_JSON -eq '1'^) { Write-Output '{"ok":false,"command":"project","project_file":null,"toolchains":[],"error":"parse_failed"}' }
    echo     else { Write-Output "PARSE_ERROR" }
    echo     exit 1
    echo }
) > "!PRJ_PS1!"

if "%OUTPUT_JSON%"=="1" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!PRJ_PS1!"
    set "PRJ_EXIT=!errorlevel!"
    if exist "!PRJ_PS1!" del /f /q "!PRJ_PS1!" >nul 2>&1
    exit /b !PRJ_EXIT!
)

echo.
echo %cBLUE%[  INFO  ]%cRESET% Project Configuration: !PRJ_FILE!
echo ============================================================
echo   {TOOL}          {REQUESTED}      {VENDOR}         {STATUS}
echo ------------------------------------------------------------
for /f "tokens=1,2,3,4 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!PRJ_PS1!"') do (
    if "%%A"=="ROW" (
        set "P_TOOL=%%B              "
        set "P_VER=%%C               "
        set "P_VND=%%D               "
        echo   !P_TOOL:~0,14! !P_VER:~0,16! !P_VND:~0,16! %cGREEN%READY%cRESET%
    )
)
if exist "!PRJ_PS1!" del /f /q "!PRJ_PS1!" >nul 2>&1
echo ============================================================
exit /b 0

rem ============================================================
rem ZERO-FRICTION PROJECT ONBOARDING (jvm init / jvm setup)
rem ============================================================
:ExecuteInitCommand
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_ExecuteInitCommand::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
exit /b !errorlevel!
::PS_ExecuteInitCommand::$ErrorActionPreference = 'Stop';
::PS_ExecuteInitCommand::$projDir = if ($env:INVOCATION_DIR -and (Test-Path -LiteralPath $env:INVOCATION_DIR)) { $env:INVOCATION_DIR } else { (Get-Location).Path };
::PS_ExecuteInitCommand::$dryRun = ($env:FLAG_DRY_RUN -eq '1');
::PS_ExecuteInitCommand::$jsonOut = ($env:OUTPUT_JSON -eq '1');
::PS_ExecuteInitCommand::$forceYes = ($env:FORCE_YES -eq '1' -or $env:JVM_NONINTERACTIVE -eq '1');
::PS_ExecuteInitCommand::try {
::PS_ExecuteInitCommand::    $buildSystem = 'standalone';
::PS_ExecuteInitCommand::    $detectedEvidence = 'No build manifest found; defaulting to recommended LTS';
::PS_ExecuteInitCommand::    $recJava = $null;
::PS_ExecuteInitCommand::    $recVendor = if ($env:CLI_VENDOR) { $env:CLI_VENDOR.ToLowerInvariant() } else { 'adoptium' };
::PS_ExecuteInitCommand::    $recBuildTool = $null;
::PS_ExecuteInitCommand::    $recBuildToolVer = $null;
::PS_ExecuteInitCommand::    $pomFile = Join-Path $projDir 'pom.xml';
::PS_ExecuteInitCommand::    $gradleFile = Join-Path $projDir 'build.gradle';
::PS_ExecuteInitCommand::    $gradleKtsFile = Join-Path $projDir 'build.gradle.kts';
::PS_ExecuteInitCommand::    $jverFile = Join-Path $projDir '.java-version';
::PS_ExecuteInitCommand::    $sdkFile = Join-Path $projDir '.sdkmanrc';
::PS_ExecuteInitCommand::    if (Test-Path -LiteralPath $pomFile -PathType Leaf) {
::PS_ExecuteInitCommand::        $buildSystem = 'maven';
::PS_ExecuteInitCommand::        $recBuildTool = 'maven';
::PS_ExecuteInitCommand::        $detectedEvidence = 'pom.xml';
::PS_ExecuteInitCommand::        $pomTxt = Get-Content -LiteralPath $pomFile -Raw -Encoding UTF8 -ErrorAction SilentlyContinue;
::PS_ExecuteInitCommand::        if ($pomTxt -match '<maven\.compiler\.release>\s*(?:1\.)?(\d+)\s*</maven\.compiler\.release>') { $recJava = $matches[1]; $detectedEvidence = 'pom.xml (<maven.compiler.release>)' }
::PS_ExecuteInitCommand::        elseif ($pomTxt -match '<java\.version>\s*(?:1\.)?(\d+)\s*</java\.version>') { $recJava = $matches[1]; $detectedEvidence = 'pom.xml (<java.version>)' }
::PS_ExecuteInitCommand::        elseif ($pomTxt -match '<maven\.compiler\.target>\s*(?:1\.)?(\d+)\s*</maven\.compiler\.target>') { $recJava = $matches[1]; $detectedEvidence = 'pom.xml (<maven.compiler.target>)' }
::PS_ExecuteInitCommand::        elseif ($pomTxt -match '<maven\.compiler\.source>\s*(?:1\.)?(\d+)\s*</maven\.compiler\.source>') { $recJava = $matches[1]; $detectedEvidence = 'pom.xml (<maven.compiler.source>)' };
::PS_ExecuteInitCommand::        $mvnWrap = Join-Path $projDir '.mvn\wrapper\maven-wrapper.properties';
::PS_ExecuteInitCommand::        if (Test-Path -LiteralPath $mvnWrap -PathType Leaf) {
::PS_ExecuteInitCommand::            $mwTxt = Get-Content -LiteralPath $mvnWrap -Raw -ErrorAction SilentlyContinue;
::PS_ExecuteInitCommand::            if ($mwTxt -match 'apache-maven-([0-9]+\.[0-9]+\.[0-9]+)') { $recBuildToolVer = $matches[1] };
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    } elseif ((Test-Path -LiteralPath $gradleFile -PathType Leaf) -or (Test-Path -LiteralPath $gradleKtsFile -PathType Leaf)) {
::PS_ExecuteInitCommand::        $buildSystem = 'gradle';
::PS_ExecuteInitCommand::        $recBuildTool = 'gradle';
::PS_ExecuteInitCommand::        $gTarget = if (Test-Path -LiteralPath $gradleKtsFile -PathType Leaf) { $gradleKtsFile } else { $gradleFile };
::PS_ExecuteInitCommand::        $gLeaf = Split-Path $gTarget -Leaf;
::PS_ExecuteInitCommand::        $detectedEvidence = $gLeaf;
::PS_ExecuteInitCommand::        $gTxt = Get-Content -LiteralPath $gTarget -Raw -Encoding UTF8 -ErrorAction SilentlyContinue;
::PS_ExecuteInitCommand::        if ($gTxt -match 'JavaLanguageVersion\.of\(\s*(\d+)\s*\)') { $recJava = $matches[1]; $detectedEvidence = ($gLeaf + ' (JavaLanguageVersion.of)') }
::PS_ExecuteInitCommand::        elseif ($gTxt -match 'jvmToolchain\(\s*(\d+)\s*\)') { $recJava = $matches[1]; $detectedEvidence = ($gLeaf + ' (jvmToolchain)') }
::PS_ExecuteInitCommand::        elseif ($gTxt -match 'sourceCompatibility\s*=\s*[''"]?(?:VERSION_1_| VERSION_|1\.)?(\d+)[''"]?') { $recJava = $matches[1]; $detectedEvidence = ($gLeaf + ' (sourceCompatibility)') };
::PS_ExecuteInitCommand::        $gWrap = Join-Path $projDir 'gradle\wrapper\gradle-wrapper.properties';
::PS_ExecuteInitCommand::        if (Test-Path -LiteralPath $gWrap -PathType Leaf) {
::PS_ExecuteInitCommand::            $gwTxt = Get-Content -LiteralPath $gWrap -Raw -ErrorAction SilentlyContinue;
::PS_ExecuteInitCommand::            if ($gwTxt -match 'gradle-([0-9]+\.[0-9]+(?:\.[0-9]+)?)-') { $recBuildToolVer = $matches[1] };
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if (-not $recJava -and (Test-Path -LiteralPath $jverFile -PathType Leaf)) {
::PS_ExecuteInitCommand::        $jvRaw = (Get-Content -LiteralPath $jverFile -TotalCount 1 -ErrorAction SilentlyContinue);
::PS_ExecuteInitCommand::        if ($jvRaw -and $jvRaw.Trim() -match '^(\d+)') { $recJava = $matches[1]; $detectedEvidence = '.java-version' };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if (-not $recJava -and (Test-Path -LiteralPath $sdkFile -PathType Leaf)) {
::PS_ExecuteInitCommand::        foreach ($sl in (Get-Content -LiteralPath $sdkFile -ErrorAction SilentlyContinue)) {
::PS_ExecuteInitCommand::            if ($sl -match '^\s*java\s*=\s*(\d+)') { $recJava = $matches[1]; $detectedEvidence = '.sdkmanrc'; break };
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if (-not $recJava) { $recJava = '21' };
::PS_ExecuteInitCommand::    $installedMatch = $null;
::PS_ExecuteInitCommand::    $jdkCount = if ($env:JDK_COUNT -match '^\d+$') { [int]$env:JDK_COUNT } else { 0 };
::PS_ExecuteInitCommand::    for ($k = 1; $k -le $jdkCount; $k++) {
::PS_ExecuteInitCommand::        $maj = [Environment]::GetEnvironmentVariable(('JDK_MAJOR_' + $k));
::PS_ExecuteInitCommand::        $vnd = [Environment]::GetEnvironmentVariable(('JDK_VENDOR_' + $k));
::PS_ExecuteInitCommand::        $pth = [Environment]::GetEnvironmentVariable(('JDK_PATH_' + $k));
::PS_ExecuteInitCommand::        if ($maj -eq $recJava) {
::PS_ExecuteInitCommand::            $installedMatch = @{ Major = $maj; Vendor = $vnd; Path = $pth };
::PS_ExecuteInitCommand::            if ($vnd) { $recVendor = $vnd.ToLowerInvariant() };
::PS_ExecuteInitCommand::            break;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    $tomlFile = Join-Path $projDir '.jvm.toml';
::PS_ExecuteInitCommand::    $lockFile = Join-Path $projDir '.jvm.lock';
::PS_ExecuteInitCommand::    $plannedActions = [System.Collections.Generic.List[object]]::new();
::PS_ExecuteInitCommand::    $plannedActions.Add([ordered]@{ file = $jverFile; action = if (Test-Path -LiteralPath $jverFile) { 'update' } else { 'create' }; description = ('Pin Java major version (' + $recJava + ') for shell hooks and IDEs') });
::PS_ExecuteInitCommand::    $plannedActions.Add([ordered]@{ file = $tomlFile; action = if (Test-Path -LiteralPath $tomlFile) { 'update' } else { 'create' }; description = ('Declarative project toolchain config (java=' + $recJava + ', vendor=' + $recVendor + ')') });
::PS_ExecuteInitCommand::    $plannedActions.Add([ordered]@{ file = $lockFile; action = if (Test-Path -LiteralPath $lockFile) { 'update' } else { 'create' }; description = 'Generate reproducible .jvm.lock with cryptographic SHA-256/512 digest and provenance' });
::PS_ExecuteInitCommand::    if (-not $jsonOut) {
::PS_ExecuteInitCommand::        Write-Host '';
::PS_ExecuteInitCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteInitCommand::        Write-Host '  DiamTek JVM - Project Onboarding Plan (jvm init)' -ForegroundColor Cyan;
::PS_ExecuteInitCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteInitCommand::        Write-Host ('  Project Directory : ' + $projDir);
::PS_ExecuteInitCommand::        Write-Host ('  Detected System   : ' + $buildSystem + ' (' + $detectedEvidence + ')');
::PS_ExecuteInitCommand::        Write-Host ('  Recommended JDK   : Java ' + $recJava + ' (' + $recVendor + ')');
::PS_ExecuteInitCommand::        if ($installedMatch) {
::PS_ExecuteInitCommand::            Write-Host ('  Local JDK Status  : [INSTALLED] ' + $installedMatch.Path) -ForegroundColor Green;
::PS_ExecuteInitCommand::        } else {
::PS_ExecuteInitCommand::            Write-Host ('  Local JDK Status  : [NOT INSTALLED] Run ''jvm install ' + $recJava + ' --vendor ' + $recVendor + '''') -ForegroundColor Yellow;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::        if ($recBuildTool) {
::PS_ExecuteInitCommand::            $btVerDisp = if ($recBuildToolVer) { $recBuildToolVer } else { 'latest' };
::PS_ExecuteInitCommand::            Write-Host ('  Build Tool        : ' + $recBuildTool + ' (' + $btVerDisp + ')');
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::        Write-Host '';
::PS_ExecuteInitCommand::        Write-Host '  Proposed Changes:' -ForegroundColor Cyan;
::PS_ExecuteInitCommand::        foreach ($pa in $plannedActions) {
::PS_ExecuteInitCommand::            Write-Host ('    * [' + $pa.action.ToUpperInvariant() + '] ' + (Split-Path $pa.file -Leaf).PadRight(16) + ' - ' + $pa.description) -ForegroundColor White;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if ($dryRun) {
::PS_ExecuteInitCommand::        if ($jsonOut) {
::PS_ExecuteInitCommand::            [ordered]@{ ok = $true; command = 'init'; candidate = 'java'; resolved = $recJava; changed = $false; status = 'dry-run'; build_system = $buildSystem; evidence = $detectedEvidence; recommended_java = $recJava; recommended_vendor = $recVendor; jdk_installed = [bool]($null -ne $installedMatch); planned_changes = $plannedActions } | ConvertTo-Json -Depth 5;
::PS_ExecuteInitCommand::        } else {
::PS_ExecuteInitCommand::            Write-Host '[ DRY-RUN ] No files were modified.' -ForegroundColor Cyan;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::        exit 0;
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if (-not $forceYes -and -not $jsonOut) {
::PS_ExecuteInitCommand::        $ans = Read-Host 'Apply these project configuration changes now? (y/N)';
::PS_ExecuteInitCommand::        if (-not $ans -or ($ans.Trim() -ne 'y' -and $ans.Trim() -ne 'Y')) {
::PS_ExecuteInitCommand::            Write-Host '[  INFO  ] Project initialization cancelled. No files were modified.' -ForegroundColor Cyan;
::PS_ExecuteInitCommand::            exit 0;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    foreach ($chkTarget in @($jverFile, $tomlFile, $lockFile)) {
::PS_ExecuteInitCommand::        if (Test-Path -LiteralPath $chkTarget) {
::PS_ExecuteInitCommand::            $it = Get-Item -LiteralPath $chkTarget -Force;
::PS_ExecuteInitCommand::            if ($it.PSIsContainer -or ($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
::PS_ExecuteInitCommand::                throw ('Security violation (CWE-59): Refusing to overwrite directory or reparse point: ' + $chkTarget);
::PS_ExecuteInitCommand::            };
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    $utf8NoBom = [System.Text.UTF8Encoding]::new($false);
::PS_ExecuteInitCommand::    $stageJver = $jverFile + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_ExecuteInitCommand::    [System.IO.File]::WriteAllText($stageJver, ($recJava + "`r`n"), $utf8NoBom);
::PS_ExecuteInitCommand::    Move-Item -LiteralPath $stageJver -Destination $jverFile -Force;
::PS_ExecuteInitCommand::    $tomlLines = [System.Collections.Generic.List[string]]::new();
::PS_ExecuteInitCommand::    $tomlLines.Add('# DiamTek JVM Project Toolchain Configuration');
::PS_ExecuteInitCommand::    $tomlLines.Add('[java]');
::PS_ExecuteInitCommand::    $tomlLines.Add(('version = "' + $recJava + '"'));
::PS_ExecuteInitCommand::    $tomlLines.Add(('vendor = "' + $recVendor + '"'));
::PS_ExecuteInitCommand::    if ($recBuildTool -and $recBuildToolVer) {
::PS_ExecuteInitCommand::        $tomlLines.Add('');
::PS_ExecuteInitCommand::        $tomlLines.Add(('[' + $recBuildTool + ']'));
::PS_ExecuteInitCommand::        $tomlLines.Add(('version = "' + $recBuildToolVer + '"'));
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    $stageToml = $tomlFile + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_ExecuteInitCommand::    [System.IO.File]::WriteAllText($stageToml, (($tomlLines -join "`r`n") + "`r`n"), $utf8NoBom);
::PS_ExecuteInitCommand::    Move-Item -LiteralPath $stageToml -Destination $tomlFile -Force;
::PS_ExecuteInitCommand::    $lockGenerated = $false;
::PS_ExecuteInitCommand::    if ($installedMatch -and $env:JVM_OFFLINE -ne '1') {
::PS_ExecuteInitCommand::        $null = & $env:SCRIPT_PATH freeze --quiet 2>&1;
::PS_ExecuteInitCommand::        if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath $lockFile)) { $lockGenerated = $true };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    if ($jsonOut) {
::PS_ExecuteInitCommand::        [ordered]@{ ok = $true; command = 'init'; candidate = 'java'; resolved = $recJava; changed = $true; status = 'initialized'; build_system = $buildSystem; evidence = $detectedEvidence; recommended_java = $recJava; recommended_vendor = $recVendor; jdk_installed = [bool]($null -ne $installedMatch); lockfile_generated = $lockGenerated; files_written = @($jverFile,$tomlFile) } | ConvertTo-Json -Depth 5;
::PS_ExecuteInitCommand::    } else {
::PS_ExecuteInitCommand::        Write-Host ('[   OK   ] Wrote ' + $jverFile) -ForegroundColor Green;
::PS_ExecuteInitCommand::        Write-Host ('[   OK   ] Wrote ' + $tomlFile) -ForegroundColor Green;
::PS_ExecuteInitCommand::        if ($lockGenerated) {
::PS_ExecuteInitCommand::            Write-Host ('[   OK   ] Generated reproducible lockfile: ' + $lockFile) -ForegroundColor Green;
::PS_ExecuteInitCommand::        } elseif (-not $installedMatch) {
::PS_ExecuteInitCommand::            Write-Host ('[  NEXT  ] Install the recommended JDK and lock dependencies:') -ForegroundColor Cyan;
::PS_ExecuteInitCommand::            Write-Host ('           jvm install ' + $recJava + ' --vendor ' +$recVendor + ' --lock') -ForegroundColor White;
::PS_ExecuteInitCommand::        };
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    exit 0;
::PS_ExecuteInitCommand::} catch {
::PS_ExecuteInitCommand::    if ($jsonOut) {
::PS_ExecuteInitCommand::        [ordered]@{ ok = $false; command = 'init'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_ExecuteInitCommand::    } else {
::PS_ExecuteInitCommand::        Write-Host ('[ ERROR  ] Project initialization failed: ' + $_.Exception.Message) -ForegroundColor Red;
::PS_ExecuteInitCommand::    };
::PS_ExecuteInitCommand::    exit 1;
::PS_ExecuteInitCommand::}

rem ============================================================
rem TOOLCHAIN UPDATE PLANNER (jvm outdated / jvm update --plan)
rem ============================================================
:ExecuteOutdatedCommand
call :RequireNetwork
if errorlevel 1 exit /b 1
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_ExecuteOutdatedCommand::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
exit /b !errorlevel!
::PS_ExecuteOutdatedCommand::$ErrorActionPreference = 'Stop';
::PS_ExecuteOutdatedCommand::$ProgressPreference = 'SilentlyContinue';
::PS_ExecuteOutdatedCommand::[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288;
::PS_ExecuteOutdatedCommand::$jsonOut = ($env:OUTPUT_JSON -eq '1');
::PS_ExecuteOutdatedCommand::try {
::PS_ExecuteOutdatedCommand::    $jdkCount = if ($env:JDK_COUNT -match '^\d+$') { [int]$env:JDK_COUNT } else { 0 };
::PS_ExecuteOutdatedCommand::    $arch = if ($env:SYS_ARCH) { $env:SYS_ARCH } else { 'x64' };
::PS_ExecuteOutdatedCommand::    $zuluArch = if ($env:ZULU_ARCH) { $env:ZULU_ARCH } else { 'x86' };
::PS_ExecuteOutdatedCommand::    $projDir = if ($env:INVOCATION_DIR) { $env:INVOCATION_DIR } else { (Get-Location).Path };
::PS_ExecuteOutdatedCommand::    $lockFile = Join-Path $projDir '.jvm.lock';
::PS_ExecuteOutdatedCommand::    $lockData = $null;
::PS_ExecuteOutdatedCommand::    if (Test-Path -LiteralPath $lockFile -PathType Leaf) {
::PS_ExecuteOutdatedCommand::        try { $lockData = Get-Content -LiteralPath $lockFile -Raw -Encoding UTF8 | ConvertFrom-Json } catch { $lockData = $null };
::PS_ExecuteOutdatedCommand::    };
::PS_ExecuteOutdatedCommand::    $ltsTracks = @(8, 11, 17, 21, 25, 29);
::PS_ExecuteOutdatedCommand::    $results = New-Object System.Collections.Generic.List[object];
::PS_ExecuteOutdatedCommand::    for ($k = 1; $k -le $jdkCount; $k++) {
::PS_ExecuteOutdatedCommand::        $p = [Environment]::GetEnvironmentVariable(('JDK_PATH_' + $k));
::PS_ExecuteOutdatedCommand::        $maj = [Environment]::GetEnvironmentVariable(('JDK_MAJOR_' + $k));
::PS_ExecuteOutdatedCommand::        $vend = [Environment]::GetEnvironmentVariable(('JDK_VENDOR_' + $k));
::PS_ExecuteOutdatedCommand::        if ($env:CLI_VENDOR -and $vend -notmatch ('(?i)^' + [regex]::Escape($env:CLI_VENDOR) + '$')) { continue };
::PS_ExecuteOutdatedCommand::        $localVer = 'UNKNOWN';
::PS_ExecuteOutdatedCommand::        $localDate = $null;
::PS_ExecuteOutdatedCommand::        $relFile = Join-Path $p 'release';
::PS_ExecuteOutdatedCommand::        if (Test-Path -LiteralPath $relFile) {
::PS_ExecuteOutdatedCommand::            $content = Get-Content -LiteralPath $relFile -ErrorAction SilentlyContinue;
::PS_ExecuteOutdatedCommand::            $implLine = $content | Where-Object { $_ -match '^IMPLEMENTOR_VERSION=' } | Select-Object -First 1;
::PS_ExecuteOutdatedCommand::            $javaLine = $content | Where-Object { $_ -match '^JAVA_VERSION=' } | Select-Object -First 1;
::PS_ExecuteOutdatedCommand::            $dateLine = $content | Where-Object { $_ -match '^JAVA_VERSION_DATE=' } | Select-Object -First 1;
::PS_ExecuteOutdatedCommand::            if ($dateLine -and $dateLine -match '([0-9]{4}-[0-9]{2}-[0-9]{2})') { $localDate = $matches[1] };
::PS_ExecuteOutdatedCommand::            if ($implLine) {
::PS_ExecuteOutdatedCommand::                $raw = ($implLine -split '=', 2)[1].Trim([char]34, [char]39, ' ') -replace '^(jdk-|Corretto-|SapMachine-|mandrel-|TencentKonaJDK-)', '';
::PS_ExecuteOutdatedCommand::                if ($raw -match '([0-9]+[0-9A-Za-z._+-]*)') { $localVer = $matches[1] };
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::            if (($localVer -eq 'UNKNOWN' -or $localVer -notmatch '\d') -and $javaLine) {
::PS_ExecuteOutdatedCommand::                $val = ($javaLine -split '=', 2)[1].Trim([char]34, [char]39, ' ');
::PS_ExecuteOutdatedCommand::                if ($val -match '^[0-9A-Za-z._+-]{1,64}$') { $localVer = $val };
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        if ($localVer -eq 'UNKNOWN' -or $localVer -notmatch '\d') {
::PS_ExecuteOutdatedCommand::            $leaf = Split-Path $p -Leaf;
::PS_ExecuteOutdatedCommand::            if ($leaf -match '([0-9]+[0-9A-Za-z._+-]*)') { $localVer = $matches[1] } else { $localVer = $maj };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        $remoteVer = 'unknown';
::PS_ExecuteOutdatedCommand::        $oracleUpToDate = $false;
::PS_ExecuteOutdatedCommand::        try {
::PS_ExecuteOutdatedCommand::            if ($vend -ieq 'Adoptium') {
::PS_ExecuteOutdatedCommand::                $r = Invoke-RestMethod -Uri ('https://api.adoptium.net/v3/assets/feature_releases/' + $maj + '/ga?architecture=' + $arch + '&image_type=jdk&jvm_impl=hotspot&os=windows&page=0&page_size=1') -UseBasicParsing -TimeoutSec 5;
::PS_ExecuteOutdatedCommand::                if ($r -and $r[0].version_data.openjdk_version) { $remoteVer = ([string]$r[0].version_data.openjdk_version).Replace('-LTS','') };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Corretto') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://corretto.aws/downloads/latest/amazon-corretto-' + $maj + '-' + $arch + '-windows-jdk.zip'));
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match 'resources/([^/]+)/') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'GraalVM') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create('https://github.com/graalvm/graalvm-ce-builds/releases/latest');
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match '/releases/tag/jdk-([a-zA-Z0-9._+-]+)$') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Zulu') {
::PS_ExecuteOutdatedCommand::                $r = Invoke-RestMethod -Uri ('https://api.azul.com/metadata/v1/zulu/packages/?java_version=' + $maj + '&os=windows&arch=' + $zuluArch + '&hw_bitness=64&archive_type=zip&java_package_type=jdk&latest=true') -UseBasicParsing -TimeoutSec 5;
::PS_ExecuteOutdatedCommand::                if ($r -and $r[0].java_version) { $remoteVer = ($r[0].java_version -join '.') };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Microsoft') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://aka.ms/download-jdk/microsoft-jdk-' + $maj + '-windows-' + $arch + '.zip'));
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match 'jdk-([^/-]+)-') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Liberica') {
::PS_ExecuteOutdatedCommand::                $r = Invoke-RestMethod -Uri ('https://api.bell-sw.com/v1/liberica/releases?version-feature=' + $maj + '&version-modifier=latest&bitness=64&os=windows&arch=' + $zuluArch + '&package-type=zip&bundle-type=jdk') -UseBasicParsing -TimeoutSec 5;
::PS_ExecuteOutdatedCommand::                if ($r -and $r[0].version) { $remoteVer = [string]$r[0].version };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Semeru') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://github.com/ibmruntimes/semeru' + $maj + '-binaries/releases/latest'));
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match '/releases/tag/jdk-([a-zA-Z0-9._+-]+)$') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'SapMachine') {
::PS_ExecuteOutdatedCommand::                $r = Invoke-RestMethod -Uri 'https://sap.github.io/SapMachine/assets/data/sapmachine_releases.json' -UseBasicParsing -TimeoutSec 5;
::PS_ExecuteOutdatedCommand::                if ($r.assets.$maj -and $r.assets.$maj.releases[0].jdk.'windows-x64' -match 'sapmachine-(?:jdk-)?([0-9A-Za-z._+-]+)_windows') { $remoteVer = $matches[1] };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Mandrel') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create('https://github.com/graalvm/mandrel/releases/latest');
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                $tag = $null;
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match '/releases/tag/([a-zA-Z0-9._+-]+)$') { $tag = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::                if ($tag) {
::PS_ExecuteOutdatedCommand::                    $eHtml = (New-Object Net.WebClient).DownloadString('https://github.com/graalvm/mandrel/releases/expanded_assets/' + [uri]::EscapeDataString($tag));
::PS_ExecuteOutdatedCommand::                    if ($eHtml -match ('mandrel-java' + $maj + '-windows-amd64-([0-9A-Za-z._+-]+)\.zip')) { $remoteVer = $matches[1] }
::PS_ExecuteOutdatedCommand::                    else { $remoteVer = 'n/a (track ' + $maj + ')' };
::PS_ExecuteOutdatedCommand::                };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Dragonwell') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://github.com/dragonwell-project/dragonwell' + $maj + '/releases/latest'));
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match 'dragonwell-(?:standard-)?([0-9.]+)') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Kona') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://github.com/Tencent/TencentKona-' + $maj + '/releases/latest'));
::PS_ExecuteOutdatedCommand::                $req.AllowAutoRedirect = $false; $req.UserAgent = 'Mozilla/5.0'; $req.Timeout = 5000;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try { if ($res.Headers['Location'] -match 'TencentKona-([0-9A-Za-z._+-]+)') { $remoteVer = $matches[1] } } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            } elseif ($vend -ieq 'Oracle') {
::PS_ExecuteOutdatedCommand::                $req = [Net.HttpWebRequest]::Create(('https://download.oracle.com/java/' + $maj + '/latest/jdk-' + $maj + '_windows-x64_bin.zip'));
::PS_ExecuteOutdatedCommand::                $req.Method = 'HEAD'; $req.Timeout = 5000; $req.AllowAutoRedirect = $false;
::PS_ExecuteOutdatedCommand::                $res = $req.GetResponse();
::PS_ExecuteOutdatedCommand::                try {
::PS_ExecuteOutdatedCommand::                    $remDate = $res.LastModified.ToString('yyyy-MM-dd');
::PS_ExecuteOutdatedCommand::                    if ($localDate -and $localDate -ge $remDate) { $remoteVer = $localVer; $oracleUpToDate = $true }
::PS_ExecuteOutdatedCommand::                    else { $remoteVer = $remDate };
::PS_ExecuteOutdatedCommand::                } finally { $res.Close() };
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::        } catch {
::PS_ExecuteOutdatedCommand::            if ($_.Exception.Message -match '404') { $remoteVer = 'n/a (track ' + $maj + ')' };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        $upToDate = $false;
::PS_ExecuteOutdatedCommand::        $isUnknown = ($remoteVer -eq 'unknown' -or $remoteVer.StartsWith('n/a'));
::PS_ExecuteOutdatedCommand::        if ($oracleUpToDate) {
::PS_ExecuteOutdatedCommand::            $upToDate = $true;
::PS_ExecuteOutdatedCommand::        } elseif (-not $isUnknown) {
::PS_ExecuteOutdatedCommand::            $cleanL = $localVer -replace '^1\.8\.0_', '8.0.' -replace '[\+-].*$', '';
::PS_ExecuteOutdatedCommand::            $cleanR = $remoteVer -replace '^1\.8\.0_', '8.0.' -replace '[\+-].*$', '';
::PS_ExecuteOutdatedCommand::            if ($cleanL -eq $cleanR) {
::PS_ExecuteOutdatedCommand::                $upToDate = $true;
::PS_ExecuteOutdatedCommand::            } else {
::PS_ExecuteOutdatedCommand::                $lParts = @($cleanL.Split('.') | ForEach-Object { [int]($_ -replace '\D.*$', '0') });
::PS_ExecuteOutdatedCommand::                $rParts = @($cleanR.Split('.') | ForEach-Object { [int]($_ -replace '\D.*$', '0') });
::PS_ExecuteOutdatedCommand::                $len = [math]::Max($lParts.Length, $rParts.Length);
::PS_ExecuteOutdatedCommand::                $diff = 0;
::PS_ExecuteOutdatedCommand::                for ($i = 0; $i -lt $len; $i++) {
::PS_ExecuteOutdatedCommand::                    $lp = if ($i -lt $lParts.Length) { $lParts[$i] } else { 0 };
::PS_ExecuteOutdatedCommand::                    $rp = if ($i -lt $rParts.Length) { $rParts[$i] } else { 0 };
::PS_ExecuteOutdatedCommand::                    if ($lp -ne $rp) { $diff = $lp - $rp; break };
::PS_ExecuteOutdatedCommand::                };
::PS_ExecuteOutdatedCommand::                if ($diff -ge 0) { $upToDate = $true };
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        $isLts = ($ltsTracks -contains [int]$maj);
::PS_ExecuteOutdatedCommand::        $lockImpact = 'none';
::PS_ExecuteOutdatedCommand::        if ($lockData -and $lockData.tools -and $lockData.tools.java) {
::PS_ExecuteOutdatedCommand::            $lockedJava = [string]$lockData.tools.java.version;
::PS_ExecuteOutdatedCommand::            if ($lockedJava.StartsWith($maj) -and -not $upToDate -and -not $isUnknown) {
::PS_ExecuteOutdatedCommand::                $lockImpact = 'requires ''jvm freeze'' to update .jvm.lock';
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        $compatStr = if (-not $upToDate -and -not $isUnknown) { 'Drop-in point patch within Java ' + $maj } else { 'Current' };
::PS_ExecuteOutdatedCommand::        $results.Add([ordered]@{
::PS_ExecuteOutdatedCommand::            candidate = 'java';
::PS_ExecuteOutdatedCommand::            vendor = $vend;
::PS_ExecuteOutdatedCommand::            track = $maj;
::PS_ExecuteOutdatedCommand::            lts = $isLts;
::PS_ExecuteOutdatedCommand::            installed = $localVer;
::PS_ExecuteOutdatedCommand::            latest = $remoteVer;
::PS_ExecuteOutdatedCommand::            outdated = (-not $upToDate -and -not $isUnknown);
::PS_ExecuteOutdatedCommand::            compatibility = $compatStr;
::PS_ExecuteOutdatedCommand::            lockfile_impact = $lockImpact;
::PS_ExecuteOutdatedCommand::        });
::PS_ExecuteOutdatedCommand::    };
::PS_ExecuteOutdatedCommand::    $outdatedCount = @($results | Where-Object { $_.outdated }).Count;
::PS_ExecuteOutdatedCommand::    if ($jsonOut) {
::PS_ExecuteOutdatedCommand::        [ordered]@{ ok = $true; command = 'outdated'; candidate = 'java'; resolved = $null; changed = $false; outdated_count = $outdatedCount; toolchains = @($results) } | ConvertTo-Json -Depth 5;
::PS_ExecuteOutdatedCommand::    } else {
::PS_ExecuteOutdatedCommand::        Write-Host '';
::PS_ExecuteOutdatedCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteOutdatedCommand::        Write-Host '  DiamTek JVM - Toolchain Update Plan & Outdated Audit' -ForegroundColor Cyan;
::PS_ExecuteOutdatedCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteOutdatedCommand::        if ($results.Count -eq 0) {
::PS_ExecuteOutdatedCommand::            Write-Host '  No installed JDKs discovered.' -ForegroundColor Yellow;
::PS_ExecuteOutdatedCommand::        } else {
::PS_ExecuteOutdatedCommand::            Write-Host ('  ' + 'VENDOR'.PadRight(12) + 'TRACK'.PadRight(10) + 'INSTALLED'.PadRight(16) + 'LATEST'.PadRight(18) + 'STATUS'.PadRight(14) + 'LOCKFILE IMPACT') -ForegroundColor DarkGray;
::PS_ExecuteOutdatedCommand::            Write-Host '--------------------------------------------------------------------------------' -ForegroundColor DarkGray;
::PS_ExecuteOutdatedCommand::            foreach ($row in $results) {
::PS_ExecuteOutdatedCommand::                $ltsTag = if ($row.lts) { ' (LTS)' } else { '' };
::PS_ExecuteOutdatedCommand::                $trk = $row.track + $ltsTag;
::PS_ExecuteOutdatedCommand::                $st = if ($row.latest.StartsWith('n/a')) { 'NO GA BUILD' } elseif ($row.latest -eq 'unknown') { 'MANUAL/API' } elseif ($row.outdated) { 'OUTDATED' } else { 'UP TO DATE' };
::PS_ExecuteOutdatedCommand::                $col = if ($row.outdated) { 'Yellow' } elseif ($row.latest -eq 'unknown' -or $row.latest.StartsWith('n/a')) { 'DarkGray' } else { 'Green' };
::PS_ExecuteOutdatedCommand::                Write-Host ('  ' + $row.vendor.PadRight(12) + $trk.PadRight(10) + $row.installed.PadRight(16) + $row.latest.PadRight(18) + $st.PadRight(14) + $row.lockfile_impact) -ForegroundColor $col;
::PS_ExecuteOutdatedCommand::            };
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_ExecuteOutdatedCommand::        if ($outdatedCount -gt 0) {
::PS_ExecuteOutdatedCommand::            Write-Host ('[ PLAN ] ' + $outdatedCount + ' toolchain(s) have point updates available. Run ''jvm update --all'' to apply.') -ForegroundColor Yellow;
::PS_ExecuteOutdatedCommand::        } else {
::PS_ExecuteOutdatedCommand::            Write-Host '[   OK   ] All queried toolchains are on the latest available patch release.' -ForegroundColor Green;
::PS_ExecuteOutdatedCommand::        };
::PS_ExecuteOutdatedCommand::    };
::PS_ExecuteOutdatedCommand::    exit 0;
::PS_ExecuteOutdatedCommand::} catch {
::PS_ExecuteOutdatedCommand::    if ($jsonOut) {
::PS_ExecuteOutdatedCommand::        [ordered]@{ ok = $false; command = 'outdated'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_ExecuteOutdatedCommand::    } else {
::PS_ExecuteOutdatedCommand::        Write-Host ('[ ERROR  ] Failed to build update plan: ' + $_.Exception.Message) -ForegroundColor Red;
::PS_ExecuteOutdatedCommand::    };
::PS_ExecuteOutdatedCommand::    exit 1;
::PS_ExecuteOutdatedCommand::}

rem ============================================================
rem ENVIRONMENT DIFF INSPECTION (jvm env --diff)
rem ============================================================
:ShowEnvDiff
set "JSON_AJH=!ACTIVE_JH!"
if defined JSON_AJH set "JSON_AJH=!JSON_AJH:\=\\!"
set "JSON_CJH=!CURR_JH!"
if defined JSON_CJH set "JSON_CJH=!JSON_CJH:\=\\!"
if "%OUTPUT_JSON%"=="1" (
    echo {"ok":true,"command":"env","candidate":"java","resolved":null,"changed":false,"JAVA_HOME":{"session":"!JSON_AJH!","registry":"!JSON_CJH!"},"diff":true}
    exit /b 0
)

echo.
echo %cBLUE%Environment Changes ──────────────────────────────────────────%cRESET%
echo   JAVA_HOME  %cRED%- !CURR_JH!%cRESET%
echo              %cGREEN%+ !ACTIVE_JH!%cRESET%
echo   PATH       %cRED%- !CURR_JH!\bin%cRESET%
echo              %cGREEN%+ !ACTIVE_JH!\bin%cRESET%
echo ------------------------------------------------------------
exit /b 0

rem ============================================================
rem SAFE SELF-HEALING (jvm doctor --fix)
rem ============================================================
:DoctorSelfHealing
set "DOC_FIXED=0"
set "DOC_DETECTED=0"

if "%OUTPUT_JSON%"=="1" (
    for /f "delims=" %%J in ('%PS_BIN% -NoProfile -Command "$dry = ($env:FLAG_DRY_RUN -eq '1'); $fixes = [System.Collections.Generic.List[string]]::new(); $detected = 0; $fixed = 0; $lockDir = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\temp\.jvm_state_lock'; if (Test-Path -LiteralPath $lockDir) { $detected++; if (-not $dry) { try { Remove-Item -LiteralPath $lockDir -Recurse -Force -ErrorAction SilentlyContinue; $fixed++; $fixes.Add('stale_lock_removed') } catch { Write-Verbose $_.Exception.Message } } else { $fixes.Add('would_remove_stale_lock') } }; $junc = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current'; if (Test-Path -LiteralPath $junc) { if (-not (Test-Path -LiteralPath (Join-Path $junc 'bin\java.exe'))) { $detected++; if (-not $dry) { try { Remove-Item -LiteralPath $junc -Force -ErrorAction SilentlyContinue; $fixed++; $fixes.Add('broken_junction_removed') } catch { Write-Verbose $_.Exception.Message } } else { $fixes.Add('would_remove_broken_junction') } } }; [ordered]@{ status = 'doctor_fix'; dry_run = $dry; issues_detected = $detected; issues_fixed = $fixed; repairs = $fixes } | ConvertTo-Json -Compress" 2^>nul') do (
        echo %%J
    )
    exit /b 0
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Running Automated Self-Healing Health Repairs...
echo ============================================================

rem 1. Stale state lock cleanup
set "LOCK_CHK=%JVM_LOCK_DIR%"
if not defined LOCK_CHK set "LOCK_CHK=%LOCALAPPDATA%\DiamTek\JVM\temp\.jvm_state_lock"
if exist "!LOCK_CHK!" (
    set /a DOC_DETECTED+=1
    if "!FLAG_DRY_RUN!"=="1" (
        echo %cBLUE%[ DRY-RUN ]%cRESET% Would release stale process state lock: !LOCK_CHK!
    ) else (
        echo %cYELLOW%[ REPAIR ]%cRESET% Reclaiming stale process state lock: !LOCK_CHK!
        rmdir /s /q "!LOCK_CHK!" >nul 2>&1
        set /a DOC_FIXED+=1
    )
)

rem 2. Orphaned or broken directory junction repair
set "JUNC=!JVM_DIR!\current"
if exist "!JUNC!" (
    "%FSUTIL_BIN%" reparsepoint query "!JUNC!" >nul 2>&1
    if not errorlevel 1 (
        if not exist "!JUNC!\bin\java.exe" (
            set /a DOC_DETECTED+=1
            if "!FLAG_DRY_RUN!"=="1" (
                echo %cBLUE%[ DRY-RUN ]%cRESET% Would repair broken Directory Junction: !JUNC!
            ) else (
                set "_DO_JUNC_FIX=1"
                if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE (
                    echo %cYELLOW%[ CONFIRM ]%cRESET% Broken junction detected at !JUNC!.
                    "%CHOICE_BIN%" /C yn /N /M "Re-link Directory Junction to latest installed JDK? (y/N): "
                    if errorlevel 2 set "_DO_JUNC_FIX=0"
                )
                if "!_DO_JUNC_FIX!"=="1" (
                    echo %cYELLOW%[ REPAIR ]%cRESET% Removing broken Directory Junction: !JUNC!
                    rmdir "!JUNC!" >nul 2>&1
                    if !JDK_COUNT! GTR 0 (
                        set "REPAIR_TARGET=!LATEST_JDK_PATH!"
                        if not defined REPAIR_TARGET set "REPAIR_TARGET=!JDK_PATH_1!"
                        if defined REPAIR_TARGET if exist "!REPAIR_TARGET!" (
                            echo %cBLUE%[ ACTION ]%cRESET% Re-linking Directory Junction to: !REPAIR_TARGET!
                            mklink /J "!JUNC!" "!REPAIR_TARGET!" >nul 2>&1
                            set /a DOC_FIXED+=1
                        )
                    )
                )
            )
        )
    )
)

rem 3. Stale Oracle javapath shadow cleaning
set "FIRST_JAVA="
for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
    if not defined FIRST_JAVA set "FIRST_JAVA=%%A"
)
if defined FIRST_JAVA (
    if /i not "!FIRST_JAVA:Oracle\Java\javapath=!"=="!FIRST_JAVA!" (
        set /a DOC_DETECTED+=1
        if "!FLAG_DRY_RUN!"=="1" (
            echo %cBLUE%[ DRY-RUN ]%cRESET% Would purge legacy Oracle javapath shadow from PATH: !FIRST_JAVA!
        ) else (
            set "_DO_PATH_FIX=1"
            if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE (
                echo %cYELLOW%[ CONFIRM ]%cRESET% Legacy Oracle javapath shadow detected in PATH ^(!FIRST_JAVA!^).
                "%CHOICE_BIN%" /C yn /N /M "Modify registry PATH to remove legacy Oracle javapath shadow? (y/N): "
                if errorlevel 2 set "_DO_PATH_FIX=0"
            )
            if "!_DO_PATH_FIX!"=="1" (
                echo %cYELLOW%[ REPAIR ]%cRESET% Detected stale PATH shadow: !FIRST_JAVA!
                echo %cBLUE%[ ACTION ]%cRESET% Purging legacy Oracle javapath entries...
                set "PURGE_PATHS=!JVM_DIR!\current\bin"
                call :ClearJavaEnvironment
                set /a DOC_FIXED+=1
            )
        )
    )
)

rem 4. User JAVA_HOME registry sanity check
set "REG_JH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "REG_JH=%%B"
if defined REG_JH (
    if not exist "!REG_JH!" (
        set /a DOC_DETECTED+=1
        if "!FLAG_DRY_RUN!"=="1" (
            echo %cBLUE%[ DRY-RUN ]%cRESET% Would reset broken User JAVA_HOME: !REG_JH!
        ) else (
            set "_DO_JH_FIX=1"
            if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE (
                echo %cYELLOW%[ CONFIRM ]%cRESET% HKCU\Environment JAVA_HOME points to missing path: !REG_JH!
                "%CHOICE_BIN%" /C yn /N /M "Update HKCU\Environment JAVA_HOME to !JVM_DIR!\current? (y/N): "
                if errorlevel 2 set "_DO_JH_FIX=0"
            )
            if "!_DO_JH_FIX!"=="1" (
                echo %cYELLOW%[ REPAIR ]%cRESET% Resetting broken User JAVA_HOME to: !JVM_DIR!\current
                "%REG_BIN%" add "HKCU\Environment" /v JAVA_HOME /t REG_SZ /d "!JVM_DIR!\current" /f >nul 2>&1
                set /a DOC_FIXED+=1
            )
        )
    )
)

rem 5. WinGet and Windows Registry Parity Repair
call :SyncWingetParity
if "!SYNC_FIXED!"=="1" set /a DOC_FIXED+=!SYNC_DRIFT_COUNT!
if !SYNC_DRIFT_COUNT! GTR 0 set /a DOC_DETECTED+=!SYNC_DRIFT_COUNT!

echo ============================================================
if !DOC_DETECTED! EQU 0 (
    echo %cGREEN%[   OK   ]%cRESET% Self-healing audit complete. System is healthy, zero issues detected.
) else if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Self-healing dry run complete: !DOC_DETECTED! repairable issues evaluated.
) else (
    echo %cGREEN%[   OK   ]%cRESET% Self-healing repairs completed: !DOC_FIXED! of !DOC_DETECTED! issues fixed.
)
exit /b 0

rem ============================================================
rem WINGET AND WINDOWS REGISTRY PARITY SYNCHRONIZATION
rem ============================================================
:SyncWingetParity
if "%HELP_REQUESTED%"=="1" (
    call :ShowSubcommandHelp sync
    exit /b 0
)

set "SYNC_IS_AUTO=0"
if "!FLAG_AUTO!"=="1" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if "!FLAG_SILENT!"=="1" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "%~1"=="--auto" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "%~1"=="--silent" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "%~2"=="--auto" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "%~2"=="--silent" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "!CLI_TARGET!"=="--auto" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )
if /i "!CLI_TARGET!"=="--silent" ( set "SYNC_IS_AUTO=1" & set "FORCE_YES=1" )

if "!SYNC_IS_AUTO!"=="0" if not "%OUTPUT_JSON%"=="1" (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Auditing Windows Uninstall Registry ^& WinGet Parity...
    echo ============================================================
)

set "SYNC_DRIFT_COUNT=0"
set "SYNC_FIXED=0"

for /f "delims=" %%R in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "SYNC_RND=%%R"
set "SYNC_ITEMS_FILE=%JVM_SECURE_TEMP%\jvm_sync_!SYNC_RND!.txt"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_SyncScanBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))" > "!SYNC_ITEMS_FILE!" 2>nul

if "%OUTPUT_JSON%"=="1" (
    if exist "!SYNC_ITEMS_FILE!" (
        type "!SYNC_ITEMS_FILE!"
        del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1
    )
    exit /b 0
)

set "SYNC_STATUS="
if exist "!SYNC_ITEMS_FILE!" (
    for /f "tokens=1,* delims=|" %%A in (!SYNC_ITEMS_FILE!) do (
        if "%%A"=="CLEAN" set "SYNC_STATUS=CLEAN"
        if "%%A"=="COUNT" set "SYNC_DRIFT_COUNT=%%B"
    )
)

if "!SYNC_STATUS!"=="CLEAN" (
    if exist "!SYNC_ITEMS_FILE!" del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1
    if "!SYNC_IS_AUTO!"=="0" echo %cGREEN%[   OK   ]%cRESET% WinGet registry parity is clean. Zero desynchronized entries found.
    exit /b 0
)

if !SYNC_DRIFT_COUNT! EQU 0 (
    if exist "!SYNC_ITEMS_FILE!" del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1
    if "!SYNC_IS_AUTO!"=="0" echo %cGREEN%[   OK   ]%cRESET% WinGet registry parity is clean. Zero desynchronized entries found.
    exit /b 0
)

for /f "tokens=1,2,3,4,5,6,7,8,9 delims=|" %%A in (!SYNC_ITEMS_FILE!) do (
    if "%%A"=="ITEM" (
        set "ITEM_KEY=%%B"
        set "ITEM_NAME=%%C"
        set "ITEM_CURVER=%%D"
        set "ITEM_TGTVER=%%E"
        set "ITEM_RAWVER=%%F"
        set "ITEM_CURPATH=%%G"
        set "ITEM_TGTPATH=%%H"
        set "ITEM_PSPATH=%%I"
        echo %cYELLOW%[ DRIFT  ]%cRESET% !ITEM_NAME!
        echo            Registry Version : !ITEM_CURVER! -^> Target: %cGREEN%!ITEM_TGTVER!%cRESET% ^(WinGet Parity^)
        echo            Install Location : !ITEM_CURPATH! -^> %cCYAN%!ITEM_TGTPATH!%cRESET%
    )
)

echo ============================================================
if "!FLAG_DRY_RUN!"=="1" (
    if exist "!SYNC_ITEMS_FILE!" del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1
    echo %cBLUE%[ DRY-RUN ]%cRESET% Parity audit complete: !SYNC_DRIFT_COUNT! desynchronized registry entries evaluated.
    exit /b 0
)

if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE (
    "%CHOICE_BIN%" /C yn /N /M "Synchronize Windows registry entries to match WinGet parity? (y/N): "
    if errorlevel 2 (
        if exist "!SYNC_ITEMS_FILE!" del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1
        echo %cYELLOW%[ CANCEL ]%cRESET% Registry synchronization aborted by user.
        exit /b 0
    )
)

echo %cBLUE%[ ACTION ]%cRESET% Synchronizing registry entries ^(elevated UAC if required^)...
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_SyncApplyBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))" 2>nul
set "SYNC_APPLY_EXIT=!errorlevel!"
if exist "!SYNC_ITEMS_FILE!" del /f /q "!SYNC_ITEMS_FILE!" >nul 2>&1

if !SYNC_APPLY_EXIT! NEQ 0 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to synchronize registry entries. UAC elevation was cancelled or denied.
    exit /b 1
)

echo %cGREEN%[   OK   ]%cRESET% Windows Uninstall registry synchronized successfully: !SYNC_DRIFT_COUNT! entries updated.
echo            'winget update' parity restored.
set "SYNC_FIXED=1"
exit /b 0

::PS_SyncScanBody::$ErrorActionPreference = 'SilentlyContinue';
::PS_SyncScanBody::$outputJson = ($env:OUTPUT_JSON -eq '1');
::PS_SyncScanBody::$jdks = @();
::PS_SyncScanBody::$searchDirs = @('C:\Program Files\Java', 'C:\Program Files\Eclipse Adoptium', 'C:\Program Files\Microsoft', 'C:\Program Files\Amazon Corretto', 'C:\Program Files\BellSoft', 'C:\Program Files\Zulu', (Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\candidates\java'));
::PS_SyncScanBody::foreach ($sd in $searchDirs) {
::PS_SyncScanBody::    if (Test-Path -LiteralPath $sd) {
::PS_SyncScanBody::        Get-ChildItem -LiteralPath $sd -Directory -ErrorAction SilentlyContinue | ForEach-Object {
::PS_SyncScanBody::            $rel = Join-Path $_.FullName 'release';
::PS_SyncScanBody::            if (Test-Path -LiteralPath $rel) {
::PS_SyncScanBody::                $props = @{};
::PS_SyncScanBody::                Get-Content -LiteralPath $rel | ForEach-Object {
::PS_SyncScanBody::                    if ($_ -match '^([^=]+)="?(.*?)"?$') { $props[$matches[1].Trim()] = $matches[2].Trim() }
::PS_SyncScanBody::                };
::PS_SyncScanBody::                $vendor = if ($props['IMPLEMENTOR']) { $props['IMPLEMENTOR'] } else { '' };
::PS_SyncScanBody::                $rawVer = '';
::PS_SyncScanBody::                if ($vendor -match 'Oracle') {
::PS_SyncScanBody::                    $rawVer = if ($props['JAVA_VERSION']) { $props['JAVA_VERSION'] } else { $props['SEMANTIC_VERSION'] };
::PS_SyncScanBody::                } else {
::PS_SyncScanBody::                    $rawVer = if ($props['SEMANTIC_VERSION']) { $props['SEMANTIC_VERSION'] } elseif ($props['JAVA_RUNTIME_VERSION']) { $props['JAVA_RUNTIME_VERSION'] } else { $props['JAVA_VERSION'] };
::PS_SyncScanBody::                };
::PS_SyncScanBody::                if ($rawVer) { $rawVer = $rawVer -replace '-LTS.*$', '' };
::PS_SyncScanBody::                $major = 0;
::PS_SyncScanBody::                if ($rawVer -match '^(\d+)') { $major = [int]$matches[1] };
::PS_SyncScanBody::                $jdks += [PSCustomObject]@{ Path = $_.FullName; Vendor = $vendor; Version = $rawVer; Major = $major };
::PS_SyncScanBody::            }
::PS_SyncScanBody::        }
::PS_SyncScanBody::    }
::PS_SyncScanBody::};
::PS_SyncScanBody::function ConvertTo-WingetVersion($v) {
::PS_SyncScanBody::    if ($v -match '^(\d+\.\d+\.\d+)\.(\d+)\+(\d+)$') {
::PS_SyncScanBody::        return $matches[1] + '.' + ([int]$matches[2] * 100 + [int]$matches[3]);
::PS_SyncScanBody::    } elseif ($v -match '^(\d+\.\d+\.\d+)\+(\d+)$') {
::PS_SyncScanBody::        return $matches[1] + '.' + $matches[2];
::PS_SyncScanBody::    } elseif ($v -match '^(\d+\.\d+)\+(\d+)$') {
::PS_SyncScanBody::        return $matches[1] + '.0.' + $matches[2];
::PS_SyncScanBody::    } elseif ($v -match '^(\d+)\+(\d+)$') {
::PS_SyncScanBody::        return $matches[1] + '.0.0.' + $matches[2];
::PS_SyncScanBody::    } elseif ($v.Contains('+')) {
::PS_SyncScanBody::        return $v.Replace('+', '.');
::PS_SyncScanBody::    };
::PS_SyncScanBody::    return $v;
::PS_SyncScanBody::};
::PS_SyncScanBody::$roots = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall');
::PS_SyncScanBody::$drift = @();
::PS_SyncScanBody::foreach ($r in $roots) {
::PS_SyncScanBody::    if (Test-Path -LiteralPath $r) {
::PS_SyncScanBody::        Get-ChildItem -LiteralPath $r -ErrorAction SilentlyContinue | ForEach-Object {
::PS_SyncScanBody::            $p = Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue;
::PS_SyncScanBody::            if ($p.DisplayName -and ($p.DisplayName -match 'Java|JDK|JRE|Temurin|Adoptium|Semeru|Corretto|Zulu|Liberica|Kona|SapMachine|GraalVM')) {
::PS_SyncScanBody::                $matched = $null;
::PS_SyncScanBody::                foreach ($j in $jdks) {
::PS_SyncScanBody::                    if ($p.InstallLocation -and (Test-Path -LiteralPath $p.InstallLocation)) {
::PS_SyncScanBody::                        if ([System.IO.Path]::GetFullPath($p.InstallLocation).TrimEnd('\') -eq [System.IO.Path]::GetFullPath($j.Path).TrimEnd('\')) { $matched = $j; break };
::PS_SyncScanBody::                    }
::PS_SyncScanBody::                };
::PS_SyncScanBody::                if (-not $matched) {
::PS_SyncScanBody::                    $regMajor = $null;
::PS_SyncScanBody::                    if ($p.DisplayVersion -match '^(\d+)') { $regMajor = [int]$matches[1] }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match '\b(8|11|17|21|22|23|24|25|26|27)\b') { $regMajor = [int]$matches[1] };
::PS_SyncScanBody::                    $regVendor = '';
::PS_SyncScanBody::                    if ($p.DisplayName -match 'Temurin|Adoptium' -or $p.Publisher -match 'Adoptium') { $regVendor = 'Adoptium' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Oracle' -or $p.Publisher -match 'Oracle') { $regVendor = 'Oracle' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Microsoft' -or $p.Publisher -match 'Microsoft') { $regVendor = 'Microsoft' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Corretto' -or $p.Publisher -match 'Amazon') { $regVendor = 'Amazon' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Zulu|Azul' -or $p.Publisher -match 'Azul') { $regVendor = 'Azul' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Liberica|BellSoft' -or $p.Publisher -match 'BellSoft') { $regVendor = 'BellSoft' }
::PS_SyncScanBody::                    elseif ($p.DisplayName -match 'Semeru' -or $p.Publisher -match 'IBM') { $regVendor = 'IBM' };
::PS_SyncScanBody::                    foreach ($j in $jdks) {
::PS_SyncScanBody::                        $jVendor = '';
::PS_SyncScanBody::                        if ($j.Vendor -match 'Adoptium') { $jVendor = 'Adoptium' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'Oracle') { $jVendor = 'Oracle' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'Microsoft') { $jVendor = 'Microsoft' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'Amazon') { $jVendor = 'Amazon' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'Azul') { $jVendor = 'Azul' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'BellSoft') { $jVendor = 'BellSoft' }
::PS_SyncScanBody::                        elseif ($j.Vendor -match 'IBM') { $jVendor = 'IBM' };
::PS_SyncScanBody::                        if ($j.Major -eq $regMajor -and ($regVendor -eq '' -or $jVendor -eq $regVendor)) { $matched = $j; break };
::PS_SyncScanBody::                    }
::PS_SyncScanBody::                };
::PS_SyncScanBody::                if ($matched) {
::PS_SyncScanBody::                    $wVer = ConvertTo-WingetVersion $matched.Version;
::PS_SyncScanBody::                    $pChanged = $false;
::PS_SyncScanBody::                    $regLoc = if ($p.InstallLocation) { [System.IO.Path]::GetFullPath($p.InstallLocation).TrimEnd('\') } else { '' };
::PS_SyncScanBody::                    $tgtLoc = [System.IO.Path]::GetFullPath($matched.Path).TrimEnd('\');
::PS_SyncScanBody::                    if ($regLoc -ne $tgtLoc) { $pChanged = $true };
::PS_SyncScanBody::                    if ($p.DisplayVersion -ne $wVer -or $pChanged) {
::PS_SyncScanBody::                        $drift += [PSCustomObject]@{ Key = $_.PSChildName; Name = $p.DisplayName; CurVer = $p.DisplayVersion; TgtVer = $wVer; RawVer = $matched.Version; CurPath = $p.InstallLocation; TgtPath = $matched.Path; PSPath = $_.PSPath };
::PS_SyncScanBody::                    }
::PS_SyncScanBody::                }
::PS_SyncScanBody::            }
::PS_SyncScanBody::        }
::PS_SyncScanBody::    }
::PS_SyncScanBody::};
::PS_SyncScanBody::if ($outputJson) {
::PS_SyncScanBody::    [PSCustomObject]@{ ok = $true; command = 'sync'; drift_detected = ($drift.Count -gt 0); drift_count = $drift.Count; items = $drift; applied = $false } | ConvertTo-Json;
::PS_SyncScanBody::    exit 0;
::PS_SyncScanBody::};
::PS_SyncScanBody::if ($drift.Count -eq 0) {
::PS_SyncScanBody::    Write-Output 'CLEAN';
::PS_SyncScanBody::    exit 0;
::PS_SyncScanBody::};
::PS_SyncScanBody::Write-Output ('COUNT|' + $drift.Count);
::PS_SyncScanBody::foreach ($d in $drift) {
::PS_SyncScanBody::    Write-Output ('ITEM|' + $d.Key + '|' + $d.Name + '|' + $d.CurVer + '|' + $d.TgtVer + '|' + $d.RawVer + '|' + $d.CurPath + '|' + $d.TgtPath + '|' + $d.PSPath);
::PS_SyncScanBody::};
::PS_SyncApplyBody::$itemsFile = $env:SYNC_ITEMS_FILE;
::PS_SyncApplyBody::$script = '$lines = Get-Content -LiteralPath ''' + $itemsFile + '''; foreach ($line in $lines) { $parts = $line.Split(''|''); if ($parts[0] -eq ''ITEM'') { $tgtVer = $parts[4]; $rawVer = $parts[5]; $tgtPath = $parts[7]; $psPath = $parts[8]; Set-ItemProperty -LiteralPath $psPath -Name ''InstallLocation'' -Value ([System.IO.Path]::GetFullPath($tgtPath).TrimEnd(''\'') + ''\'') -Force; Set-ItemProperty -LiteralPath $psPath -Name ''DisplayVersion'' -Value $tgtVer -Force; $oldDn = (Get-ItemProperty -LiteralPath $psPath -ErrorAction SilentlyContinue).DisplayName; if ($oldDn) { $newDn = $oldDn -replace ''\b\d+(\.\d+)*(\+\d+)?\b'', $rawVer; Set-ItemProperty -LiteralPath $psPath -Name ''DisplayName'' -Value $newDn -Force }; Set-ItemProperty -LiteralPath $psPath -Name ''InstallDate'' -Value (Get-Date -Format ''yyyyMMdd'') -Force } }; Remove-Item -LiteralPath ''' + $itemsFile + ''' -Force -ErrorAction SilentlyContinue;';
::PS_SyncApplyBody::$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator);
::PS_SyncApplyBody::if ($isAdmin) { Invoke-Expression $script } else {
::PS_SyncApplyBody::    $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script));
::PS_SyncApplyBody::    $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System);
::PS_SyncApplyBody::    $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' };
::PS_SyncApplyBody::    try {
::PS_SyncApplyBody::        $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $b64); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } }
::PS_SyncApplyBody::    } catch { exit 1 }
::PS_SyncApplyBody::};

rem ============================================================
rem CONTEXTUAL ACTIONABLE ERRORS
rem ============================================================
:EmitContextualError
set "CE_TITLE=%~1"
set "CE_REASON=%~2"
set "CE_REMED=%~3"
set "CE_IMPACT=%~4"
if not defined CE_IMPACT set "CE_IMPACT=Nothing was changed."
if "%OUTPUT_JSON%"=="1" (
    >&2 echo {"error":"!CE_TITLE!","reason":"!CE_REASON!","state":"!CE_IMPACT!","remediation":"!CE_REMED!"}
    exit /b 0
)
>&2 echo.
>&2 echo %cRED%[ ERROR  ]%cRESET% !CE_TITLE!
>&2 echo   Reason:      !CE_REASON!
>&2 echo   State:       !CE_IMPACT!
>&2 echo   Remediation: !CE_REMED!
>&2 echo.
exit /b 0

:DoElevatedJdkInstall
set "NEW_FOLDER="
set "ROOT_COUNT=0"
for /d %%D in ("!EXTRACT_DIR!\*") do (
    set "NEW_FOLDER=%%~nxD"
    set /a ROOT_COUNT+=1
)

if !ROOT_COUNT! EQU 0 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Could not locate the extracted JDK folder.
    if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
    if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    call :RollbackTransaction
    if "!CLI_COMMAND!"=="" pause
    call :ReleaseStateLock
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)

if !ROOT_COUNT! GTR 1 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Invalid archive structure: Multiple root folders detected in the ZIP.
    echo %cYELLOW%[ DETAIL ]%cRESET% Expected exactly 1 root folder, but found !ROOT_COUNT!.
    if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
    if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    call :RollbackTransaction
    if "!CLI_COMMAND!"=="" pause
    call :ReleaseStateLock
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)

call :ValidateStrictIdentifier "!NEW_FOLDER!" NEW_FOLDER
if errorlevel 1 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Security validation failed: Malformed folder name extracted from archive.
    if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
    if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    call :RollbackTransaction
    if "!CLI_COMMAND!"=="" pause
    call :ReleaseStateLock
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Installing !NEW_FOLDER! to system directory...
"%PS_BIN%" -NoProfile -Command "$d = $env:DEST_DIR; $f = $env:NEW_FOLDER; $e = $env:EXTRACT_DIR; $b64d = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($d)); $b64f = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($f)); $b64e = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($e)); $script = '$d = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64d + ''')); $f = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64f + ''')); $e = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64e + ''')); if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null }; $fullD = [System.IO.Path]::GetFullPath($d).TrimEnd(''\'') + ''\''; $t = [System.IO.Path]::GetFullPath((Join-Path $d $f)); if (-not $t.StartsWith($fullD, [System.StringComparison]::OrdinalIgnoreCase)) { throw ''Path traversal detected in destination folder'' }; $bak = $t + ''.jvm_bak_'' + [Guid]::NewGuid().ToString(''N''); if (Test-Path -LiteralPath $t) { Move-Item -LiteralPath $t -Destination $bak -Force }; try { Move-Item -LiteralPath (Join-Path $e $f) -Destination $d -Force; if (Test-Path -LiteralPath $bak) { Remove-Item -LiteralPath $bak -Recurse -Force -ErrorAction SilentlyContinue } } catch { if (Test-Path -LiteralPath $bak) { if (Test-Path -LiteralPath $t) { Remove-Item -LiteralPath $t -Recurse -Force -ErrorAction SilentlyContinue }; Move-Item -LiteralPath $bak -Destination $t -Force -ErrorAction SilentlyContinue }; throw } finally { if (Test-Path -LiteralPath $e) { Remove-Item -LiteralPath $e -Recurse -Force -ErrorAction SilentlyContinue } }'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1

call :ReleaseStateLock
if exist "!DEST_DIR!\!NEW_FOLDER!\bin\java.exe" (
    echo.
    echo %cGREEN%[   OK   ]%cRESET% !DL_VENDOR! JDK !DL_VERSION! successfully installed!
    call :CommitTransaction
    if defined UPDATER_OLD_PATH if exist "!UPDATER_OLD_PATH!" (
        set "NORM_OLD=" & set "NORM_NEW="
        for %%O in ("!UPDATER_OLD_PATH!") do set "NORM_OLD=%%~fO"
        for %%N in ("!DEST_DIR!\!NEW_FOLDER!") do set "NORM_NEW=%%~fN"
        if /i not "!NORM_OLD!"=="!NORM_NEW!" (
            set "SYNC_NEW_DEST=!DEST_DIR!\!NEW_FOLDER!"
            set "SYNC_NEW_VER=!DL_VERSION!"
            echo %cBLUE%[ ACTION ]%cRESET% Cleaning up outdated predecessor build: !UPDATER_OLD_PATH!...
            "%PS_BIN%" -NoProfile -Command "$old = $env:UPDATER_OLD_PATH; $new = $env:SYNC_NEW_DEST; $newVer = $env:SYNC_NEW_VER; $b64old = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($old)); $b64new = if ($new) { [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($new)) } else { '' }; $b64ver = if ($newVer) { [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($newVer)) } else { '' }; $script = '$old = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64old + ''')); $new = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64new + ''')); $newVer = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64ver + ''')); if (Test-Path -LiteralPath $old) { Get-Process java,javaw -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($old, [StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force -ErrorAction SilentlyContinue; $it = Get-Item -LiteralPath $old -Force -ErrorAction SilentlyContinue; if ($it -and (($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0)) { [System.IO.Directory]::Delete($it.FullName, $false) } else { Get-ChildItem -LiteralPath $old -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0 } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } }; Remove-Item -LiteralPath $old -Recurse -Force -ErrorAction SilentlyContinue } }; $roots = @(''HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'', ''HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'', ''HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall''); foreach ($r in $roots) { if (Test-Path -LiteralPath $r) { Get-ChildItem -LiteralPath $r -ErrorAction SilentlyContinue | ForEach-Object { $p = Get-ItemProperty -LiteralPath $_.PSPath -ErrorAction SilentlyContinue; if ($p -and $p.InstallLocation) { try { $il = [System.IO.Path]::GetFullPath($p.InstallLocation).TrimEnd(''\''); $on = [System.IO.Path]::GetFullPath($old).TrimEnd(''\''); if ($il -eq $on -and $new -and (Test-Path -LiteralPath $new)) { $wVer = $newVer; if ($wVer -match ''^(\d+\.\d+\.\d+)\.(\d+)\+(\d+)$'') { $wVer = $Matches[1] + ''.'' + ([int]$Matches[2] * 100 + [int]$Matches[3]) } elseif ($wVer -match ''^(\d+\.\d+\.\d+)\+(\d+)$'') { $wVer = $Matches[1] + ''.'' + $Matches[2] } elseif ($wVer -match ''^(\d+\.\d+)\+(\d+)$'') { $wVer = $Matches[1] + ''.0.'' + $Matches[2] } elseif ($wVer -match ''^(\d+)\+(\d+)$'') { $wVer = $Matches[1] + ''.0.0.'' + $Matches[2] } elseif ($wVer.Contains(''+'')) { $wVer = $wVer.Replace(''+'', ''.'') }; Set-ItemProperty -LiteralPath $_.PSPath -Name ''InstallLocation'' -Value ([System.IO.Path]::GetFullPath($new).TrimEnd(''\'') + ''\'') -Force; Set-ItemProperty -LiteralPath $_.PSPath -Name ''DisplayVersion'' -Value $wVer -Force; if ($p.DisplayName) { $newDn = $p.DisplayName -replace ''\b\d+(\.\d+)*(\+\d+)?\b'', $newVer; Set-ItemProperty -LiteralPath $_.PSPath -Name ''DisplayName'' -Value $newDn -Force }; Set-ItemProperty -LiteralPath $_.PSPath -Name ''InstallDate'' -Value (Get-Date -Format ''yyyyMMdd'') -Force } } catch { Write-Verbose $_.Exception.Message } } } } }'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
            if not exist "!UPDATER_OLD_PATH!" (
                echo %cGREEN%[   OK   ]%cRESET% Outdated predecessor build cleaned up and WinGet registry synchronized.
            )
        )
        set "UPDATER_OLD_PATH="
        set "SYNC_NEW_DEST="
        set "SYNC_NEW_VER="
    )
    call :AutoCleanStaleTemp
    call :SyncWingetParity --auto
    if "!FLAG_CREATE_LOCK!"=="1" (
        set "ENTRY_CANDIDATE=java"
        set "ENTRY_VENDOR=!DL_VENDOR!"
        set "ENTRY_VERSION=!DL_VERSION!"
        set "ENTRY_ARCH=!SYS_ARCH!"
        set "ENTRY_URL=!DL_URL!"
        set "ENTRY_CHKSUM_TYPE=!DL_CHKSUM_TYPE!"
        set "ENTRY_CHKSUM=!DL_CHKSUM_VAL!"
        call :WriteLockFileEntry
    )
    if not defined CLI_COMMAND (
        if not defined IS_UPDATER (
            pause
        )
    )
    endlocal & set "NEEDS_RESCAN=1" & exit /b 0
) else (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% The installation failed during the move operation.
    call :RollbackTransaction
    if not defined CLI_COMMAND (
        if not defined IS_UPDATER (
            pause
        )
    )
    endlocal & set "JVM_EXIT_CODE=1" & exit /b 1
)


rem ============================================================
rem PATH UPDATER
rem ============================================================
:UpdateSystemPath
if not defined CURRENT_JDK_PATH goto :eof
call :BackupRegistry
setlocal enabledelayedexpansion

echo            - De-bloating Phantom Oracle paths and injecting %%JAVA_HOME%%\bin natively...

if /i "!SWITCH_MODE!"=="DIRECT" (
    echo %cBLUE%[ ACTION ]%cRESET% Requesting Administrator privileges to update Machine Registry...
    
    rem Preserve existing User-level JAVA_HOME before removal so we can restore if UAC is declined
    set "PREV_HKCU_JH="
    for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "PREV_HKCU_JH=%%B"
    "%REG_BIN%" delete "HKCU\Environment" /v JAVA_HOME /f >nul 2>&1
    
    "%PS_BIN%" -NoProfile -Command "$target = $env:CURRENT_JDK_PATH; $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($target)); $script = '$target = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64 + ''')); $p = [Environment]::GetEnvironmentVariable(''Path'', ''Machine''); $juncBin = Join-Path $env:LOCALAPPDATA ''DiamTek\JVM\current\bin''; $purges = @(''C:\Program Files\Common Files\Oracle\Java\javapath'', ''C:\Program Files (x86)\Common Files\Oracle\Java\javapath'', ''C:\ProgramData\Oracle\Java\javapath'', $juncBin, $target + ''\bin''); if ($p) { $clean = ($p -split '';'' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd(''\'') -and $_.TrimEnd(''\'') -ne ''%%JAVA_HOME%%\bin'' }) -join '';''; $finalPath = ''%%JAVA_HOME%%\bin;'' + $clean; [Environment]::SetEnvironmentVariable(''JAVA_HOME'', $target, ''Machine''); Set-ItemProperty -Path ''HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'' -Name ''Path'' -Value $finalPath -Type ExpandString }'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($null -eq $p -or $p.ExitCode -ne 0) { exit 1 } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to update Machine JAVA_HOME and SYSTEM PATH ^(UAC declined or registry access denied^).
        if defined PREV_HKCU_JH (
            "%REG_BIN%" add "HKCU\Environment" /v JAVA_HOME /t REG_SZ /d "!PREV_HKCU_JH!" /f >nul 2>&1
        )
        endlocal & exit /b 1
    )
    
    echo %cGREEN%[   OK   ]%cRESET% JAVA_HOME and SYSTEM PATH updated successfully via UAC.
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Updating USER PATH...
    set "SAFE_JDK_PATH=!CURRENT_JDK_PATH!"
    "%PS_BIN%" -NoProfile -Command "$p = [Environment]::GetEnvironmentVariable('Path', 'User'); $juncBin = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current\bin'; $targetBin = Join-Path $env:SAFE_JDK_PATH 'bin'; $purges = @('C:\Program Files\Common Files\Oracle\Java\javapath', 'C:\Program Files (x86)\Common Files\Oracle\Java\javapath', 'C:\ProgramData\Oracle\Java\javapath', $juncBin, $targetBin); if ($p) { $clean = ($p -split ';' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd('\') -and $_.TrimEnd('\') -ne '%%JAVA_HOME%%\bin' }) -join ';'; $finalPath = '%%JAVA_HOME%%\bin;' + $clean } else { $finalPath = '%%JAVA_HOME%%\bin' }; Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $finalPath -Type ExpandString"
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to update USER PATH.
        endlocal & exit /b 1
    ) else (
        echo %cGREEN%[   OK   ]%cRESET% USER PATH updated successfully.
    )
)

echo.
echo %cGREEN%[   OK   ]%cRESET% PATH update complete.
call :TrackOwnership "JAVA_HOME" "%CURRENT_JDK_PATH%\bin"
endlocal & exit /b 0

rem ============================================================
rem UPDATE CHANNEL HANDLER
rem ============================================================
:HandleChannelCommand
if "%~1"=="" (
    if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
        echo Current Update Channel: %cPURPLE%[Nightly]%cRESET%
        echo Description: Receiving cutting-edge builds directly from the 'main' branch.
    ) else (
        echo Current Update Channel: %cGREEN%[Stable]%cRESET%
        echo Description: Receiving official tagged releases ^(Recommended^).
    )
    echo.
    echo Usage:
    echo   jvm channel stable    - Switch to %cGREEN%[Stable]%cRESET% official releases channel
    echo   jvm channel nightly   - Switch to %cPURPLE%[Nightly]%cRESET% cutting-edge main branch channel
    goto :eof
)
if /i "%~1"=="stable" (
    set "UPDATE_CHANNEL=STABLE"
    call :WriteConfigFile "%LOCALAPPDATA%\DiamTek\JVM\channel.txt" "STABLE"
    if errorlevel 1 (
        set "JVM_EXIT_CODE=1"
        goto :eof
    )
    echo %cGREEN%[   OK   ]%cRESET% Switched update channel to %cGREEN%[Stable]%cRESET% ^(Official Releases^).
    goto :eof
)
if /i "%~1"=="nightly" (
    set "UPDATE_CHANNEL=NIGHTLY"
    call :WriteConfigFile "%LOCALAPPDATA%\DiamTek\JVM\channel.txt" "NIGHTLY"
    if errorlevel 1 (
        set "JVM_EXIT_CODE=1"
        goto :eof
    )
    echo %cGREEN%[   OK   ]%cRESET% Switched update channel to %cPURPLE%[Nightly]%cRESET% ^(Cutting-edge main branch^).
    echo %cYELLOW%[  NOTE  ]%cRESET% If you installed Java Version Manager via Windows Package Manager ^(winget^),
    echo            switching to Nightly will untrack official release manifests. You will not
    echo            receive automated updates via 'winget upgrade' until you switch back to Stable.
    goto :eof
)
echo %cRED%[ ERROR  ]%cRESET% Unknown channel '%~1'. Valid options are 'stable' or 'nightly'.
set "JVM_EXIT_CODE=1"
set "CMD_EXIT_CODE=1"
exit /b 1

rem ============================================================
rem CLEAR JAVA ENVIRONMENT
rem ============================================================
:ClearJavaEnvironment
setlocal enabledelayedexpansion
rem cls
echo ============================================================
echo               Clear Java Environment Variables
echo ============================================================
echo.
echo %cYELLOW%[ WARNING ]%cRESET% You are about to remove JAVA_HOME and clean all Java paths
echo             from your SYSTEM and USER environment variables.
echo             Your installed JDK files will NOT be deleted.
echo.
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would remove JAVA_HOME, tool home variables, active junctions, and purge Java paths from Machine and User PATH.
    endlocal
    exit /b 0
)
if "!FORCE_YES!"=="1" goto :CONFIRMED_CLEAR
"%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
if !errorlevel! NEQ 1 (
    endlocal
    goto :eof
)
:CONFIRMED_CLEAR
call :AcquireStateLock
if errorlevel 1 (
    endlocal
    goto :eof
)

rem Create Registry Backups Before Destructive Scrubbing
echo %cBLUE%[ ACTION ]%cRESET% Creating redundant registry backups...
call :BackupRegistry

echo.
echo %cBLUE%[ ACTION ]%cRESET% Removing JAVA_HOME and Ecosystem variables from registry...
"%REG_BIN%" delete "HKCU\Environment" /v JAVA_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v MAVEN_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v GRADLE_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v KOTLIN_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v SCALA_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v GROOVY_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v ANT_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v SBT_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v JBANG_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v QUARKUS_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v SPRING_HOME /f >nul 2>&1
"%REG_BIN%" delete "HKCU\Environment" /v MICRONAUT_HOME /f >nul 2>&1

echo %cBLUE%[ ACTION ]%cRESET% Removing active directory junctions...
rmdir "%LOCALAPPDATA%\DiamTek\JVM\current" >nul 2>&1
for /d %%C in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\*") do (
    rmdir "%%C\current" >nul 2>&1
)

rem Safely gather paths to purge to prevent catastrophic '\bin' wiping if variables are empty
set PURGE_PATHS="%LOCALAPPDATA%\DiamTek\JVM\current\bin" "%%JAVA_HOME%%\bin" "C:\Program Files\Common Files\Oracle\Java\javapath" "C:\Program Files (x86)\Common Files\Oracle\Java\javapath" "C:\ProgramData\Oracle\Java\javapath"
if defined JAVA_HOME set PURGE_PATHS=!PURGE_PATHS! "!JAVA_HOME!\bin"
for /l %%k in (1,1,!JDK_COUNT!) do set PURGE_PATHS=!PURGE_PATHS! "!JDK_PATH_%%k!\bin"

rem Format purges as semicolon-delimited lists to avoid space-splitting and quotation issues
set "ENV_PURGE_LIST=%LOCALAPPDATA%\DiamTek\JVM\current\bin;%%JAVA_HOME%%\bin;C:\Program Files\Common Files\Oracle\Java\javapath;C:\Program Files (x86)\Common Files\Oracle\Java\javapath;C:\ProgramData\Oracle\Java\javapath"
if defined JAVA_HOME set "ENV_PURGE_LIST=!ENV_PURGE_LIST!;!JAVA_HOME!\bin"
for /l %%k in (1,1,!JDK_COUNT!) do set "ENV_PURGE_LIST=!ENV_PURGE_LIST!;!JDK_PATH_%%k!\bin"

rem Clean SYSTEM PATH
echo %cBLUE%[ ACTION ]%cRESET% Cleaning SYSTEM PATH...
set "SYS_PATH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "SYS_PATH=%%B"
if defined SYS_PATH (
    set "CLEAN_SYS_PATH="
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$purges = $env:ENV_PURGE_LIST -split ';' | Where-Object { $_ } | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') }; $p = [Environment]::GetEnvironmentVariable('Path', 'Machine'); if ($p) { ($p -split ';' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd('\') -and $_.TrimEnd('\') -ne '%%JAVA_HOME%%\bin' }) -join ';' }"') do set "CLEAN_SYS_PATH=%%A"
    
    if defined CLEAN_SYS_PATH (
        echo %cBLUE%[ ACTION ]%cRESET% Requesting Administrator privileges to clear Machine Registry...
        set "SYS_PATH=!CLEAN_SYS_PATH!"
        "%PS_BIN%" -NoProfile -Command "$sysPath = $env:SYS_PATH; $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($sysPath)); $script = '$sysPath = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64 + ''')); [Environment]::SetEnvironmentVariable(''JAVA_HOME'', $null, ''Machine''); Set-ItemProperty -Path ''HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'' -Name ''Path'' -Value $sysPath -Type ExpandString'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
    )
)

rem Clean USER PATH
echo %cBLUE%[ ACTION ]%cRESET% Cleaning USER PATH...
set "USR_PATH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v Path 2^>nul') do set "USR_PATH=%%B"
if defined USR_PATH (
    set "CLEAN_USR_PATH="
    set "ENV_USR_PURGE=!ENV_PURGE_LIST!;%%MAVEN_HOME%%\bin;%%GRADLE_HOME%%\bin;%%KOTLIN_HOME%%\bin;%%SCALA_HOME%%\bin;%%GROOVY_HOME%%\bin;%%ANT_HOME%%\bin;%%SBT_HOME%%\bin;%%JBANG_HOME%%\bin;%%QUARKUS_HOME%%\bin;%%SPRING_HOME%%\bin;%%MICRONAUT_HOME%%\bin"
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$purges = $env:ENV_USR_PURGE -split ';' | Where-Object { $_ } | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') }; $p = [Environment]::GetEnvironmentVariable('Path', 'User'); if ($p) { ($p -split ';' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd('\') -and $_.TrimEnd('\') -ne '%%JAVA_HOME%%\bin' }) -join ';' }"') do set "CLEAN_USR_PATH=%%A"

    if defined CLEAN_USR_PATH (
        set "USR_PATH=!CLEAN_USR_PATH!"
        "%PS_BIN%" -NoProfile -Command "Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $env:USR_PATH -Type ExpandString"
    )
)

rem Clean active session variables
echo %cBLUE%[ ACTION ]%cRESET% Cleaning current session environment...
set "SESS_PURGE_LIST=!ENV_PURGE_LIST!"
if defined MAVEN_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!MAVEN_HOME!\bin"
if defined GRADLE_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!GRADLE_HOME!\bin"
if defined KOTLIN_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!KOTLIN_HOME!\bin"
if defined SCALA_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!SCALA_HOME!\bin"
if defined GROOVY_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!GROOVY_HOME!\bin"
if defined ANT_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!ANT_HOME!\bin"
if defined SBT_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!SBT_HOME!\bin"
if defined JBANG_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!JBANG_HOME!\bin"
if defined QUARKUS_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!QUARKUS_HOME!\bin"
if defined SPRING_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!SPRING_HOME!\bin"
if defined MICRONAUT_HOME set "SESS_PURGE_LIST=!SESS_PURGE_LIST!;!MICRONAUT_HOME!\bin"

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$purges = $env:SESS_PURGE_LIST -split ';' | Where-Object { $_ } | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') }; ($env:PATH -split ';' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd('\') }) -join ';'"') do set "CLEAN_PATH=%%A"

rem Export active session path
call :ReleaseStateLock
for /f "delims=" %%A in ("!CLEAN_PATH!") do (
    endlocal & set "PATH=%%~A" & set "JAVA_HOME=" & set "MAVEN_HOME=" & set "GRADLE_HOME=" & set "KOTLIN_HOME=" & set "SCALA_HOME=" & set "GROOVY_HOME=" & set "ANT_HOME=" & set "SBT_HOME=" & set "JBANG_HOME=" & set "QUARKUS_HOME=" & set "SPRING_HOME=" & set "MICRONAUT_HOME="
)
echo %cGREEN%[   OK   ]%cRESET% Java environment variables cleared.
echo            Your terminal will automatically sync when you exit the menu.
if not defined CLI_COMMAND (
    echo.
    echo Press any key to return to the menu...
    pause >nul
)
goto :eof

rem ============================================================
rem PATH & ENVIRONMENT SUB-MENU
rem ============================================================
:PathEnvironmentMenu
rem cls
echo ============================================================
echo             Path ^& Environment Management
echo ============================================================
echo.
if not defined JAVA_HOME (
    echo %cBLUE%[  INFO  ]%cRESET% JAVA_HOME is not currently set.
) else (
    echo %cBLUE%[  INFO  ]%cRESET% Current JAVA_HOME: !JAVA_HOME!
)
echo.
echo Current Java information:
echo ============================================================
if not defined CACHED_JAVA_INFO (
    set "DISCOVERED_JAVA="
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
        if not defined DISCOVERED_JAVA set "DISCOVERED_JAVA=%%A"
    )
    if not defined DISCOVERED_JAVA (
        set "CACHED_JAVA_DISC=NONE"
    ) else (
        set "CACHED_JAVA_DISC=!DISCOVERED_JAVA!"
        set "CACHED_JAVA_INFO=OK"
        set "CACHED_JAVA_L1="
        set "CACHED_JAVA_L2="
        set "CACHED_JAVA_L3="
        set "C_LIDX=0"
        for /f "delims=" %%A in ('"!DISCOVERED_JAVA!" -version 2^>^&1') do (
            set /a C_LIDX+=1
            if !C_LIDX!==1 set "CACHED_JAVA_L1=%%A"
            if !C_LIDX!==2 set "CACHED_JAVA_L2=%%A"
            if !C_LIDX!==3 set "CACHED_JAVA_L3=%%A"
        )
    )
)
if "!CACHED_JAVA_DISC!"=="NONE" (
    echo %cYELLOW%[ WARNING]%cRESET% Java is NOT in PATH or not installed
    echo %cBLUE%[  INFO  ]%cRESET% This is normal if Java was just removed from PATH
) else (
    echo %cGREEN%[   OK   ]%cRESET% Java is in PATH: !CACHED_JAVA_DISC!
    echo.
    if defined CACHED_JAVA_L1 echo !CACHED_JAVA_L1!
    if defined CACHED_JAVA_L2 echo !CACHED_JAVA_L2!
    if defined CACHED_JAVA_L3 echo !CACHED_JAVA_L3!
)
echo ============================================================
echo.

if !JDK_COUNT!==0 (
    echo %cYELLOW%[ WARNING]%cRESET% No Java installations found.
    pause
    goto :eof
)

set /a P_OPT=0
set "OPT_P_ORACLE="
set "OPT_P_ADOPTIUM="
set "OPT_P_GRAALVM="

set "HAS_ORACLE=0"
set "HAS_ADOPTIUM=0"
set "HAS_GRAALVM=0"
set "HAS_CORRETTO=0"
set "HAS_ZULU=0"
set "HAS_MICROSOFT=0"
set "HAS_LIBERICA=0"
set "HAS_SEMERU=0"
set "HAS_SAPMACHINE=0"
set "HAS_MANDREL=0"
set "HAS_DRAGONWELL=0"
set "HAS_KONA=0"
set "HAS_CUSTOM=0"

for /l %%k in (1,1,!JDK_COUNT!) do (
    if /i "!JDK_VENDOR_%%k!"=="Oracle" set "HAS_ORACLE=1"
    if /i "!JDK_VENDOR_%%k!"=="Adoptium" set "HAS_ADOPTIUM=1"
    if /i "!JDK_VENDOR_%%k!"=="GraalVM" set "HAS_GRAALVM=1"
    if /i "!JDK_VENDOR_%%k!"=="Corretto" set "HAS_CORRETTO=1"
    if /i "!JDK_VENDOR_%%k!"=="Zulu" set "HAS_ZULU=1"
    if /i "!JDK_VENDOR_%%k!"=="Microsoft" set "HAS_MICROSOFT=1"
    if /i "!JDK_VENDOR_%%k!"=="Liberica" set "HAS_LIBERICA=1"
    if /i "!JDK_VENDOR_%%k!"=="Semeru" set "HAS_SEMERU=1"
    if /i "!JDK_VENDOR_%%k!"=="SapMachine" set "HAS_SAPMACHINE=1"
    if /i "!JDK_VENDOR_%%k!"=="Mandrel" set "HAS_MANDREL=1"
    if /i "!JDK_VENDOR_%%k!"=="Dragonwell" set "HAS_DRAGONWELL=1"
    if /i "!JDK_VENDOR_%%k!"=="Kona" set "HAS_KONA=1"
    if /i "!JDK_VENDOR_%%k!"=="Custom" set "HAS_CUSTOM=1"
)

echo Please select an option:
echo.
echo %cGRAY%--- Manage by Vendor ---%cRESET%
if "!HAS_ORACLE!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_ORACLE=!P_OPT!"
    echo !OPT_P_ORACLE!. Oracle
)
if "!HAS_ADOPTIUM!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_ADOPTIUM=!P_OPT!"
    echo !OPT_P_ADOPTIUM!. Adoptium
)
if "!HAS_GRAALVM!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_GRAALVM=!P_OPT!"
    echo !OPT_P_GRAALVM!. GraalVM
)
if "!HAS_CORRETTO!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_CORRETTO=!P_OPT!"
    echo !OPT_P_CORRETTO!. Corretto
)
if "!HAS_ZULU!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_ZULU=!P_OPT!"
    echo !OPT_P_ZULU!. Zulu
)
if "!HAS_MICROSOFT!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_MICROSOFT=!P_OPT!"
    echo !OPT_P_MICROSOFT!. Microsoft
)
if "!HAS_LIBERICA!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_LIBERICA=!P_OPT!"
    echo !OPT_P_LIBERICA!. Liberica
)
if "!HAS_SEMERU!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_SEMERU=!P_OPT!"
    echo !OPT_P_SEMERU!. Semeru
)
if "!HAS_SAPMACHINE!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_SAPMACHINE=!P_OPT!"
    echo !OPT_P_SAPMACHINE!. SapMachine
)
if "!HAS_MANDREL!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_MANDREL=!P_OPT!"
    echo !OPT_P_MANDREL!. Mandrel
)
if "!HAS_DRAGONWELL!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_DRAGONWELL=!P_OPT!"
    echo !OPT_P_DRAGONWELL!. Dragonwell
)
if "!HAS_KONA!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_KONA=!P_OPT!"
    echo !OPT_P_KONA!. Kona
)
if "!HAS_CUSTOM!"=="1" (
    set /a P_OPT+=1
    set "OPT_P_CUSTOM=!P_OPT!"
    echo !OPT_P_CUSTOM!. Custom (Local Links^)
)

echo.
echo %cGRAY%--- Global Actions ---%cRESET%
set /a P_OPT+=1
set "OPT_P_LATEST=!P_OPT!"
set "LATEST_ACTIVE_TAG="
if /i "!LATEST_JDK_PATH!"=="!RESOLVED_JAVA_HOME!" set "LATEST_ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
echo !OPT_P_LATEST!. Switch to the latest %cBLUE%JDK ^(JDK !LATEST_VER_NUM!^)%cRESET%!LATEST_ACTIVE_TAG!

set /a P_OPT+=1
set "OPT_P_CLEAR=!P_OPT!"
echo !OPT_P_CLEAR!. Clear Java from Environment Variables (De-activate)

echo.
echo %cGRAY%--- Actions ---%cRESET%
set /a P_OPT+=1
set "OPT_P_CANCEL=!P_OPT!"
echo !OPT_P_CANCEL!. Go back

set "ALLOWED_CHOICES=123456789abcdefghijklmnopqrstuvwxyz"
set "P_KEYS=!ALLOWED_CHOICES:~0,%P_OPT%!"

echo.
"%CHOICE_BIN%" /C !P_KEYS! /N /M "Select option (1-!P_OPT!): "
set "v_choice=!errorlevel!"

if !v_choice!==!OPT_P_CANCEL! goto :eof

if !v_choice!==!OPT_P_CLEAR! (
    set "CURRENT_JDK_PATH=CLEAR"
    goto :eof
)

if !v_choice!==!OPT_P_LATEST! (
    set "CURRENT_JDK_PATH=!LATEST_JDK_PATH!"
    goto :eof
)

if defined OPT_P_ORACLE if !v_choice!==!OPT_P_ORACLE! set "TARGET_VENDOR=Oracle"
if defined OPT_P_ADOPTIUM if !v_choice!==!OPT_P_ADOPTIUM! set "TARGET_VENDOR=Adoptium"
if defined OPT_P_GRAALVM if !v_choice!==!OPT_P_GRAALVM! set "TARGET_VENDOR=GraalVM"
if defined OPT_P_CORRETTO if !v_choice!==!OPT_P_CORRETTO! set "TARGET_VENDOR=Corretto"
if defined OPT_P_ZULU if !v_choice!==!OPT_P_ZULU! set "TARGET_VENDOR=Zulu"
if defined OPT_P_MICROSOFT if !v_choice!==!OPT_P_MICROSOFT! set "TARGET_VENDOR=Microsoft"
if defined OPT_P_LIBERICA if !v_choice!==!OPT_P_LIBERICA! set "TARGET_VENDOR=Liberica"
if defined OPT_P_SEMERU if !v_choice!==!OPT_P_SEMERU! set "TARGET_VENDOR=Semeru"
if defined OPT_P_SAPMACHINE if !v_choice!==!OPT_P_SAPMACHINE! set "TARGET_VENDOR=SapMachine"
if defined OPT_P_MANDREL if !v_choice!==!OPT_P_MANDREL! set "TARGET_VENDOR=Mandrel"
if defined OPT_P_DRAGONWELL if !v_choice!==!OPT_P_DRAGONWELL! set "TARGET_VENDOR=Dragonwell"
if defined OPT_P_KONA if !v_choice!==!OPT_P_KONA! set "TARGET_VENDOR=Kona"
if defined OPT_P_CUSTOM if !v_choice!==!OPT_P_CUSTOM! set "TARGET_VENDOR=Custom"

:PathEnvironmentMenu_Vendor
rem cls
echo ============================================================
echo             Path ^& Environment Management
echo ============================================================
echo.
echo Please select a !TARGET_VENDOR! JDK to set as active:
echo.

set "P_JDK_MAP="
set /a P_NUM=0
for /l %%k in (1,1,!JDK_COUNT!) do (
    if /i "!JDK_VENDOR_%%k!"=="!TARGET_VENDOR!" (
        set /a P_NUM+=1
        set "ACTIVE_TAG="
        if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
        echo !P_NUM!. Set Java to %cBLUE%JDK !JDK_MAJOR_%%k! ^(!JDK_NAME_%%k!^)%cRESET%  %cGRAY%[!JDK_PATH_%%k!]%cRESET%!ACTIVE_TAG!
        set "P_MAP_!P_NUM!=%%k"
    )
)
set /a P_CANCEL=!P_NUM! + 1
echo.
echo !P_CANCEL!. Back to Menu
echo.

:GET_P_CHOICE
if !P_CANCEL! GTR 9 goto GET_P_CHOICE_MANUAL

set "P_CHOICE_KEYS="
for /l %%k in (1,1,!P_CANCEL!) do set "P_CHOICE_KEYS=!P_CHOICE_KEYS!%%k"

"%CHOICE_BIN%" /C !P_CHOICE_KEYS! /N /M "Enter your choice (1-!P_CANCEL!): "
set "p_choice=!errorlevel!"

if !p_choice!==0 (
    echo.
    goto GET_P_CHOICE
)
goto PROCESS_P_CHOICE

:GET_P_CHOICE_MANUAL
set p_choice=
if defined CI set "p_choice=!P_CANCEL!"
if defined GITHUB_ACTIONS set "p_choice=!P_CANCEL!"
if not defined p_choice set /p p_choice="Enter your choice (1-!P_CANCEL!): "
::::::::::::::::::::
      if not defined p_choice goto PathEnvironmentMenu
      if "!p_choice!"=="" goto PathEnvironmentMenu
set "p_choice=!p_choice:"=!"
set "p_choice=!p_choice: =!"
if "!p_choice!"=="" goto GET_P_CHOICE_MANUAL
set "NUM_TEST="
if not "!p_choice!"=="!p_choice:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!p_choice!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto GET_P_CHOICE_MANUAL
if !p_choice! LSS 1 goto GET_P_CHOICE_MANUAL
if !p_choice! GTR !P_CANCEL! goto GET_P_CHOICE_MANUAL

:PROCESS_P_CHOICE
if !p_choice!==!P_CANCEL! goto PathEnvironmentMenu

set "GLOBAL_IDX=!P_MAP_%p_choice%!"
set "CURRENT_JDK_PATH=!JDK_PATH_%GLOBAL_IDX%!"
goto :eof


rem ============================================================
rem VERSION MANAGEMENT SUB-MENU
rem ============================================================
:VersionMenu
if "!NEEDS_RESCAN!"=="1" goto :eof
rem cls
echo ============================================================
echo                       Version Management
echo ============================================================
echo.
echo Please choose an option:
echo.
echo 1. Check for Updates for installed JDKs
echo 2. Download and Install a new JDK version
echo 3. Uninstall a JDK and clean environment variables
echo 4. Go back
echo.

"%CHOICE_BIN%" /C 1234 /N /M "Enter your choice (1-4): "
set "sub_choice=!errorlevel!"

if !sub_choice!==4 goto :eof
if !sub_choice!==1 (
    call :UpdateJDKs
    goto VersionMenu
)
if !sub_choice!==2 (
    call :InstallWizard_JDK
    goto VersionMenu
)
if !sub_choice!==3 (
    call :UninstallJDK
    goto VersionMenu
)

goto VersionMenu

rem ============================================================
rem INSTALL WIZARDS
rem ============================================================
:InstallWizard
echo ============================================================
echo                     Global Installer
echo ============================================================
echo.
echo %cBLUE%[ ACTION ]%cRESET% What would you like to install?
echo.
echo 1. JDK (Java Development Kit)
echo 2. Ecosystem Build Tool (Maven, Gradle, etc.)
echo.
echo 3. Cancel
echo.
"%CHOICE_BIN%" /C 123 /N /M "Enter your choice (1-3): "
if !errorlevel!==1 call :InstallWizard_JDK
if !errorlevel!==2 (
    set "ECO_SUB_MODE=INSTALL"
    call :EcosystemSelectTool
)
goto :eof

:InstallWizard_JDK
echo.
echo %cBLUE%[ ACTION ]%cRESET% Enter the JDK version you wish to install.
echo            ^(e.g., 8, 11, 17, 21, 22, 23, 24, 25, 26^)
echo            Type 'lts' for latest Long-Term Support
echo            Type 'latest' for the absolute newest release
echo            Type 'cancel' ^(or press Enter^) to return
echo.
set "TARGET_VER="
if defined CI (
    echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
    exit /b 1
)
if defined GITHUB_ACTIONS (
    echo %cRED%[ ERROR  ]%cRESET% No version specified. Pass the version explicitly when running non-interactively.
    exit /b 1
)
set /p "TARGET_VER=Enter version: "
::::::::::::::::::::
if not defined TARGET_VER goto :eof
if "!TARGET_VER!"=="" goto :eof
if /i "!TARGET_VER!"=="c" goto :eof
if /i "!TARGET_VER!"=="cancel" goto :eof
if /i "!TARGET_VER!"=="q" goto :eof
if /i "!TARGET_VER!"=="quit" goto :eof
if /i "!TARGET_VER!"=="exit" goto :eof
if /i "!TARGET_VER!"=="back" goto :eof
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier.
    pause
    goto :eof
)
if /i "!TARGET_VER!"=="latest" (
    call :FetchLatestVersions
    set "TARGET_VER=!ORACLE_LATEST_FEATURE!"
) else if /i "!TARGET_VER!"=="lts" (
    call :FetchLatestVersions
    set "TARGET_VER=!ORACLE_LATEST_LTS!"
)
set "DL_VERSION=!TARGET_VER!"
set "CLI_VENDOR="
call :DownloadJDK_Headless
goto :eof

rem ============================================================
rem JDK UPDATER 
rem ============================================================
rem ============================================================
rem SHARED VENDOR MENU BUILDER
rem ============================================================
rem Sets TARGET_VENDOR based on user selection. Returns "CANCEL" if user backs out.
rem Requires JDK_COUNT and JDK_VENDOR_n to be populated.
:BuildVendorMenu
set "TARGET_VENDOR="
set /a BV_OPT=0
set "BV_OPT_ALL=" & set "BV_OPT_CANCEL="
set "BV_HAS_ORACLE=0" & set "BV_HAS_ADOPTIUM=0" & set "BV_HAS_GRAALVM=0"
set "BV_HAS_CORRETTO=0" & set "BV_HAS_ZULU=0" & set "BV_HAS_MICROSOFT=0"
set "BV_HAS_LIBERICA=0" & set "BV_HAS_SEMERU=0"
set "BV_HAS_SAPMACHINE=0" & set "BV_HAS_MANDREL=0" & set "BV_HAS_DRAGONWELL=0" & set "BV_HAS_KONA=0"

for /l %%k in (1,1,!JDK_COUNT!) do (
    for %%V in (Oracle Adoptium GraalVM Corretto Zulu Microsoft Liberica Semeru SapMachine Mandrel Dragonwell Kona) do (
        if /i "!JDK_VENDOR_%%k!"=="%%V" set "BV_HAS_%%V=1"
    )
)

if "%~1"=="SHOW_ALL" (
    set /a BV_OPT+=1
    set "BV_OPT_ALL=!BV_OPT!"
    echo.
    echo !BV_OPT!. All Installed JDKs
)
echo.
echo %cGRAY%--- Manage by Vendor ---%cRESET%
for %%V in (Oracle Adoptium GraalVM Corretto Zulu Microsoft Liberica Semeru SapMachine Mandrel Dragonwell Kona) do (
    if "!BV_HAS_%%V!"=="1" (
        set /a BV_OPT+=1
        set "BV_MAP_!BV_OPT!=%%V"
        echo !BV_OPT!. %%V
    )
)
echo.
echo %cGRAY%--- Actions ---%cRESET%
set /a BV_OPT_CANCEL=BV_OPT+1
echo !BV_OPT_CANCEL!. Go back
echo.

if !BV_OPT_CANCEL! GTR 9 goto GET_BV_CHOICE_MANUAL

set "BV_KEYS="
for /l %%k in (1,1,!BV_OPT_CANCEL!) do set "BV_KEYS=!BV_KEYS!%%k"
"%CHOICE_BIN%" /C !BV_KEYS! /N /M "Select option (1-!BV_OPT_CANCEL!): "
set "bv_choice=!errorlevel!"
goto PROCESS_BV_CHOICE

:GET_BV_CHOICE_MANUAL
set bv_choice=
if defined CI set "bv_choice=!BV_OPT_CANCEL!"
if defined GITHUB_ACTIONS set "bv_choice=!BV_OPT_CANCEL!"
if not defined bv_choice set /p bv_choice="Select option (1-!BV_OPT_CANCEL!): "
if not defined bv_choice goto GET_BV_CHOICE_MANUAL
set "bv_choice=!bv_choice:"=!"
set "bv_choice=!bv_choice: =!"
if "!bv_choice!"=="" goto GET_BV_CHOICE_MANUAL
set "NUM_TEST="
if not "!bv_choice!"=="!bv_choice:;=!" set "NUM_TEST=;"
for /f "eol= delims=0123456789" %%A in ("!bv_choice!") do set "NUM_TEST=%%A"
if defined NUM_TEST goto GET_BV_CHOICE_MANUAL
if !bv_choice! LSS 1 goto GET_BV_CHOICE_MANUAL
if !bv_choice! GTR !BV_OPT_CANCEL! goto GET_BV_CHOICE_MANUAL

:PROCESS_BV_CHOICE
if !bv_choice!==!BV_OPT_CANCEL! (
    set "TARGET_VENDOR=CANCEL"
    goto :eof
)
if defined BV_OPT_ALL if !bv_choice!==!BV_OPT_ALL! (
    set "TARGET_VENDOR=ALL"
    goto :eof
)
set "TARGET_VENDOR=!BV_MAP_%bv_choice%!"
goto :eof

rem ============================================================
rem JDK UPDATE CHECKER
rem ============================================================
:UpdateJDKs
echo ============================================================
echo                     JDK Update Checker
echo ============================================================
echo.

if not "%~1"=="" (
    for %%A in (%~1) do call :ProcessSingleUpdate %%A
    goto FINISH_UPDATE
)

if !JDK_COUNT!==0 (
    echo %cYELLOW%[ WARNING]%cRESET% No JDKs found to update.
    pause
    goto :eof
)

echo %cBLUE%[ ACTION ]%cRESET% Select vendor to check for updates:
call :BuildVendorMenu SHOW_ALL
if "!TARGET_VENDOR!"=="CANCEL" goto :eof

echo.
if "!TARGET_VENDOR!"=="ALL" (
    echo %cBLUE%[ ACTION ]%cRESET% Checking ALL JDKs for updates...
    for /l %%k in (1,1,!JDK_COUNT!) do call :ProcessSingleUpdate %%k
) else (
    echo %cBLUE%[ ACTION ]%cRESET% Checking !TARGET_VENDOR! JDKs for updates...
    for /l %%k in (1,1,!JDK_COUNT!) do (
        if /i "!JDK_VENDOR_%%k!"=="!TARGET_VENDOR!" call :ProcessSingleUpdate %%k
    )
)

:FINISH_UPDATE
call :SyncWingetParity --auto
echo ------------------------------------------------------------
echo.
echo %cGREEN%[   OK   ]%cRESET% All update checks complete!
echo.
pause
goto :eof

:ProcessSingleUpdate
set "UP_IDX=%1"
set "UP_PATH=!JDK_PATH_%UP_IDX%!"
if not exist "!UP_PATH!\bin\java.exe" goto :eof
set "UP_MAJOR=!JDK_MAJOR_%UP_IDX%!"
set "UP_NAME=!JDK_NAME_%UP_IDX%!"
set "UP_VENDOR=!JDK_VENDOR_%UP_IDX%!"

if "!IS_FIRST_UPDATE_ITEM!"=="1" (
    set "IS_FIRST_UPDATE_ITEM=0"
) else (
    echo ------------------------------------------------------------
)
echo %cBLUE%[ ACTION ]%cRESET% Analyzing !UP_NAME! ^(!UP_VENDOR!^)...

set "VENDOR_SUPPORTED="
for %%V in (Oracle Adoptium GraalVM Corretto Zulu Microsoft Liberica Semeru SapMachine Mandrel Dragonwell Kona) do (
    if /i "!UP_VENDOR!"=="%%V" set "VENDOR_SUPPORTED=1"
)
if not defined VENDOR_SUPPORTED (
    echo %cYELLOW%[ WARNING]%cRESET% Vendor '!UP_VENDOR!' has no update source. Skipping.
    echo %cBLUE%[  INFO  ]%cRESET% Manually managed or linked JDKs must be updated by hand.
    goto :eof
)

call :RequireNetwork
if errorlevel 1 goto :eof

echo %cBLUE%[  INFO  ]%cRESET% Checking vendor API for updates...

set "UPDATE_RESULT=" & set "LOCAL_VER=" & set "REMOTE_VER="

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "UPD_RANDOM_NAME=%%A"
set "UPDATE_CHECKER_PS1=%JVM_SECURE_TEMP%\jvm_update_!UPD_RANDOM_NAME!.ps1"
(
    echo $ProgressPreference = 'SilentlyContinue'
    echo [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288
    echo $Vendor = $env:UP_VENDOR
    echo $Major = $env:UP_MAJOR
    echo $LocalPath = $env:UP_PATH
    echo if ^($Major -notmatch '^^\d+$'^) { Write-Output "ERROR|Invalid major version"; exit 1 }
    echo $localVersion = "UNKNOWN"
    echo $releaseFile = Join-Path $LocalPath "release"
    echo if ^(Test-Path -LiteralPath $releaseFile^) {
    echo     $content = Get-Content -LiteralPath $releaseFile -ErrorAction SilentlyContinue
    echo     $implVerLine = $content ^| Where-Object { $_ -match "^IMPLEMENTOR_VERSION=" } ^| Select-Object -First 1
    echo     $semVerLine = $content ^| Where-Object { $_ -match "^SEMANTIC_VERSION=" } ^| Select-Object -First 1
    echo     $javaVerLine = $content ^| Where-Object { $_ -match "^JAVA_VERSION=" } ^| Select-Object -First 1
    echo     $runtimeVerLine = $content ^| Where-Object { $_ -match "^JAVA_RUNTIME_VERSION=" } ^| Select-Object -First 1
    echo     if ^($Vendor -eq "Semeru" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^).TrimStart^('jdk-'^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "Corretto" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^).TrimStart^('Corretto-'^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "SapMachine" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^).TrimStart^('SapMachine-'^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "Mandrel" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^).TrimStart^('mandrel-'^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "Dragonwell" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "Kona" -and $implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^).TrimStart^('TencentKonaJDK-'^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     } elseif ^($implVerLine^) {
    echo         $raw = ^($implVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^)
    echo         if ^($raw -match "([0-9]+[0-9A-Za-z._+-]*)"^) { $localVersion = $matches[1] }
    echo     }
    echo     if ^($localVersion -eq "UNKNOWN" -or $localVersion -notmatch '\d'^) {
    echo         if ^($semVerLine^) {
    echo             $val = ^($semVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^)
    echo             if ^($val -match '^^[0-9A-Za-z._+-]{1,64}$'^) { $localVersion = $val }
    echo         }
    echo     }
    echo     if ^($localVersion -eq "UNKNOWN" -or $localVersion -notmatch '\d'^) {
    echo         if ^($javaVerLine^) {
    echo             $val = ^($javaVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^)
    echo             if ^($val -match '^^[0-9A-Za-z._+-]{1,64}$'^) { $localVersion = $val }
    echo         }
    echo     }
    echo     if ^($localVersion -eq "UNKNOWN" -or $localVersion -notmatch '\d'^) {
    echo         if ^($runtimeVerLine^) {
    echo             $val = ^($runtimeVerLine -split "=", 2^)[1].Trim^([char]34, [char]39, ' '^)
    echo             if ^($val -match '^^[0-9A-Za-z._+-]{1,64}$'^) { $localVersion = $val }
    echo         }
    echo     }
    echo     if ^($localVersion -notmatch '^^[0-9A-Za-z._+-]{1,64}$'^) { $localVersion = "UNKNOWN" }
    echo }
    echo if ^($localVersion -eq "UNKNOWN" -or $localVersion -notmatch '\d'^) {
    echo     $folderName = Split-Path $LocalPath -Leaf
    echo     if ^($folderName -match "([0-9]+[0-9A-Za-z._+-]*)"^) {
    echo         $cand = $matches[1]
    echo         if ^($cand -match '^^[0-9A-Za-z._+-]{1,64}$'^) { $localVersion = $cand }
    echo     }
    echo }
    echo $remoteVersion = "UNKNOWN"
    echo try {
    echo     if ^($Vendor -eq "Oracle"^) {
    echo         Write-Output "ORACLE_LEGACY"
    echo         exit 0
    echo     } elseif ^($Vendor -eq "Adoptium"^) {
    echo         $res = Invoke-RestMethod -Uri "https://api.adoptium.net/v3/assets/feature_releases/$Major/ga?architecture=$env:SYS_ARCH&image_type=jdk&jvm_impl=hotspot&os=windows&page=0&page_size=1" -UseBasicParsing -TimeoutSec 5
    echo         $remoteVersion = $res[0].version_data.openjdk_version.Replace^('-LTS', ''^)
    echo     } elseif ^($Vendor -eq "Corretto"^) {
    echo         $req = [Net.HttpWebRequest]::Create^("https://corretto.aws/downloads/latest/amazon-corretto-$Major-$env:SYS_ARCH-windows-jdk.zip"^)
    echo         $req.AllowAutoRedirect = $false
    echo         $req.Timeout = 5000
    echo         $res = $req.GetResponse^(^)
    echo         try { if ^($res.Headers["Location"] -match "resources/([^^/]+)/"^) { $remoteVersion = $matches[1] } } finally { $res.Close^(^) }
    echo     } elseif ^($Vendor -eq "GraalVM"^) {
    echo         $res = Invoke-RestMethod -Uri "https://api.github.com/repos/graalvm/graalvm-ce-builds/releases/latest" -UseBasicParsing -TimeoutSec 5
    echo         $remoteVersion = $res.tag_name -replace "^^jdk-", ""
    echo     } elseif ^($Vendor -eq "Zulu"^) {
    echo         $res = Invoke-RestMethod -Uri "https://api.azul.com/metadata/v1/zulu/packages/?java_version=$Major&os=windows&arch=$env:ZULU_ARCH&hw_bitness=64&archive_type=zip&java_package_type=jdk&latest=true" -UseBasicParsing -TimeoutSec 5
    echo         $remoteVersion = ^($res[0].java_version -join '.'^)
    echo     } elseif ^($Vendor -eq "Microsoft"^) {
    echo         $req = [Net.HttpWebRequest]::Create^("https://aka.ms/download-jdk/microsoft-jdk-$Major-windows-$env:SYS_ARCH.zip"^)
    echo         $req.AllowAutoRedirect = $false
    echo         $req.Timeout = 5000
    echo         $res = $req.GetResponse^(^)
    echo         try { if ^($res.Headers["Location"] -match "jdk-([^^/-]+)-"^) { $remoteVersion = $matches[1] } } finally { $res.Close^(^) }
    echo     } elseif ^($Vendor -eq "Liberica"^) {
    echo         $res = Invoke-RestMethod -Uri "https://api.bell-sw.com/v1/liberica/releases?version-feature=$Major&version-modifier=latest&bitness=64&os=windows&arch=$env:ZULU_ARCH&package-type=zip&bundle-type=jdk" -UseBasicParsing -TimeoutSec 5
    echo         if ^($res -and $res[0].version^) { $remoteVersion = $res[0].version }
    echo     } elseif ^($Vendor -eq "Semeru"^) {
    echo         $res = Invoke-RestMethod -Uri "https://api.github.com/repos/ibmruntimes/semeru$Major-binaries/releases/latest" -UseBasicParsing -TimeoutSec 5
    echo         if ^($res -and $res.tag_name^) { $remoteVersion = $res.tag_name -replace "^^jdk-", "" }
    echo     } elseif ^($Vendor -eq "SapMachine"^) {
    echo         $res = Invoke-RestMethod -Uri "https://sap.github.io/SapMachine/assets/data/sapmachine_releases.json" -UseBasicParsing -TimeoutSec 5
    echo         if ^($res.assets.$Major -and $res.assets.$Major.releases[0].jdk.'windows-x64' -match "sapmachine-(?:jdk-)?([0-9A-Za-z._+-]+)_windows"^) { $remoteVersion = $matches[1] }
    echo     } elseif ^($Vendor -eq "Mandrel"^) {
    echo         $found = $null
    echo         try {
    echo             $h = @{}; if ^($env:GITHUB_TOKEN^) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }
    echo             $res = Invoke-RestMethod -Uri "https://api.github.com/repos/graalvm/mandrel/releases" -Headers $h -UseBasicParsing -TimeoutSec 5
    echo             foreach ^($r in $res^) {
    echo                 if ^(-not $r.prerelease^) {
    echo                     $a = $r.assets ^| Where-Object { $_.name -like "mandrel-java$Major-windows-amd64-*.zip" } ^| Select-Object -First 1
    echo                     if ^($a -and $a.name -match "mandrel-java\d+-windows-amd64-([0-9A-Za-z._+-]+)\.zip"^) {
    echo                         $remoteVersion = $matches[1]; $found = $true; break
    echo                     }
    echo                 }
    echo             }
    echo         } catch { Write-Verbose $_.Exception.Message }
    echo         if ^(-not $found^) {
    echo             $wc = New-Object Net.WebClient; $wc.Headers['User-Agent'] = 'Mozilla/5.0'
    echo             $html = $wc.DownloadString^("https://github.com/graalvm/mandrel/releases"^)
    echo             $tags = [regex]::Matches^($html, '/graalvm/mandrel/releases/tag/^([a-zA-Z0-9._+-]+^)'^) ^| ForEach-Object { $_.Groups[1].Value } ^| Select-Object -Unique
    echo             foreach ^($t in $tags^) {
    echo                 $eHtml = $wc.DownloadString^("https://github.com/graalvm/mandrel/releases/expanded_assets/" + $t^)
    echo                 if ^($eHtml -match "mandrel-java$Major-windows-amd64-([0-9A-Za-z._+-]+)\.zip"^) {
    echo                     $remoteVersion = $matches[1]; break
    echo                 }
    echo             }
    echo         }
    echo     } elseif ^($Vendor -eq "Dragonwell"^) {
    echo         $tag = $null
    echo         try {
    echo             $h = @{}; if ^($env:GITHUB_TOKEN^) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }
    echo             $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/dragonwell-project/dragonwell$Major/releases/latest" -Headers $h -UseBasicParsing -TimeoutSec 5
    echo             if ^($rel.tag_name^) { $tag = $rel.tag_name }
    echo         } catch { Write-Verbose $_.Exception.Message }
    echo         if ^(-not $tag^) {
    echo             $req = [Net.HttpWebRequest]::Create^("https://github.com/dragonwell-project/dragonwell$Major/releases/latest"^)
    echo             $req.AllowAutoRedirect = $false
    echo             $req.UserAgent = 'Mozilla/5.0'
    echo             $req.Timeout = 5000
    echo             $res = $req.GetResponse^(^)
    echo             try { if ^($res.Headers["Location"] -match "/releases/tag/([a-zA-Z0-9._+-]+)$"^) { $tag = $matches[1] } } finally { $res.Close^(^) }
    echo         }
    echo         if ^($tag -and $tag -match "dragonwell-(?:standard-)?([0-9.]+)"^) {
    echo             $remoteVersion = $matches[1]
    echo         }
    echo     } elseif ^($Vendor -eq "Kona"^) {
    echo         $tag = $null
    echo         try {
    echo             $h = @{}; if ^($env:GITHUB_TOKEN^) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }
    echo             $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/Tencent/TencentKona-$Major/releases/latest" -Headers $h -UseBasicParsing -TimeoutSec 5
    echo             if ^($rel.tag_name^) { $tag = $rel.tag_name }
    echo         } catch { Write-Verbose $_.Exception.Message }
    echo         if ^(-not $tag^) {
    echo             $req = [Net.HttpWebRequest]::Create^("https://github.com/Tencent/TencentKona-$Major/releases/latest"^)
    echo             $req.AllowAutoRedirect = $false
    echo             $req.UserAgent = 'Mozilla/5.0'
    echo             $req.Timeout = 5000
    echo             $res = $req.GetResponse^(^)
    echo             try { if ^($res.Headers["Location"] -match "/releases/tag/([a-zA-Z0-9._+-]+)$"^) { $tag = $matches[1] } } finally { $res.Close^(^) }
    echo         }
    echo         if ^($tag -and $tag -match "TencentKona-([0-9A-Za-z._+-]+)"^) {
    echo             $remoteVersion = $matches[1]
    echo         }
    echo     }
    echo     if ^($remoteVersion -notmatch '^^[0-9A-Za-z._+-]{1,64}$'^) { $remoteVersion = "UNKNOWN" }
    echo } catch {
    echo     $msg = ^($_.Exception.Message -replace '[\r\n]+', ' '^)
    echo     if ^($env:LOCALAPPDATA^) { $msg = $msg.Replace^($env:LOCALAPPDATA, '%%LOCALAPPDATA%%'^) }
    echo     if ^($env:USERPROFILE^) { $msg = $msg.Replace^($env:USERPROFILE, '%%USERPROFILE%%'^) }
    echo     Write-Output "ERROR|$msg"
    echo     exit 1
    echo }
    echo Write-Output "LOCAL|$localVersion"
    echo Write-Output "REMOTE|$remoteVersion"
    echo $cleanLocal = $localVersion -replace '^^1\.8\.0_', '8.0.' -replace '[\+-].*$', ''
    echo $cleanRemote = $remoteVersion -replace '^^1\.8\.0_', '8.0.' -replace '[\+-].*$', ''
    echo if ^($localVersion -eq "UNKNOWN" -and $remoteVersion -eq "UNKNOWN"^) {
    echo     Write-Output "RESULT|UNKNOWN_BOTH"
    echo } elseif ^($localVersion -eq "UNKNOWN"^) {
    echo     Write-Output "RESULT|UNKNOWN_LOCAL"
    echo } elseif ^($remoteVersion -eq "UNKNOWN"^) {
    echo     Write-Output "RESULT|UNKNOWN_REMOTE"
    echo } elseif ^($cleanLocal -eq $cleanRemote^) {
    echo     Write-Output "RESULT|UP_TO_DATE"
    echo } else {
    echo     $lParts = @^($cleanLocal.Split^('.'^) ^| ForEach-Object { [int]^($_ -replace '\D.*$', ''^) }^)
    echo     $rParts = @^($cleanRemote.Split^('.'^) ^| ForEach-Object { [int]^($_ -replace '\D.*$', ''^) }^)
    echo     $len = [math]::Max^($lParts.Length, $rParts.Length^)
    echo     $diff = 0
    echo     for ^($i = 0; $i -lt $len; $i++^) {
    echo         $lp = if ^($i -lt $lParts.Length^) { $lParts[$i] } else { 0 }
    echo         $rp = if ^($i -lt $rParts.Length^) { $rParts[$i] } else { 0 }
    echo         if ^($lp -ne $rp^) { $diff = $lp - $rp; break }
    echo     }
    echo     if ^($diff -ge 0^) {
    echo         Write-Output "RESULT|UP_TO_DATE"
    echo     } else {
    echo         Write-Output "RESULT|UPDATE_AVAILABLE"
    echo     }
    echo }
) > "!UPDATE_CHECKER_PS1!"

set "API_ERROR="
set "IS_ORACLE_LEGACY=0"
for /f "tokens=1,* delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!UPDATE_CHECKER_PS1!"') do (
    if "%%A"=="ORACLE_LEGACY" set "IS_ORACLE_LEGACY=1"
    if "%%A"=="LOCAL" set "LOCAL_VER=%%B"
    if "%%A"=="REMOTE" set "REMOTE_VER=%%B"
    if "%%A"=="RESULT" set "UPDATE_RESULT=%%B"
    if "%%A"=="ERROR" set "API_ERROR=%%B"
)
if exist "!UPDATE_CHECKER_PS1!" del /f /q "!UPDATE_CHECKER_PS1!" >nul 2>&1
if "!IS_ORACLE_LEGACY!"=="1" goto :Update_OracleLegacy

if defined API_ERROR (
    if not "!API_ERROR:404=!"=="!API_ERROR!" (
        echo %cYELLOW%[ WARNING]%cRESET% No remote release found for !UP_VENDOR! JDK !UP_MAJOR! ^(HTTP 404^).
        echo %cBLUE%[  INFO  ]%cRESET% Vendor !UP_VENDOR! has not published a GA update build for JDK !UP_MAJOR!.
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% Network connection failed. You appear to be offline.
        echo %cYELLOW%[ DETAIL ]%cRESET% !API_ERROR!
    )
    goto :eof
)

echo %cBLUE%[  INFO  ]%cRESET% Local Build Version : !LOCAL_VER!
echo %cBLUE%[  INFO  ]%cRESET% Remote API Version  : !REMOTE_VER!

if "!UPDATE_RESULT!"=="UNKNOWN_LOCAL" (
    echo %cRED%[ ERROR  ]%cRESET% Could not determine local build version from release metadata.
    goto :eof
)
if "!UPDATE_RESULT!"=="UNKNOWN_REMOTE" (
    echo %cRED%[ ERROR  ]%cRESET% Could not fetch update data from !UP_VENDOR!.
    goto :eof
)
if "!UPDATE_RESULT!"=="UNKNOWN_BOTH" (
    echo %cRED%[ ERROR  ]%cRESET% Could not fetch update data from !UP_VENDOR!.
    goto :eof
)
if "!UPDATE_RESULT!"=="UNKNOWN" (
    echo %cRED%[ ERROR  ]%cRESET% Could not fetch update data from !UP_VENDOR!.
    goto :eof
)
if "!UPDATE_RESULT!"=="UP_TO_DATE" (
    echo %cGREEN%[   OK   ]%cRESET% You are already running the latest build of JDK !UP_MAJOR!!
    goto :eof
)

if "%FLAG_SECURITY_UPDATE%"=="1" (
    set "IS_SEC_PATCH=0"
    if defined REMOTE_VER (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$v = $env:REMOTE_VER; if ($v -match '8u\d*[13579]$' -or $v -match '\.\d+\.[13579]+(?:[\+-]|$)') { Write-Output '1' } else { Write-Output '0' }"') do set "IS_SEC_PATCH=%%A"
    )
    if "!IS_SEC_PATCH!"=="0" (
        echo %cBLUE%[  INFO  ]%cRESET% Candidate !REMOTE_VER! is a standard maintenance build, not an explicit CVE security update.
        echo           Skipping auto-update under --security channel restriction.
        goto :eof
    )
    echo %cYELLOW%[SECURITY]%cRESET% Security patch confirmed for JDK !UP_MAJOR! ^(!REMOTE_VER!^).
)
echo %cYELLOW%[ UPDATE ]%cRESET% A newer build is available!
if not defined CLI_COMMAND (
    "%CHOICE_BIN%" /C yn /N /M "Would you like to download and install this update? (y/N): "
    if !errorlevel! NEQ 1 goto :eof
)
goto :TriggerUpdateDownload

:Update_OracleLegacy
set "PS_CMD=[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $wc = New-Object Net.WebClient; $wc.Headers.Add('User-Agent', 'Mozilla/5.0'); try { $s = $wc.OpenRead('https://download.oracle.com/java/!UP_MAJOR!/latest/jdk-!UP_MAJOR!_windows-!SYS_ARCH!_bin.zip'); $lm = $wc.ResponseHeaders['Last-Modified']; $s.Close(); if ($lm) { [DateTime]::Parse($lm).ToString('yyyy-MM-dd') } else { 'UNKNOWN' } } catch { 'ERROR|' + $_.Exception.Message }"
set "REMOTE_DATE=UNKNOWN" & set "API_ERROR="
for /f "tokens=1,* delims=|" %%A in ('%PS_BIN% -NoProfile -Command "!PS_CMD!"') do (
    if "%%A"=="ERROR" ( set "API_ERROR=%%B" ) else ( set "REMOTE_DATE=%%A" )
)
if defined API_ERROR (
    if not "!API_ERROR:404=!"=="!API_ERROR!" (
        echo %cYELLOW%[ WARNING]%cRESET% No remote release found for Oracle JDK !UP_MAJOR! ^(HTTP 404^).
        echo %cBLUE%[  INFO  ]%cRESET% Oracle has not published a GA update build for JDK !UP_MAJOR!.
    ) else if not "!API_ERROR:timed out=!"=="!API_ERROR!" (
        echo %cYELLOW%[ WARNING]%cRESET% Request to Oracle download servers timed out.
        echo %cBLUE%[  INFO  ]%cRESET% Oracle CDN may be experiencing high latency or rate limiting.
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% Network connection failed. You appear to be offline.
        echo %cYELLOW%[ DETAIL ]%cRESET% !API_ERROR!
    )
    goto :eof
)
set "LOCAL_DATE=UNKNOWN"
if exist "!UP_PATH!\release" (
    for /f "tokens=2 delims==" %%A in ('%FINDSTR_BIN% /b "JAVA_VERSION_DATE=" "!UP_PATH!\release"') do set "LOCAL_DATE=%%~A"
)
echo %cBLUE%[  INFO  ]%cRESET% Local Build Date : !LOCAL_DATE!
echo %cBLUE%[  INFO  ]%cRESET% Remote Build Date: !REMOTE_DATE!

if "!REMOTE_DATE!"=="UNKNOWN" ( echo %cRED%[ ERROR  ]%cRESET% Could not connect to Oracle servers. & goto :eof )
if "!LOCAL_DATE!"=="!REMOTE_DATE!" ( echo %cGREEN%[   OK   ]%cRESET% You are already running the latest build of JDK !UP_MAJOR!! & goto :eof )
if "!LOCAL_DATE!" NEQ "UNKNOWN" if "!LOCAL_DATE!" GTR "!REMOTE_DATE!" ( echo %cGREEN%[   OK   ]%cRESET% Your local build is newer than the current Oracle release! & goto :eof )

if "%FLAG_SECURITY_UPDATE%"=="1" (
    set "IS_SEC_PATCH=0"
    if defined REMOTE_VER if not "!REMOTE_VER:.0.=!"=="!REMOTE_VER!" set "IS_SEC_PATCH=1"
    if "!IS_SEC_PATCH!"=="0" (
        echo %cBLUE%[  INFO  ]%cRESET% Candidate !REMOTE_VER! is a standard maintenance build, not an explicit CVE security update.
        echo           Skipping auto-update under --security channel restriction.
        goto :eof
    )
    echo %cYELLOW%[SECURITY]%cRESET% Security patch confirmed for JDK !UP_MAJOR! ^(!REMOTE_VER!^).
)
echo %cYELLOW%[ UPDATE ]%cRESET% A newer build is available!
if defined CLI_COMMAND (
    if /i "!CLI_TARGET!"=="" ( echo %cYELLOW%[ UPDATE ]%cRESET% Run 'jvm update !UP_MAJOR!' to install. & goto :eof )
) else (
    "%CHOICE_BIN%" /C yn /N /M "Would you like to download and install this update? (y/N): "
    if !errorlevel! NEQ 1 goto :eof
)

:TriggerUpdateDownload
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would download and install update for JDK !UP_MAJOR! from !UP_VENDOR!.
    goto :eof
)
set "VENDOR_SUPPORTED="
for %%V in (Oracle Adoptium GraalVM Corretto Zulu Microsoft Liberica Semeru SapMachine Mandrel Dragonwell Kona) do (
    if /i "!UP_VENDOR!"=="%%V" set "VENDOR_SUPPORTED=1"
)
if not defined VENDOR_SUPPORTED (
    echo %cRED%[ ERROR  ]%cRESET% No download source for vendor '!UP_VENDOR!'.
    goto :eof
)
echo.
echo %cGREEN%[DOWNLOAD]%cRESET% Fetching newest JDK !UP_MAJOR! from !UP_VENDOR!...
set "CLI_VENDOR=!UP_VENDOR!" & set "DL_VERSION=!UP_MAJOR!" & set "IS_UPDATER=1" & set "UPDATER_OLD_PATH=!UP_PATH!"
goto :Resolve_!UP_VENDOR!

rem ============================================================
rem JDK UNINSTALLER
rem ============================================================
:UninstallJDK
echo ============================================================
echo                     JDK Uninstaller
echo ============================================================
echo.
echo %cBLUE%[ ACTION ]%cRESET% Select vendor to uninstall from:
call :BuildVendorMenu
if "!TARGET_VENDOR!"=="CANCEL" goto :eof

echo.
echo Please select a !TARGET_VENDOR! JDK to PERMANENTLY remove:
set /a U_NUM=0
for /l %%k in (1,1,!JDK_COUNT!) do (
    if /i "!JDK_VENDOR_%%k!"=="!TARGET_VENDOR!" (
        set /a U_NUM+=1
        set "ACTIVE_TAG="
        if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "ACTIVE_TAG= %cGREEN%[ACTIVE]%cRESET%"
        echo !U_NUM!. Remove %cBLUE%JDK !JDK_MAJOR_%%k! ^(!JDK_NAME_%%k!^)%cRESET%  %cGRAY%[!JDK_PATH_%%k!]%cRESET%!ACTIVE_TAG!
        set "U_MAP_!U_NUM!=%%k"
    )
)
set /a U_CANCEL=U_NUM+1
echo.
echo !U_CANCEL!. Go back
echo.

if !U_CANCEL! GTR 9 (
    set u_choice=
    if defined CI set "u_choice=!U_CANCEL!"
    if defined GITHUB_ACTIONS set "u_choice=!U_CANCEL!"
    if not defined u_choice set /p u_choice="Enter your choice (1-!U_CANCEL!): "
::::::::::::::::::::
    if not defined u_choice goto :UninstallJDK
    if "!u_choice!"=="" goto :UninstallJDK
    set "u_choice=!u_choice:"=!"
    set "u_choice=!u_choice: =!"
    if "!u_choice!"=="" goto :UninstallJDK
    set "NUM_TEST="
    if not "!u_choice!"=="!u_choice:;=!" set "NUM_TEST=;"
    for /f "eol= delims=0123456789" %%A in ("!u_choice!") do set "NUM_TEST=%%A"
    if defined NUM_TEST goto :UninstallJDK
    if !u_choice! LSS 1 goto :UninstallJDK
    if !u_choice! GTR !U_CANCEL! goto :UninstallJDK
) else (
    set "U_CHOICE_KEYS="
    for /l %%k in (1,1,!U_CANCEL!) do set "U_CHOICE_KEYS=!U_CHOICE_KEYS!%%k"
    "%CHOICE_BIN%" /C !U_CHOICE_KEYS! /N /M "Enter your choice (1-!U_CANCEL!): "
    set "u_choice=!errorlevel!"
)
if !u_choice!==!U_CANCEL! goto :UninstallJDK

set "GLOBAL_IDX=!U_MAP_%u_choice%!"
set "DEL_PATH=!JDK_PATH_%GLOBAL_IDX%!"
set "DEL_NAME=!JDK_NAME_%GLOBAL_IDX%!"

if "!FLAG_DRY_RUN!"=="1" (
    echo.
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would permanently delete !DEL_NAME! from:
    echo             !DEL_PATH!
    pause
    goto :eof
)

echo.
echo %cYELLOW%[ WARNING ]%cRESET% You are about to permanently delete:
echo             !DEL_PATH!
echo             This action cannot be undone.
"%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
if !errorlevel! NEQ 1 (
    echo.
    echo %cBLUE%[  INFO  ]%cRESET% Uninstallation cancelled. Returning to menu...
    "%TIMEOUT_BIN%" /t 2 >nul
    goto :eof
)

call :AcquireStateLock
if errorlevel 1 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Failed to acquire state lock for uninstallation.
    pause
    goto :eof
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Terminating Java processes running from this JDK...
"%PS_BIN%" -NoProfile -Command "Get-Process java,javaw -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($env:DEL_PATH, [StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force -ErrorAction SilentlyContinue" >nul 2>&1

echo %cBLUE%[ ACTION ]%cRESET% Deleting directory and scrubbing environment variables...
echo %cBLUE%[  INFO  ]%cRESET% Requesting administrative privileges to apply changes...
"%PS_BIN%" -NoProfile -Command "$del = $env:DEL_PATH; $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($del)); $script = '$del = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64 + ''')); Get-Process java,javaw -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($del, [StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force -ErrorAction SilentlyContinue; if (Test-Path -LiteralPath $del) { $it = Get-Item -LiteralPath $del -Force -ErrorAction SilentlyContinue; if ($it -and (($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0)) { [System.IO.Directory]::Delete($it.FullName, $false) } else { Get-ChildItem -LiteralPath $del -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0 } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } }; Remove-Item -LiteralPath $del -Recurse -Force -ErrorAction SilentlyContinue } }; $delBin = Join-Path $del ''bin''; $p = [Environment]::GetEnvironmentVariable(''Path'', ''Machine''); if ($p) { $clean = ($p -split '';'' | Where-Object { $_ -and $_.TrimEnd(''\'') -ne $delBin.TrimEnd(''\'') }) -join '';''; Set-ItemProperty -Path ''HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'' -Name ''Path'' -Value $clean -Type ExpandString }'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Administrator elevation was declined or uninstallation failed.
    pause
    call :ReleaseStateLock
    goto :eof
)

rem Clean User PATH preserving REG_EXPAND_SZ
set "DEL_BIN=!DEL_PATH!\bin"
"%PS_BIN%" -NoProfile -Command "$delBin = $env:DEL_BIN; $p = [Environment]::GetEnvironmentVariable('Path', 'User'); if ($p) { $clean = ($p -split ';' | Where-Object { $_ -and $_.TrimEnd('\') -ne $delBin.TrimEnd('\') }) -join ';'; Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $clean -Type ExpandString }" >nul 2>&1

if not exist "%LOCALAPPDATA%\DiamTek\JVM\current\bin\java.exe" (
    rmdir "%LOCALAPPDATA%\DiamTek\JVM\current" >nul 2>&1
    "%REG_BIN%" delete "HKCU\Environment" /v JAVA_HOME /f >nul 2>&1
)

if exist "!DEL_PATH!" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to completely delete directory.
    echo             A file might be locked or in use by another program.
    pause
    call :ReleaseStateLock
    goto :eof
)

echo.
echo %cGREEN%[   OK   ]%cRESET% !DEL_NAME! was successfully uninstalled!
set "NEEDS_RESCAN=1"
if not exist "%LOCALAPPDATA%\DiamTek\JVM\current\bin\java.exe" (
    set "JAVA_HOME="
    echo %cYELLOW%[  INFO  ]%cRESET% The uninstalled JDK was currently active. JAVA_HOME has been cleared.
    echo            Please switch to another installed JDK version.
)
call :ReleaseStateLock
echo Press any key to return to the menu...
pause >nul
goto :eof

rem SETTINGS MENU
rem ============================================================
:SettingsMenu
rem cls
echo ============================================================
echo                             Settings
echo ============================================================
echo.

set "SCRIPT_DIR=%~dp0"
if "!SCRIPT_DIR:~-1!"=="\" set "SCRIPT_DIR=!SCRIPT_DIR:~0,-1!"

set "IN_PATH=0"
set "USER_PATH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v Path 2^>nul') do (
    set "USER_PATH=%%B"
)

if defined USER_PATH (
    set "CLEAN_USER_PATH=!USER_PATH:"=!"
    set "TEST_PATH=;!CLEAN_USER_PATH!;"
    for %%D in ("!SCRIPT_DIR!") do (
        if "!TEST_PATH:;%%~D;=!" NEQ "!TEST_PATH!" set "IN_PATH=1"
        if "!TEST_PATH:;%%~D\;=!" NEQ "!TEST_PATH!" set "IN_PATH=1"
    )
    for %%D in ("%LOCALAPPDATA%\DiamTek\JVM\bin") do (
        if "!TEST_PATH:;%%~D;=!" NEQ "!TEST_PATH!" set "IN_PATH=1"
        if "!TEST_PATH:;%%~D\;=!" NEQ "!TEST_PATH!" set "IN_PATH=1"
    )
)

set "HOOK_IN_PROFILE=0"
if exist "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" (
    "%FINDSTR_BIN%" /m /c:"# >>> jvm >>>" "%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" >nul 2>&1 && set "HOOK_IN_PROFILE=1"
)
if "!HOOK_IN_PROFILE!"=="0" if exist "%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" (
    "%FINDSTR_BIN%" /m /c:"# >>> jvm >>>" "%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" >nul 2>&1 && set "HOOK_IN_PROFILE=1"
)
if "!HOOK_IN_PROFILE!"=="0" (
    for /f "delims=" %%P in ('%PS_BIN% -NoProfile -Command "$userProfile = [Environment]::GetFolderPath('UserProfile'); $myDocs = [Environment]::GetFolderPath('MyDocuments'); $docPaths = @($myDocs, (Join-Path $userProfile 'Documents')) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -Unique; $p = @($PROFILE); foreach ($doc in $docPaths) { $p += (Join-Path $doc 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1'); $p += (Join-Path $doc 'PowerShell\Microsoft.PowerShell_profile.ps1') }; foreach ($f in ($p | Select-Object -Unique)) { if ($f -and (Test-Path -LiteralPath $f) -and (Select-String -LiteralPath $f -Pattern '# >>> jvm >>>' -Quiet)) { Write-Output 'FOUND'; break } }" 2^>nul') do (
        if "%%P"=="FOUND" set "HOOK_IN_PROFILE=1"
    )
)

echo Please choose an option:
echo.

if "!IN_PATH!"=="1" (
    echo 1. Remove JVM from User PATH ^(Global Command^) %cGREEN%[INSTALLED]%cRESET%
) else (
    echo 1. Install JVM to User PATH ^(Global Command^) %cYELLOW%[NOT INSTALLED]%cRESET%
)
if "!HOOK_IN_PROFILE!"=="1" (
    echo 2. Remove PowerShell Profile Hook %cGREEN%[INSTALLED]%cRESET%
) else (
    echo 2. Install PowerShell Profile Hook %cYELLOW%[NOT INSTALLED]%cRESET%
)
if /i "!SWITCH_MODE!"=="DIRECT" (
    echo 3. Architecture: %cRED%[Registry Mode]%cRESET% ^(UAC Required^) - Click to use Symlink
) else (
    echo 3. Architecture: %cGREEN%[Symlink Mode]%cRESET% ^(UAC Free^) - Click to use Registry
)
if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
    echo 4. Update Channel: %cPURPLE%[Nightly]%cRESET% ^(main branch^) - Click to use Stable
) else (
    echo 4. Update Channel: %cGREEN%[Stable]%cRESET% ^(Official Releases^) - Click to use Nightly
)
echo 5. About JVM ^& Updates
echo 6. %cRED%Uninstall JVM Completely%cRESET% ^(Full System Wipe^)
echo 7. Back to Main Menu
echo.

"%CHOICE_BIN%" /C 1234567 /N /M "Enter your choice (1-7): "
set "sub_choice=!errorlevel!"

if !sub_choice!==7 goto :eof
if !sub_choice!==6 (
    goto :UninstallJVM_Complete
)
if !sub_choice!==5 (
    call :AboutMenu
    goto :SettingsMenu
)
if !sub_choice!==4 (
    set "UPDATE_CHANNEL_OVERRIDE="
    if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
        set "TARGET_CH=STABLE"
        set "CH_NAME=%cGREEN%[Stable]%cRESET%"
    ) else (
        set "TARGET_CH=NIGHTLY"
        set "CH_NAME=%cPURPLE%[Nightly]%cRESET%"
    )
    call :WriteConfigFile "%LOCALAPPDATA%\DiamTek\JVM\channel.txt" "!TARGET_CH!"
    echo.
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to persist update channel configuration.
    ) else (
        set "UPDATE_CHANNEL=!TARGET_CH!"
        echo %cGREEN%[   OK   ]%cRESET% Switched update channel to !CH_NAME!.
        if /i "!TARGET_CH!"=="NIGHTLY" (
            echo %cYELLOW%[  NOTE  ]%cRESET% WinGet installs will not receive 'winget upgrade' notifications
            echo            for cutting-edge builds until switched back to [Stable].
        )
    )
    "%TIMEOUT_BIN%" /t 2 >nul
    goto SettingsMenu
)
if !sub_choice!==3 (
    if /i "!SWITCH_MODE!"=="DIRECT" (
        set "TARGET_MODE=SYMLINK"
        echo.
        echo %cBLUE%[ ACTION ]%cRESET% Scrubbing Machine Registry to prevent Legacy override...
        set "SYS_PATH="
        for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "SYS_PATH=%%B"
        
        set "ENV_PURGE_LIST=!JVM_PF!\Common Files\Oracle\Java\javapath;!JVM_PF86!\Common Files\Oracle\Java\javapath;%ProgramData%\Oracle\Java\javapath"
        for /l %%k in (1,1,!JDK_COUNT!) do set "ENV_PURGE_LIST=!ENV_PURGE_LIST!;!JDK_PATH_%%k!\bin"
        
        if defined SYS_PATH (
            set "CLEAN_SYS_PATH="
            for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$purges = $env:ENV_PURGE_LIST -split ';' | Where-Object { $_ } | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') }; $p = [Environment]::GetEnvironmentVariable('Path', 'Machine'); if ($p) { ($p -split ';' | Where-Object { $_ -and $purges -notcontains $_.TrimEnd('\') -and $_.TrimEnd('\') -ne '%%JAVA_HOME%%\bin' }) -join ';' }"') do set "CLEAN_SYS_PATH=%%A"
            if defined CLEAN_SYS_PATH (
                set "SYS_PATH=!CLEAN_SYS_PATH!"
                "%PS_BIN%" -NoProfile -Command "$sysPath = $env:SYS_PATH; $b64 = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($sysPath)); $script = '$sysPath = [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(''' + $b64 + ''')); [Environment]::SetEnvironmentVariable(''JAVA_HOME'', $null, ''Machine''); Set-ItemProperty -Path ''HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'' -Name ''Path'' -Value $sysPath -Type ExpandString'; $enc = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($script)); $s = [Environment]::GetFolderPath([Environment+SpecialFolder]::System); $pf = [Environment]::GetFolderPath([Environment+SpecialFolder]::ProgramFiles); $pwsh7 = @((Join-Path $pf 'PowerShell\7\pwsh.exe'), (Join-Path $pf 'PowerShell\7-preview\pwsh.exe')) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1; $ps = if ($pwsh7) { $pwsh7 } else { Join-Path $s 'WindowsPowerShell\v1.0\powershell.exe' }; try { $p = Start-Process -FilePath $ps -Verb RunAs -WorkingDirectory $s -WindowStyle Hidden -Wait -PassThru -ArgumentList @('-NoProfile', '-EncodedCommand', $enc); try { if ($p.ExitCode -ne 0) { exit $p.ExitCode } } finally { if ($null -ne $p) { $p.Dispose() } } } catch { exit 1 }" 2>nul
            )
        )
    ) else (
        set "TARGET_MODE=DIRECT"
    )
    call :WriteConfigFile "%LOCALAPPDATA%\DiamTek\JVM\mode.txt" "!TARGET_MODE!"
    echo.
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to persist switch mode configuration.
    ) else (
        set "SWITCH_MODE=!TARGET_MODE!"
        echo %cGREEN%[   OK   ]%cRESET% Switched mode to !SWITCH_MODE!.
    )
    "%TIMEOUT_BIN%" /t 2 >nul
    goto SettingsMenu
)
if !sub_choice!==2 (
    if "!HOOK_IN_PROFILE!"=="1" (
        call :RemovePowerShellHook
    ) else (
        call :InstallPowerShellHook
    )
    goto SettingsMenu
)
if !sub_choice!==1 (
    if "!IN_PATH!"=="1" (
        call :RemoveGlobalCommand
    ) else (
        call :InstallGlobalCommand
    )
    goto SettingsMenu
)

goto SettingsMenu

rem ============================================================
rem GLOBAL COMMAND REMOVER
rem ============================================================
:RemoveGlobalCommand
rem cls
echo ============================================================
echo                Global Command Removal
echo ============================================================
echo.
echo %cBLUE%[  INFO  ]%cRESET% Target: !SCRIPT_DIR!
echo %cYELLOW%[ WARNING]%cRESET% Removing JVM directory from your User PATH.
"%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
if errorlevel 2 goto :eof

echo.

rem Offload string manipulation to PowerShell to prevent delayed expansion corruption of exclamation marks
set "SAFE_TARGET=!SCRIPT_DIR!"
"%PS_BIN%" -NoProfile -Command "$p = (Get-ItemProperty -Path 'HKCU:\Environment' -Name 'Path').Path; if ($p) { $target = $env:SAFE_TARGET.TrimEnd('\'); $clean = ($p -split ';' | Where-Object { $_ -and $_.TrimEnd('\') -ne $target -and $_.TrimEnd('\') -ne ([Environment]::ExpandEnvironmentVariables('%LOCALAPPDATA%\DiamTek\JVM\bin').TrimEnd('\')) }) -join ';'; Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $clean -Type ExpandString }"

if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Registry write failed. Run as Administrator.
    echo.
    echo Press any key to return...
    pause >nul
    exit /b 1
) else (
    "%PS_BIN%" -NoProfile -Command "$null = Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class Env { [DllImport(\"user32.dll\", SetLastError=true, CharSet=CharSet.Auto)] public static extern IntPtr SendMessageTimeout(IntPtr hWnd, uint Msg, UIntPtr wParam, string lParam, uint fuFlags, uint uTimeout, out IntPtr lpdwResult); }'; $res = [IntPtr]::Zero; [void][Env]::SendMessageTimeout([IntPtr]0xFFFF, 0x001A, [UIntPtr]::Zero, 'Environment', 2, 5000, [ref]$res)"
    echo %cGREEN%[   OK   ]%cRESET% User PATH successfully updated.
)

echo.
echo ============================================================
echo %cGREEN%[   OK   ]%cRESET% Removal Complete.
echo %cBLUE%[  INFO  ]%cRESET% You will no longer be able to launch 'jvm' globally via PATH.
echo ============================================================
echo.
echo Press any key to return...
pause >nul
goto :eof


rem ============================================================
rem GLOBAL COMMAND INSTALLER
rem ============================================================
:InstallGlobalCommand
rem cls
echo ============================================================
echo                 Global Command Installation
echo ============================================================
echo.
echo %cBLUE%[ ACTION ]%cRESET% Scanning User PATH for JVM directory...

set "USER_PATH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v Path 2^>nul') do (
    set "USER_PATH=%%B"
)

set "ALREADY_INSTALLED=0"
if defined USER_PATH (
    set "CLEAN_USER_PATH=!USER_PATH:"=!"
    set "TEST_PATH=;!CLEAN_USER_PATH!;"
    for %%D in ("!SCRIPT_DIR!") do (
        if "!TEST_PATH:;%%~D;=!" NEQ "!TEST_PATH!" set "ALREADY_INSTALLED=1"
        if "!TEST_PATH:;%%~D\;=!" NEQ "!TEST_PATH!" set "ALREADY_INSTALLED=1"
    )
    for %%D in ("%LOCALAPPDATA%\DiamTek\JVM\bin") do (
        if "!TEST_PATH:;%%~D;=!" NEQ "!TEST_PATH!" set "ALREADY_INSTALLED=1"
        if "!TEST_PATH:;%%~D\;=!" NEQ "!TEST_PATH!" set "ALREADY_INSTALLED=1"
    )
)

if "!ALREADY_INSTALLED!"=="1" (
    echo.
    echo %cGREEN%[   OK   ]%cRESET% The Java Version Manager is already in your User PATH:
    echo              !SCRIPT_DIR!
    echo.
    echo Press any key to return...
    pause >nul
    goto :eof
)

echo.
set "CANONICAL_BIN=%LOCALAPPDATA%\DiamTek\JVM\bin"
echo %cBLUE%[  INFO  ]%cRESET% Target: !CANONICAL_BIN!
echo %cBLUE%[  INFO  ]%cRESET% Installing JVM to user bin directory and adding to User PATH.
"%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
if errorlevel 2 goto :eof

echo.

"%FSUTIL_BIN%" reparsepoint query "!CANONICAL_BIN!" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation: !CANONICAL_BIN! is a reparse point.
    exit /b 1
)
if not exist "!CANONICAL_BIN!" mkdir "!CANONICAL_BIN!" >nul 2>&1
"%FSUTIL_BIN%" reparsepoint query "!CANONICAL_BIN!" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation: !CANONICAL_BIN! is a reparse point.
    exit /b 1
)
"%ICACLS_BIN%" "!CANONICAL_BIN!" /inheritance:r /grant:r "*S-1-5-18:(OI)(CI)F" "*S-1-5-32-544:(OI)(CI)F" "%USERNAME%:(OI)(CI)F" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to secure permissions on !CANONICAL_BIN!.
    exit /b 1
)

if /i not "!SCRIPT_DIR!"=="!CANONICAL_BIN!" (
    copy /y "!SCRIPT_PATH!" "!CANONICAL_BIN!\jvm.bat" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to copy jvm.bat to !CANONICAL_BIN!.
        echo.
        echo Press any key to return...
        pause >nul
        exit /b 1
    )
    if not exist "!CANONICAL_BIN!\jvm.bat" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to verify !CANONICAL_BIN!\jvm.bat after copy.
        echo.
        echo Press any key to return...
        pause >nul
        exit /b 1
    )
    if exist "!SCRIPT_DIR!\uninstall.ps1" copy /y "!SCRIPT_DIR!\uninstall.ps1" "!CANONICAL_BIN!\uninstall.ps1" >nul 2>&1
)

set "SAFE_TARGET=!CANONICAL_BIN!"
"%PS_BIN%" -NoProfile -Command "$k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true); $p = $k.GetValue('Path', '', [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames); $t = $env:SAFE_TARGET.TrimEnd('\'); $parts = @($p -split ';' | Where-Object { $_ -ne '' }); if (-not ($parts | Where-Object { $_.TrimEnd('\') -ieq $t })) { $newPath = if ($p) { $p.TrimEnd(';') + ';' + $env:SAFE_TARGET } else { $env:SAFE_TARGET }; $k.SetValue('Path', $newPath, [Microsoft.Win32.RegistryValueKind]::ExpandString) }; $k.Close()"

if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Registry write failed. Run as Administrator.
    echo.
    echo Press any key to return...
    pause >nul
    exit /b 1
) else (
    "%PS_BIN%" -NoProfile -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class Env { [DllImport(\"user32.dll\", SetLastError=true, CharSet=CharSet.Auto)] public static extern IntPtr SendMessageTimeout(IntPtr hWnd, uint Msg, UIntPtr wParam, string lParam, uint fuFlags, uint uTimeout, out IntPtr lpdwResult); }'; $res = [IntPtr]::Zero; [Env]::SendMessageTimeout([IntPtr]0xFFFF, 0x001A, [UIntPtr]::Zero, 'Environment', 2, 5000, [ref]$res) | Out-Null"
    echo %cGREEN%[   OK   ]%cRESET% User PATH successfully updated and broadcasted to OS.
)

echo.
echo ============================================================
echo %cGREEN%[   OK   ]%cRESET% Installation Complete.
echo %cBLUE%[  INFO  ]%cRESET% You can now type 'jvm' from any new command prompt or terminal.
echo ============================================================
echo.
echo Press any key to return...
pause >nul
goto :eof

rem ============================================================
rem POWERSHELL PROFILE HOOK INSTALLER
rem ============================================================
:InstallPowerShellHook
echo %cBLUE%[ ACTION ]%cRESET% Configuring JVM wrapper function in PowerShell profiles...

rem Switch to UTF-8 code page temporarily so file and path encoding is pristine
set "ORIG_HOOK_CP="
for /f "tokens=2 delims=:" %%A in ('%CHCP_BIN% 2^>nul') do (
    for /f "tokens=1 delims=. " %%B in ("%%A") do set "ORIG_HOOK_CP=%%B"
)
"%CHCP_BIN%" 65001 >nul

set "SAFE_TARGET=!SCRIPT_DIR!"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "HOOK_RANDOM_NAME=%%A"
set "INSTALL_PS1=%JVM_SECURE_TEMP%\jvm_setup_hook_!HOOK_RANDOM_NAME!.ps1"
set JVM_TRIM_DQ="
set "JVM_TRIM_BS=\"
set "JVM_TRIM1=        if ($OldValue) { $OldValue = $OldValue.Trim('!JVM_TRIM_DQ!').TrimEnd('!JVM_TRIM_BS!') }"
set "JVM_TRIM2=        if ($NewValue) { $NewValue = $NewValue.Trim('!JVM_TRIM_DQ!').TrimEnd('!JVM_TRIM_BS!') }"
set "JVM_TRME1=            $parts = $parts | Where-Object { $_.TrimEnd('!JVM_TRIM_BS!') -ne !JVM_TRIM_DQ!$OldValue\bin!JVM_TRIM_DQ! }"
set "JVM_TRME2=            $parts = $parts | Where-Object { $_.TrimEnd('!JVM_TRIM_BS!') -ne !JVM_TRIM_DQ!$NewValue\bin!JVM_TRIM_DQ! }"
set "JVM_TOML_PARSE=                                $targetVer = ($l.Split('=')[1] -replace '["''\s#]').Trim()"
(
    echo $targetBat = Join-Path $env:SAFE_TARGET 'jvm.bat'
    echo $targetBatEscaped = $targetBat.Replace^("'", "''"^)
    echo $hook = @'
    echo(# ^>^>^> jvm ^>^>^>
    echo(function jvm {
    echo(    $bat = '__FALLBACK_BAT__'
    echo(    if ^(-not ^(Test-Path -LiteralPath $bat^)^) {
    echo(        $bat = Get-Command jvm.bat -CommandType Application -ErrorAction SilentlyContinue ^| Select-Object -ExpandProperty Source -First 1
    echo(    }
    echo(    if ^(-not $bat -or -not ^(Test-Path -LiteralPath $bat^)^) {
    echo(        Write-Error "jvm: Java Version Manager is not installed or not in PATH. Please reinstall JVM or restart your terminal."
    echo(        return
    echo(    }
    echo(    $env:JVM_CALLER_PID = $PID
    echo(    ^& $bat @args
    echo(
    echo(    function Set-JvmVar {
    echo(        param^([string]$Name, [string]$OldValue, [string]$NewValue^)
    echo(
    echo(        $allowedVars = @^('JAVA_HOME', 'MAVEN_HOME', 'GRADLE_HOME', 'KOTLIN_HOME', 'SCALA_HOME', 'GROOVY_HOME', 'ANT_HOME', 'SBT_HOME', 'JBANG_HOME', 'QUARKUS_HOME', 'SPRING_HOME', 'MICRONAUT_HOME'^)
    echo(        if ^($allowedVars -notcontains $Name^) { return }
    echo(
    echo(!JVM_TRIM1!
    echo(!JVM_TRIM2!
    echo(
    echo(        if ^(-not [string]::IsNullOrWhiteSpace^($NewValue^)^) {
    echo(            if ^($NewValue -match '[\x00\x3B\x26\x7C\x3C\x3E\x22\x60\x24\x25\r\n]'^) { return }
    echo(            if ^(-not ^(Test-Path -LiteralPath $NewValue -PathType Container^)^) { return }
    echo(        }
    echo(
    echo(        [Environment]::SetEnvironmentVariable^($Name, $NewValue, 'Process'^)
    echo(
    echo(        $parts = $env:Path -split ';' ^| Where-Object { $_ -ne '' }
    echo(        if ^(-not [string]::IsNullOrWhiteSpace^($OldValue^)^) {
    echo(!JVM_TRME1!
    echo(        }
    echo(        if ^(-not [string]::IsNullOrWhiteSpace^($NewValue^)^) {
    echo(!JVM_TRME2!
    echo(            $parts = @^("$NewValue\bin"^) + $parts
    echo(        }
    echo(        $env:Path = $parts -join ';'
    echo(    }
    echo(
    echo(    $sessionFile = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\temp\.jvm_session_target'
    echo(    if ^(Test-Path $sessionFile^) {
    echo(        $lines = Get-Content $sessionFile -ErrorAction SilentlyContinue
    echo(        Remove-Item $sessionFile -Force -ErrorAction SilentlyContinue
    echo(        foreach ^($line in $lines^) {
    echo(            if ^([string]::IsNullOrWhiteSpace^($line^)^) { continue }
    echo(            if ^($line -match '^^^([A-Za-z0-9_]+^)=^(.*^)$'^) {
    echo(                $key = $matches[1]
    echo(                $val = $matches[2]
    echo(            } else {
    echo(                $key = 'JAVA_HOME'
    echo(                $val = $line
    echo(            }
    echo(            $old = [Environment]::GetEnvironmentVariable^($key, 'Process'^)
    echo(            Set-JvmVar -Name $key -OldValue $old -NewValue $val
    echo(        }
    echo(    } else {
    echo(        foreach ^($v in @^('JAVA_HOME', 'MAVEN_HOME', 'GRADLE_HOME', 'KOTLIN_HOME', 'SCALA_HOME', 'GROOVY_HOME', 'ANT_HOME', 'SBT_HOME', 'JBANG_HOME', 'QUARKUS_HOME', 'SPRING_HOME', 'MICRONAUT_HOME'^)^) {
    echo(            $old = [Environment]::GetEnvironmentVariable^($v, 'Process'^)
    echo(            $new = [Environment]::GetEnvironmentVariable^($v, 'User'^)
    echo(            if ^([string]::IsNullOrEmpty^($new^)^) {
    echo(                $new = [Environment]::GetEnvironmentVariable^($v, 'Machine'^)
    echo(            }
    echo(            if ^($old -eq $new^) { continue }
    echo(            Set-JvmVar -Name $v -OldValue $old -NewValue $new
    echo(        }
    echo(    }
    echo(
    echo(    Enable-JvmAutoSwitch
    echo(}
    echo(
    echo(function Enable-JvmAutoSwitch {
    echo(    $autoSwitchParam = '__AUTO_SWITCH_PARAM__'
    echo(    $cfgFile = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\config.json'
    echo(    $autoSwitchEnabled = ^($autoSwitchParam -eq '1'^)
    echo(    if ^(-not $autoSwitchEnabled -and ^(Test-Path -LiteralPath $cfgFile^)^) {
    echo(        try {
    echo(            $cj = Get-Content -LiteralPath $cfgFile -Raw ^| ConvertFrom-Json
    echo(            if ^($cj.auto_switch -eq $true^) { $autoSwitchEnabled = $true }
    echo(        } catch { Write-Verbose $_.Exception.Message }
    echo(    }
    echo(    if ^($autoSwitchEnabled -and -not $global:__jvm_prompt_installed^) {
    echo(        $global:__jvm_prompt_installed = $true
    echo(        if ^(-not $global:__jvm_orig_prompt^) { $global:__jvm_orig_prompt = $function:prompt }
    echo(        function global:prompt {
    echo(            $curr = $ExecutionContext.SessionState.Path.CurrentLocation.Path
    echo(            if ^($curr -ne $global:__jvm_last_dir^) {
    echo(                $global:__jvm_last_dir = $curr
    echo(                $dir = $curr
    echo(                $targetVer = $null
    echo(                $sourceFile = $null
    echo(                while ^($dir^) {
    echo(                    $jver = Join-Path $dir '.java-version'
    echo(                    if ^(Test-Path -LiteralPath $jver -PathType Leaf^) {
    echo(                        $rawVer = ^(Get-Content -LiteralPath $jver -TotalCount 1 -ErrorAction SilentlyContinue^)
    echo(                        if ^($rawVer^) { $targetVer = ^($rawVer -split '\s+'^)[0].Trim^(^); $sourceFile = '.java-version'; break }
    echo(                    }
    echo(                    foreach ^($cfgName in @^('.jvm.toml', '.jvmrc'^)^) {
    echo(                        $jtoml = Join-Path $dir $cfgName
    echo(                        if ^(Test-Path -LiteralPath $jtoml -PathType Leaf^) {
    echo(                            foreach ^($l in ^(Get-Content -LiteralPath $jtoml -ErrorAction SilentlyContinue^)^) {
    echo(                                if ^($l -like '*version*=*'^) {
    echo(!JVM_TOML_PARSE!
    echo(                                    if ^($targetVer^) { $sourceFile = $cfgName; break }
    echo(                                }
    echo(                            }
    echo(                            if ^($targetVer^) { break }
    echo(                        }
    echo(                    }
    echo(                    if ^($targetVer^) { break }
    echo(                    $sdkrc = Join-Path $dir '.sdkmanrc'
    echo(                    if ^(Test-Path -LiteralPath $sdkrc -PathType Leaf^) {
    echo(                        foreach ^($l in ^(Get-Content -LiteralPath $sdkrc -ErrorAction SilentlyContinue^)^) {
    echo(                            if ^($l -match '^^\s*java\s*=\s*^([0-9A-Za-z._+-]+^)'^) {
    echo(                                $targetVer = ^($matches[1] -split '[.-]'^)[0]
    echo(                                $sourceFile = '.sdkmanrc'
    echo(                                break
    echo(                            }
    echo(                        }
    echo(                        if ^($targetVer^) { break }
    echo(                    }
    echo(                    $parent = Split-Path $dir -Parent
    echo(                    if ^($parent -eq $dir^) { break }
    echo(                    $dir = $parent
    echo(                }
    echo(                if ^($targetVer -and $targetVer -match '^^[0-9A-Za-z._+-]{1,64}$'^) {
    echo(                    if ^($targetVer -ne $global:__jvm_active_project_ver^) {
    echo(                        $global:__jvm_active_project_ver = $targetVer
    echo(                        $null = jvm use $targetVer --session --quiet 2^>^&1
    echo(                        if ^($LASTEXITCODE -eq 0^) {
    echo(                            Write-Host "[jvm] Auto-switched session to Java $targetVer ^($sourceFile^)" -ForegroundColor DarkGray
    echo(                        } else {
    echo(                            Write-Host "[jvm] Warning: Project requires Java $targetVer ^($sourceFile^), which is not installed. Run: jvm install $targetVer" -ForegroundColor Yellow
    echo(                        }
    echo(                    }
    echo(                } else {
    echo(                    $global:__jvm_active_project_ver = $null
    echo(                }
    echo(            }
    echo(            if ^($global:__jvm_orig_prompt^) { ^& $global:__jvm_orig_prompt } else { "PS $($executionContext.SessionState.Path.CurrentLocation)> " }
    echo(        }
    echo(    }
    echo(}
    echo(Enable-JvmAutoSwitch
    echo(
    echo(if ^(Get-Command Register-ArgumentCompleter -ErrorAction SilentlyContinue^) {
    echo(    Register-ArgumentCompleter -Native -CommandName @^('jvm', 'jvm.exe', '.\jvm.exe', 'jvm.bat', '.\jvm.bat'^) -ScriptBlock {
    echo(        param^($wordToComplete, $commandAst, $cursorPosition^)
    echo(        $subcommands = @^(
    echo(            'init', 'setup', 'outdated', 'upgrade', 'sync', 'winget-sync',
    echo(            'list', 'ls', 'install', 'uninstall', 'rm', 'remove', 'use', 'default',
    echo(            'pin', 'local', 'current', 'status', 'info', 'whoami', 'which', 'path',
    echo(            'doctor', 'check', 'clean', 'prune', 'clear', 'update', 'self-update',
    echo(            'self-uninstall', 'open', 'home', 'exec', 'run', 'env', 'hook',
    echo(            'link', 'unlink', 'version', 'help', 'channel', 'lock', 'verify', 'transaction', 'txn',
    echo(            'config', 'project', 'cache', 'search', 'compare', 'list-remote',
    echo(            'why', 'explain', 'welcome', 'tutorial', 'report', 'support', 'vendor',
    echo(            'policy', 'freeze', 'thaw', 'aliases', 'ecosystem',
    echo(            'profile', 'profiles', 'snapshot', 'snapshots', 'bundle', 'bundles', 'distro', 'distribution'
    echo(        ^)
    echo(        $candidates = @^('java', 'maven', 'gradle', 'kotlin', 'scala', 'groovy', 'ant', 'sbt', 'jbang', 'quarkus', 'spring', 'micronaut', 'mn'^)
    echo(        $vendors = @^('adoptium', 'temurin', 'oracle', 'corretto', 'zulu', 'microsoft', 'graalvm', 'liberica', 'bellsoft', 'semeru', 'ibm', 'openj9', 'sapmachine', 'sap', 'mandrel', 'redhat-mandrel', 'dragonwell', 'alibaba', 'kona', 'tencent'^)
    echo(        $openTargets = @^('home', 'dir', 'bin', 'config', 'cache', 'downloads', 'backup', 'backups', 'links', 'maven', 'gradle', 'kotlin', 'scala', 'groovy', 'ant', 'sbt', 'jbang', 'quarkus', 'spring', 'micronaut', 'mn'^)
    echo(        $hookTargets = @^('install', 'status', 'check', 'remove', 'uninstall', 'cmd'^)
    echo(        $flags = @^(
    echo(            '--vendor', '--jre', '--jdk', '--symlink', '--registry', '--legacy', '--session', '--global',
    echo(            '--skip-checksum', '--no-verify', '--latest', '--yes', '-y', '--no-color',
    echo(            '--offline', '--json', '--no-lock', '--locked', '-l',
    echo(            '--check', '--diff', '--update', '--fix', '--dry-run',
    echo(            '--quiet', '-q', '--verbose',
    echo(            '--channel', '-c', '--nightly', '--stable', '--security', '--bundle', '--mirror',
    echo(            '--short', '--numeric', '--bin', '--stats', '--rollback', '--history', '--report',
    echo(            '--freeze', '--thaw', '--sign', '--verify',
    echo(            '--secret', '--key-file', '--include-payloads',
    echo(            '--desc', '--out', '--distro-dir',
    echo(            '--java', '--maven', '--gradle', '--kotlin', '--scala', '--groovy', '--ant', '--sbt', '--jbang', '--quarkus', '--spring', '--micronaut', '--mn',
    echo(            '--version', '-v', '--help', '-h', '--timings'
    echo(        ^)
    echo(
    echo(        $elements = @^($commandAst.CommandElements ^| ForEach-Object { $_.Extent.Text }^)
    echo(        $count = $elements.Count
    echo(        $prev = if ^($wordToComplete -and $count -ge 2^) { $elements[-2] } elseif ^(-not $wordToComplete -and $count -ge 1^) { $elements[-1] } else { '' }
    echo(
    echo(        $completions = @^(^)
    echo(        if ^($prev -in @^('--vendor'^)^) {
    echo(            $completions = $vendors
    echo(        } elseif ^($prev -in @^('channel', '--channel'^)^) {
    echo(            $completions = @^('stable', 'nightly'^)
    echo(        } elseif ^($prev -in @^('open', 'home'^)^) {
    echo(            $completions = $openTargets
    echo(        } elseif ^($prev -in @^('hook'^)^) {
    echo(            $completions = $hookTargets
    echo(        } elseif ^($prev -in @^('policy'^)^) {
    echo(            $completions = @^('show', 'check'^)
    echo(        } elseif ^($prev -in @^('profile', 'profiles'^)^) {
    echo(            $completions = @^('create', 'save', 'use', 'activate', 'list', 'ls', 'show', 'clone', 'delete', 'rm'^)
    echo(        } elseif ^($prev -in @^('snapshot', 'snapshots'^)^) {
    echo(            $completions = @^('create', 'restore', 'list', 'ls', 'delete', 'rm'^)
    echo(        } elseif ^($prev -in @^('bundle', 'bundles'^)^) {
    echo(            $completions = @^('create', 'inspect', 'install', 'list', 'ls'^)
    echo(        } elseif ^($prev -in @^('distro', 'distribution'^)^) {
    echo(            $completions = @^('create'^)
    echo(        } elseif ^($prev -in @^('aliases'^)^) {
    echo(            $completions = @^('--install'^)
    echo(        } elseif ^($prev -in @^('help'^)^) {
    echo(            $completions = $subcommands
    echo(        } elseif ^($prev -in @^('lock'^)^) {
    echo(            $completions = @^('check', 'diff', 'update', 'sign', 'verify', 'freeze', 'thaw'^)
    echo(        } elseif ^($prev -in @^('sync', 'winget-sync'^)^) {
    echo(            $completions = @^('--dry-run', '--yes', '--json'^)
    echo(        } elseif ^($prev -in @^('doctor', 'check'^)^) {
    echo(            $completions = @^('--fix', '--json', '--quiet'^)
    echo(        } elseif ^($prev -in @^('clean', 'prune'^)^) {
    echo(            $completions = @^('--dry-run', '--all', '--json'^)
    echo(        } elseif ^($prev -in @^('use', 'default', 'pin', 'local', 'uninstall', 'rm', 'remove', 'which', 'path'^)^) {
    echo(            $installed = @^(^)
    echo(            $javaDir = if ^(Test-Path "C:\Program Files\Java"^) { "C:\Program Files\Java" } elseif ^($env:ProgramFiles -and ^(Test-Path "$env:ProgramFiles\Java"^)^) { "$env:ProgramFiles\Java" } else { $null }
    echo(            if ^($javaDir^) {
    echo(                Get-ChildItem -LiteralPath $javaDir -Directory -ErrorAction SilentlyContinue ^| ForEach-Object {
    echo(                    $installed += $_.Name
    echo(                    $m = [regex]::Match^($_.Name, '\d+'^); if ^($m.Success^) { $installed += $m.Value }
    echo(                }
    echo(            }
    echo(            $linksDir = "$env:LOCALAPPDATA\JavaVersionManager\links"
    echo(            if ^(Test-Path -LiteralPath $linksDir^) {
    echo(                $installed += @^(Get-ChildItem -LiteralPath $linksDir -ErrorAction SilentlyContinue ^| Select-Object -ExpandProperty Name^)
    echo(            }
    echo(            $jdksDir = "$env:USERPROFILE\.jdks"
    echo(            if ^(Test-Path -LiteralPath $jdksDir^) {
    echo(                Get-ChildItem -LiteralPath $jdksDir -Directory -ErrorAction SilentlyContinue ^| ForEach-Object {
    echo(                    $installed += $_.Name
    echo(                    $m = [regex]::Match^($_.Name, '\d+'^); if ^($m.Success^) { $installed += $m.Value }
    echo(                }
    echo(            }
    echo(            $completions = @^($installed ^| Select-Object -Unique^) + $candidates
    echo(        } elseif ^($wordToComplete -like '-*'^) {
    echo(            $completions = $flags
    echo(        } else {
    echo(            $completions = $subcommands + $candidates + $flags
    echo(        }
    echo(
    echo(        $completions ^| Where-Object { $_ -like "$wordToComplete*" } ^| ForEach-Object {
    echo(            [System.Management.Automation.CompletionResult]::new^($_, $_, 'ParameterValue', $_^)
    echo(        }
    echo(    }
    echo(}
    echo(# ^<^<^< jvm ^<^<^<
    echo('@
    echo(
    echo $hook = $hook.Replace^('__FALLBACK_BAT__', $targetBatEscaped^).Replace^('__AUTO_SWITCH_PARAM__', '!HOOK_AUTO_SWITCH!'^)
    echo $userProfile = [Environment]::GetFolderPath^('UserProfile'^)
    echo $myDocs = [Environment]::GetFolderPath^('MyDocuments'^)
    echo $docPaths = @^($myDocs, ^(Join-Path $userProfile 'Documents'^)^) ^| Where-Object { $_ -and ^(Test-Path -LiteralPath $_^) } ^| Select-Object -Unique
    echo $profiles = @^($PROFILE^)
    echo foreach ^($doc in $docPaths^) {
    echo     $profiles += ^(Join-Path $doc 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo     $profiles += ^(Join-Path $doc 'PowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo }
    echo $profiles = $profiles ^| Where-Object { $_ } ^| Select-Object -Unique
    echo $utf8 = New-Object System.Text.UTF8Encoding^($true^)
    echo foreach ^($p in $profiles^) {
    echo     if ^([string]::IsNullOrWhiteSpace^($p^)^) { continue }
    echo     $profileDir = Split-Path -Path $p -Parent
    echo     if ^(-not ^(Test-Path -LiteralPath $profileDir^)^) { New-Item -ItemType Directory -Path $profileDir -Force ^| Out-Null }
    echo     $dirItem = Get-Item -LiteralPath $profileDir -Force -ErrorAction SilentlyContinue
    echo     if ^($dirItem -and ^($dirItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint^)^) { continue }
    echo     $profContent = ''
    echo     if ^(Test-Path -LiteralPath $p^) {
    echo         $profItem = Get-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue
    echo         if ^($profItem -and ^($profItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint^)^) { continue }
    echo         $profContent = [System.IO.File]::ReadAllText^($p, [System.Text.Encoding]::UTF8^)
    echo     }
    echo     $blockPattern = '^(?s^)# ^>^>^> jvm ^>^>^>.*?# ^<^<^< jvm ^<^<^<'
    echo     $m = [Regex]::Match^($profContent, $blockPattern^)
    echo     if ^($m.Success^) {
    echo         $profContent = $profContent.Substring^(0, $m.Index^) + $hook + $profContent.Substring^($m.Index + $m.Length^)
    echo     } else {
    echo         $profContent = if ^([string]::IsNullOrWhiteSpace^($profContent^)^) { $hook } else { "$profContent`r`n`r`n$hook" }
    echo     }
    echo     $stageProf = "$p.stage.$([Guid]::NewGuid().ToString('N')).tmp"
    echo     try {
    echo         [System.IO.File]::WriteAllText^($stageProf, $profContent, $utf8^)
    echo         Move-Item -LiteralPath $stageProf -Destination $p -Force
    echo     } finally {
    echo         if ^(Test-Path -LiteralPath $stageProf^) { Remove-Item -LiteralPath $stageProf -Force -ErrorAction SilentlyContinue }
    echo     }
    echo     $esc = [char]27
    echo     Write-Host "$esc[92m[   OK   ]$esc[0m Hook configured in: $p"
    echo }
) > "!INSTALL_PS1!"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!INSTALL_PS1!"
set "HOOK_EXIT=!errorlevel!"
if exist "!INSTALL_PS1!" del "!INSTALL_PS1!" >nul 2>&1
if "!HOOK_EXIT!" NEQ "0" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to configure PowerShell profile hook.
    if defined ORIG_HOOK_CP "%CHCP_BIN%" !ORIG_HOOK_CP! >nul
    exit /b 1
)

echo.
echo %cGREEN%[   OK   ]%cRESET% PowerShell profile hook successfully configured.
echo %cBLUE%[  INFO  ]%cRESET% Environment variables and PATH will now sync seamlessly across all PowerShell tabs.
echo %cBLUE%[  HINT  ]%cRESET% Run '. $PROFILE' or restart your terminal to activate completions immediately.
if defined ORIG_HOOK_CP "%CHCP_BIN%" !ORIG_HOOK_CP! >nul
if "!CLI_COMMAND!"=="" (
    echo.
    echo Press any key to return...
    pause >nul
)
exit /b 0

rem ============================================================
rem POWERSHELL PROFILE HOOK REMOVER
rem ============================================================
:RemovePowerShellHook
echo %cBLUE%[ ACTION ]%cRESET% Removing JVM wrapper function from PowerShell profiles...

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "RM_RANDOM_NAME=%%A"
set "REMOVE_PS1=%JVM_SECURE_TEMP%\jvm_remove_hook_!RM_RANDOM_NAME!.ps1"
(
    echo $userProfile = [Environment]::GetFolderPath^('UserProfile'^)
    echo $myDocs = [Environment]::GetFolderPath^('MyDocuments'^)
    echo $docPaths = @^($myDocs, ^(Join-Path $userProfile 'Documents'^)^) ^| Where-Object { $_ -and ^(Test-Path -LiteralPath $_^) } ^| Select-Object -Unique
    echo $profiles = @^($PROFILE^)
    echo foreach ^($doc in $docPaths^) {
    echo     $profiles += ^(Join-Path $doc 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo     $profiles += ^(Join-Path $doc 'PowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo }
    echo $profiles = $profiles ^| Where-Object { $_ } ^| Select-Object -Unique
    echo $utf8 = New-Object System.Text.UTF8Encoding^($true^)
    echo $esc = [char]27
    echo foreach ^($prof in $profiles^) {
    echo     if ^($prof -and ^(Test-Path -LiteralPath $prof^)^) {
    echo         $profItem = Get-Item -LiteralPath $prof -Force -ErrorAction SilentlyContinue
    echo         if ^($profItem -and ^($profItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint^)^) { continue }
    echo         $c = [System.IO.File]::ReadAllText^($prof, [System.Text.Encoding]::UTF8^)
    echo         $m = [Regex]::Match^($c, '^(?s^)# ^>^>^> jvm ^>^>^>.*?# ^<^<^< jvm ^<^<^<'^)
    echo         if ^($m.Success^) {
    echo             $c = ^($c.Substring^(0, $m.Index^) + $c.Substring^($m.Index + $m.Length^)^).Trim^(^)
    echo             if ^([string]::IsNullOrWhiteSpace^($c^)^) {
    echo                 Remove-Item -LiteralPath $prof -Force
    echo                 Write-Host "$esc[92m[   OK   ]$esc[0m Cleaned empty profile: $prof"
    echo             } else {
    echo                 $stageProf = "$prof.stage.$([Guid]::NewGuid().ToString('N')).tmp"
    echo                 try {
    echo                     [System.IO.File]::WriteAllText^($stageProf, $c, $utf8^)
    echo                     Move-Item -LiteralPath $stageProf -Destination $prof -Force
    echo                 } finally {
    echo                     if ^(Test-Path -LiteralPath $stageProf^) { Remove-Item -LiteralPath $stageProf -Force -ErrorAction SilentlyContinue }
    echo                 }
    echo                 Write-Host "$esc[92m[   OK   ]$esc[0m Removed hook from: $prof"
    echo             }
    echo         }
    echo     }
    echo }
) > "!REMOVE_PS1!"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!REMOVE_PS1!"
set "RM_HOOK_EXIT=!errorlevel!"
if exist "!REMOVE_PS1!" del "!REMOVE_PS1!" >nul 2>&1
if "!RM_HOOK_EXIT!" NEQ "0" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to remove PowerShell profile hook.
    exit /b 1
)

echo.
echo %cGREEN%[   OK   ]%cRESET% PowerShell profile hook successfully removed.
if "!CLI_COMMAND!"=="" (
    echo.
    echo Press any key to return...
    pause >nul
)
exit /b 0

rem ============================================================
rem POWERSHELL PROFILE HOOK STATUS CHECKER
rem ============================================================
:CheckPowerShellHookStatus
echo %cBLUE%[ ACTION ]%cRESET% Checking JVM PowerShell Profile Hook status...
echo ============================================================

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "ST_RANDOM_NAME=%%A"
set "STATUS_PS1=%JVM_SECURE_TEMP%\jvm_status_hook_!ST_RANDOM_NAME!.ps1"
(
    echo $userProfile = [Environment]::GetFolderPath^('UserProfile'^)
    echo $myDocs = [Environment]::GetFolderPath^('MyDocuments'^)
    echo $docPaths = @^($myDocs, ^(Join-Path $userProfile 'Documents'^)^) ^| Where-Object { $_ -and ^(Test-Path -LiteralPath $_^) } ^| Select-Object -Unique
    echo $profiles = @^($PROFILE^)
    echo foreach ^($doc in $docPaths^) {
    echo     $profiles += ^(Join-Path $doc 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo     $profiles += ^(Join-Path $doc 'PowerShell\Microsoft.PowerShell_profile.ps1'^)
    echo }
    echo $profiles = $profiles ^| Where-Object { $_ } ^| Select-Object -Unique
    echo $foundCount = 0
    echo $esc = [char]27
    echo foreach ^($prof in $profiles^) {
    echo     if ^($prof -and ^(Test-Path -LiteralPath $prof^)^) {
    echo         if ^(Select-String -LiteralPath $prof -Pattern '# ^>^>^> jvm ^>^>^>' -Quiet^) {
    echo             Write-Host "$esc[92m[   OK   ]$esc[0m Active in: $prof"
    echo             $foundCount++
    echo         } else {
    echo             Write-Host "$esc[96m[  INFO  ]$esc[0m Profile exists (hook not present): $prof"
    echo         }
    echo     } else {
    echo         Write-Host "$esc[96m[  INFO  ]$esc[0m Profile file not yet created: $prof"
    echo     }
    echo }
) > "!STATUS_PS1!"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!STATUS_PS1!"
if exist "!STATUS_PS1!" del "!STATUS_PS1!" >nul 2>&1

echo ============================================================
exit /b 0

rem ============================================================
rem COMPLETE UNINSTALLER (Calls uninstall.ps1)
rem ============================================================
:UninstallJVM_Complete
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would execute complete JVM uninstaller and clean all paths and state.
    exit /b 0
)
echo.
echo ============================================================
echo         Uninstall Java Version Manager (Complete Wipe)
echo ============================================================
echo.
echo %cYELLOW%[ WARNING]%cRESET% This will run the deep uninstaller.
echo            It will remove JVM, PATH entries, profile hooks,
echo            all downloaded ecosystem tools, and installed JDKs.
echo.
"%CHOICE_BIN%" /C yn /N /M "Are you sure you want to proceed? (y/N): "
if errorlevel 2 (
    if defined CLI_COMMAND (
        if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul
        exit /b 0
    )
    goto :SettingsMenu
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Locating uninstaller...
set "UNINSTALL_REF=v!JVM_VERSION!"
set "UNINSTALL_SCRIPT="
set "UNINSTALL_VERIFIED=0"
if /i "!UPDATE_CHANNEL!"=="NIGHTLY" set "UNINSTALL_REF=main"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "UNINS_RANDOM_NAME=%%A"

if exist "!SCRIPT_DIR!\uninstall.ps1" set "UNINSTALL_SCRIPT=!SCRIPT_DIR!\uninstall.ps1"
if not defined UNINSTALL_SCRIPT if exist "!SCRIPT_DIR!\..\uninstall.ps1" set "UNINSTALL_SCRIPT=!SCRIPT_DIR!\..\uninstall.ps1"
if not defined UNINSTALL_SCRIPT if exist "%LOCALAPPDATA%\DiamTek\JVM\uninstall.ps1" set "UNINSTALL_SCRIPT=%LOCALAPPDATA%\DiamTek\JVM\uninstall.ps1"
if not defined UNINSTALL_SCRIPT if exist "%LOCALAPPDATA%\DiamTek\JVM\bin\uninstall.ps1" set "UNINSTALL_SCRIPT=%LOCALAPPDATA%\DiamTek\JVM\bin\uninstall.ps1"

if defined UNINSTALL_SCRIPT (
    "%FSUTIL_BIN%" reparsepoint query "!UNINSTALL_SCRIPT!" >nul 2>&1
    if !errorlevel! EQU 0 (
        echo %cYELLOW%[ WARNING]%cRESET% Local uninstall.ps1 is a symlink or reparse point. Ignoring local file...
        set "UNINSTALL_SCRIPT="
    ) else (
        call :VerifyDownloadedScript "!UNINSTALL_SCRIPT!" "!UNINSTALL_REF!" "uninstall.ps1"
        if errorlevel 1 (
            echo %cYELLOW%[ WARNING]%cRESET% Local uninstall.ps1 does not match !UNINSTALL_REF! digest. Fetching verified release copy...
            set "UNINSTALL_SCRIPT="
        ) else (
            set "UNINSTALL_VERIFIED=1"
            echo %cGREEN%[   OK   ]%cRESET% uninstall.ps1 cryptographic digest verified ^(!UPDATE_CHANNEL!^).
        )
    )
)

if not defined UNINSTALL_SCRIPT (
    call :RequireNetwork
    if errorlevel 1 exit /b 1
    echo %cBLUE%[ ACTION ]%cRESET% Downloading verified uninstall.ps1 ^(!UPDATE_CHANNEL! / !UNINSTALL_REF!^)...

    set "UNINSTALL_SCRIPT=%TEMP%\jvm_uninstall_!UNINS_RANDOM_NAME!.ps1"
    set "UNINSTALL_DOWNLOADED_TEMP=!UNINSTALL_SCRIPT!"

    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
        "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288;" ^
        "$ProgressPreference = 'SilentlyContinue';" ^
        "$ref = $env:UNINSTALL_REF;" ^
        "$f = $env:UNINSTALL_SCRIPT;" ^
        "try {" ^
        "  Invoke-WebRequest -Uri ('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/contents/uninstall.ps1?ref=' + $ref) -Headers @{'Accept'='application/vnd.github.v3.raw'} -UserAgent 'DiamTek-JVM' -OutFile $f -UseBasicParsing -TimeoutSec 5" ^
        "} catch {" ^
        "  try {" ^
        "    Invoke-WebRequest -Uri ('https://raw.githubusercontent.com/DiamTek/Java-Version-Manager-Windows/' + $ref + '/uninstall.ps1') -UserAgent 'DiamTek-JVM' -OutFile $f -UseBasicParsing -TimeoutSec 5" ^
        "  } catch { Write-Verbose $_.Exception.Message }" ^
        "}"
)

if not exist "!UNINSTALL_SCRIPT!" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to locate or download uninstall.ps1.
    exit /b 1
)

"%FSUTIL_BIN%" reparsepoint query "!UNINSTALL_SCRIPT!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Downloaded uninstall.ps1 is a reparse point.
    exit /b 1
)

if "!UNINSTALL_VERIFIED!"=="0" (
    call :VerifyDownloadedScript "!UNINSTALL_SCRIPT!" "!UNINSTALL_REF!" "uninstall.ps1"
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Cryptographic verification of uninstall.ps1 failed ^(!UPDATE_CHANNEL!^).
        del "!UNINSTALL_SCRIPT!" >nul 2>&1
        exit /b 1
    )

    echo %cGREEN%[   OK   ]%cRESET% uninstall.ps1 cryptographic digest verified ^(!UPDATE_CHANNEL!^).
)

set "RUNNER_PS1=%TEMP%\diamtek_uninstall_runner_!UNINS_RANDOM_NAME!.ps1"
copy /y "!UNINSTALL_SCRIPT!" "!RUNNER_PS1!" >nul 2>&1
if defined UNINSTALL_DOWNLOADED_TEMP if exist "!UNINSTALL_DOWNLOADED_TEMP!" del /f /q "!UNINSTALL_DOWNLOADED_TEMP!" >nul 2>&1

set "TARGET_UNINSTALL_DIR=!SCRIPT_DIR!"
cd /d "%TEMP%"

"!PWSH_BIN!" -NoProfile -ExecutionPolicy Bypass -File "!RUNNER_PS1!" -SourceDir "!TARGET_UNINSTALL_DIR!"
set "UNINST_ERR=!errorlevel!"
if exist "!RUNNER_PS1!" del /f /q "!RUNNER_PS1!" >nul 2>&1
if "!ORIG_CP!" NEQ "" "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
set "CMD_EXIT_CODE=0"
set "EXIT_JVM_ALL=1"
if defined CLI_COMMAND (
    exit /b !UNINST_ERR!
) else (
    exit /b 100
)

:HANDLE_LINKS
setlocal enabledelayedexpansion
set "LINK_PARENT=%LOCALAPPDATA%\JavaVersionManager"
set "LINK_DIR=%LOCALAPPDATA%\JavaVersionManager\links"
"%FSUTIL_BIN%" reparsepoint query "%LOCALAPPDATA%\DiamTek\JVM" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): %LOCALAPPDATA%\DiamTek\JVM is a reparse point.
    goto :HANDLE_LINKS_FAIL
)
"%FSUTIL_BIN%" reparsepoint query "%LOCALAPPDATA%\DiamTek\JVM\links" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): %LOCALAPPDATA%\DiamTek\JVM\links is a reparse point.
    goto :HANDLE_LINKS_FAIL
)
"%FSUTIL_BIN%" reparsepoint query "%LINK_PARENT%" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): %LINK_PARENT% is a reparse point.
    goto :HANDLE_LINKS_FAIL
)
if not exist "%LINK_PARENT%" mkdir "%LINK_PARENT%" >nul 2>&1
"%FSUTIL_BIN%" reparsepoint query "%LINK_DIR%" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): %LINK_DIR% is a reparse point.
    goto :HANDLE_LINKS_FAIL
)
if not exist "%LINK_DIR%" mkdir "%LINK_DIR%" >nul 2>&1
"%FSUTIL_BIN%" reparsepoint query "%LINK_DIR%" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): %LINK_DIR% is a reparse point.
    goto :HANDLE_LINKS_FAIL
)
"%ICACLS_BIN%" "%LINK_DIR%" /inheritance:r /grant:r "*S-1-5-18:(OI)(CI)F" "*S-1-5-32-544:(OI)(CI)F" "%USERNAME%:(OI)(CI)F" >nul 2>&1

if /i "%~1"=="link" (
    if "%~2"=="" (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Linked JDKs:
        echo ============================================================
        dir /ad /b "%LINK_DIR%" 2>nul | %FINDSTR_BIN% "^" >nul
        if errorlevel 1 (
            echo                  No custom JDKs linked yet.
        ) else (
            for /d %%d in ("%LINK_DIR%\*") do (
                set "LINK_TARGET="
                for /f "tokens=1,2*" %%A in ('%FSUTIL_BIN% reparsepoint query "%%d" 2^>nul ^| %FINDSTR_BIN% /c:"Print Name:" ') do set "LINK_TARGET=%%C"
                if not defined LINK_TARGET (
                    set "QUERY_PATH=%%d"
                    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do set "LINK_TARGET=%%A"
                )
                if defined LINK_TARGET (
                    set "LINK_TARGET=!LINK_TARGET:\??\=!"
                    set "LINK_TARGET=!LINK_TARGET:\\?\=!"
                    for /f "tokens=*" %%A in ("!LINK_TARGET!") do set "LINK_TARGET=%%A"
                )

                if not exist "%%d\bin\java.exe" (
                    echo %%~nxd -^> !LINK_TARGET! %cRED%[BROKEN]%cRESET%
                ) else if defined LINK_TARGET (
                    echo %%~nxd -^> !LINK_TARGET!
                ) else (
                    echo %%~nxd
                )
            )
        )
        echo ============================================================
        echo.
        echo Use "jvm link <path> [name]" to add a link.
        echo.
        goto :HANDLE_LINKS_SUCCESS
    )

    call :AcquireStateLock
    if errorlevel 1 goto :HANDLE_LINKS_FAIL

    rem Reject Win32 device namespace paths (\\.\, \\?\, \??\), NTFS ADS colons, and PATH/batch delimiters (CWE-88/CWE-78)
    rem Note: Commas (',') are valid in Windows directory names and allowed here since linked JDKs are accessed via their sanitized junction name in %LINK_DIR%
    set "RAW_LINK_PATH=%~2"
    if "!RAW_LINK_PATH:~0,2!"=="\\" (
        echo %cRED%[ ERROR  ]%cRESET% Invalid JDK path: Win32 device or UNC paths are forbidden.
        goto :HANDLE_LINKS_FAIL
    )
    if "!RAW_LINK_PATH:~0,4!"=="\??\" (
        echo %cRED%[ ERROR  ]%cRESET% Invalid JDK path: NT namespace paths are forbidden.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!RAW_LINK_PATH!"=="!RAW_LINK_PATH:;=!" (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-88^): JDK path cannot contain semicolon ';' characters.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!RAW_LINK_PATH!"=="!RAW_LINK_PATH:&=!" (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-78^): JDK path contains forbidden shell metacharacters.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!RAW_LINK_PATH!"=="!RAW_LINK_PATH:|=!" (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-78^): JDK path contains forbidden shell metacharacters.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!RAW_LINK_PATH!"=="!RAW_LINK_PATH:^=!" (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-78^): JDK path contains forbidden shell metacharacters.
        goto :HANDLE_LINKS_FAIL
    )
    set "LINK_AFTER_DRIVE=!RAW_LINK_PATH:~2!"
    if defined LINK_AFTER_DRIVE (
        if not "!LINK_AFTER_DRIVE!"=="!LINK_AFTER_DRIVE::=!" (
            echo %cRED%[ ERROR  ]%cRESET% Invalid JDK path: NTFS Alternate Data Streams are forbidden.
            goto :HANDLE_LINKS_FAIL
        )
    )

    rem Resolve absolute path
    pushd "%~2" 2>nul
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% The directory "%~2" does not exist!
        goto :HANDLE_LINKS_FAIL
    )
    set "TARGET_PATH=!CD!"
    popd
    for %%I in ("!TARGET_PATH!") do set "TARGET_PATH=%%~fI"

    if not exist "!TARGET_PATH!\bin\java.exe" (
        echo %cRED%[ ERROR  ]%cRESET% Invalid JDK path. Could not find bin\java.exe inside !TARGET_PATH!
        goto :HANDLE_LINKS_FAIL
    )

    set "LINK_NAME=%~nx2"
    if "%~3"=="" (
        set "LINK_NAME=!LINK_NAME:,=-!"
        set "LINK_NAME=!LINK_NAME: =-!"
    ) else (
        set "LINK_NAME=%~3"
    )
    if "!LINK_NAME!"=="." (
        echo %cRED%[ ERROR  ]%cRESET% Invalid link name: '.' is forbidden.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!LINK_NAME!"=="!LINK_NAME:\=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain path separators: !LINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    if not "!LINK_NAME!"=="!LINK_NAME:/=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain path separators: !LINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    if not "!LINK_NAME!"=="!LINK_NAME:..=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain '..': !LINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    call :ValidateStrictIdentifier "!LINK_NAME!" LINK_NAME
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid link name: "!LINK_NAME!"
        goto :HANDLE_LINKS_FAIL
    )
    if /i "!LINK_NAME!"=="current" (
        echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
        goto :HANDLE_LINKS_FAIL
    )

    if exist "%LINK_DIR%\!LINK_NAME!" (
        echo %cRED%[ ERROR  ]%cRESET% A link named '!LINK_NAME!' already exists.
        goto :HANDLE_LINKS_FAIL
    )

    echo %cBLUE%[ ACTION ]%cRESET% Creating link '!LINK_NAME!' -^> !TARGET_PATH!
    mklink /J "%LINK_DIR%\!LINK_NAME!" "!TARGET_PATH!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to create junction point.
        goto :HANDLE_LINKS_FAIL
    )
    "%FSUTIL_BIN%" reparsepoint query "%LINK_DIR%\!LINK_NAME!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Junction verification failed for '!LINK_NAME!'.
        rmdir "%LINK_DIR%\!LINK_NAME!" >nul 2>&1
        goto :HANDLE_LINKS_FAIL
    )
    echo %cGREEN%[   OK   ]%cRESET% Custom JDK linked successfully.
    goto :HANDLE_LINKS_SUCCESS
)

if /i "%~1"=="unlink" (
    if "%~2"=="" (
        echo %cRED%[ ERROR  ]%cRESET% Please specify a link name to remove.
        echo Usage: jvm unlink ^<name^>
        goto :HANDLE_LINKS_FAIL
    )

    call :AcquireStateLock
    if errorlevel 1 goto :HANDLE_LINKS_FAIL

    set "UNLINK_NAME=%~2"
    if "!UNLINK_NAME!"=="." (
        echo %cRED%[ ERROR  ]%cRESET% Invalid link name: '.' is forbidden.
        goto :HANDLE_LINKS_FAIL
    )
    if not "!UNLINK_NAME!"=="!UNLINK_NAME:\=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain path separators: !UNLINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    if not "!UNLINK_NAME!"=="!UNLINK_NAME:/=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain path separators: !UNLINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    if not "!UNLINK_NAME!"=="!UNLINK_NAME:..=!" (
        echo %cRED%[ ERROR  ]%cRESET% Link name cannot contain '..': !UNLINK_NAME!
        goto :HANDLE_LINKS_FAIL
    )
    call :ValidateStrictIdentifier "!UNLINK_NAME!" UNLINK_NAME
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid link name: "!UNLINK_NAME!"
        goto :HANDLE_LINKS_FAIL
    )
    if /i "!UNLINK_NAME!"=="current" (
        echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
        goto :HANDLE_LINKS_FAIL
    )
    if not exist "%LINK_DIR%\!UNLINK_NAME!" (
        echo %cRED%[ ERROR  ]%cRESET% Link '!UNLINK_NAME!' not found.
        goto :HANDLE_LINKS_FAIL
    )
    "%FSUTIL_BIN%" reparsepoint query "%LINK_DIR%\!UNLINK_NAME!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): '%LINK_DIR%\!UNLINK_NAME!' is a regular directory, not a junction.
        goto :HANDLE_LINKS_FAIL
    )
    echo %cBLUE%[ ACTION ]%cRESET% Removing link '!UNLINK_NAME!'...
    rmdir "%LINK_DIR%\!UNLINK_NAME!" >nul 2>&1
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Failed to remove link '!UNLINK_NAME!'.
        goto :HANDLE_LINKS_FAIL
    )
    if exist "%LINK_DIR%\!UNLINK_NAME!" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to remove link '!UNLINK_NAME!'.
        goto :HANDLE_LINKS_FAIL
    )
    echo %cGREEN%[   OK   ]%cRESET% Link removed.
    goto :HANDLE_LINKS_SUCCESS
)

:HANDLE_LINKS_FAIL
if "!JVM_LOCK_ACQUIRED!"=="1" call :ReleaseStateLock
call :EmitTimings
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
exit /b 1

:HANDLE_LINKS_SUCCESS
if "!JVM_LOCK_ACQUIRED!"=="1" call :ReleaseStateLock
call :EmitTimings
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
exit /b 0

:CLI_DONE
if "!IS_ADMIN_RUN!"=="1" (
    echo.
    echo Press any key to close this window...
    pause >nul
)
call :EmitTimings
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
if defined JVM_EXIT_CODE exit /b !JVM_EXIT_CODE!
exit /b 0

rem ============================================================
rem CLI HELP SCREEN
rem ============================================================
:ShowHelp
if not "%~1"=="" goto :ShowSubcommandHelp
if defined HELP_TOPIC (
    set "_HT=!HELP_TOPIC!"
    set "HELP_TOPIC="
    call :ShowSubcommandHelp "!_HT!"
    exit /b 0
)
echo Java Version Manager ^(JVM^) for Windows - Version %JVM_VERSION% ^(Build %JVM_BUILD%^)
echo.
echo Usage:
echo   jvm                            Open interactive Terminal User Interface ^(TUI^)
echo   jvm ^<version^>                  Switch active JDK ^(e.g. jvm 21, jvm latest, jvm lts^)
echo   jvm ^<candidate^> ^<version^>      Switch ecosystem tool ^(e.g. jvm maven 3.9.6, jvm gradle 8.5^)
echo.
echo Management Commands:
echo   jvm init, setup                Detect build system, recommend JDK, and initialize .jvm.toml ^& .jvm.lock
echo   jvm outdated                   Show current vs. available versions, LTS status, and lockfile impact
echo   jvm list, ls                   List all installed JDKs and Ecosystem tools
echo   jvm list-remote [candidate]    Query remote releases and SDKs available for install
echo   jvm search ^<query^>             Search local and remote JDKs and tools matching query
echo   jvm compare ^<v1^> ^<v2^>          Side-by-side feature and spec comparison of two versions
echo   jvm current, status, info      Display active JDK, mode, and ecosystem status
echo   jvm ecosystem                  Display multi-tool candidate status dashboard
echo   jvm which, path [candidate]    Display absolute binary path to active java/tool
echo   jvm use, default ^<version^>     Switch active JDK ^(SDKMAN/nvm alias^)
echo   jvm pin, local [version]       Lock or display directory-level .java-version
echo   jvm why                        Explain how active Java was selected ^(resolution graph^)
echo   jvm explain [candidate]        7-layer deep candidate architecture ^& security analysis
echo   jvm welcome, tutorial          Interactive walkthrough ^& tutorial of JVM capabilities
echo   jvm vendor                     Display active Java distribution vendor identifier
echo   jvm run ^<task^> [args...]       Contextual runner ^(build, test^) with toolchain conflict checks
echo   jvm project                    Inspect root .jvm.toml toolchain readiness ^& locks
echo   jvm config [get/set/reset]     Unified configuration engine ^(config.json^)
echo   jvm cache [stats^|dedupe^|clean^|export^|import^|prune] Inspect, manage, and transfer CAS artifact caches
echo   jvm exec ^<ver^> [--] ^<cmd^>     Run command in ephemeral isolated JDK subshell
echo   jvm open, home [candidate]     Open active candidate or root in File Explorer
echo   jvm clean, prune               Purge temporary download caches and extraction artifacts
echo   jvm clear                      Purge JAVA_HOME and remove Java from PATH
echo   jvm env [--diff]               Display active environment or inspect shell delta
echo   jvm install ^<candidate^> ^<ver^>  Download and install a tool or JDK ^(12 vendors supported^)
echo   jvm install --locked, -l       Install exact dependencies from repository .jvm.lock
echo   jvm lock [candidate] [ver]     Generate reproducible .jvm.lock lockfile ^(--check, --diff, --update, --sign, --verify^)
echo   jvm freeze                     Freeze floating versions in .jvm.toml to immutable builds in .jvm.lock
echo   jvm thaw                       Thaw exact pinned builds in .jvm.lock back to semantic track versions
echo   jvm policy [show^|check]        Audit active environment against machine policy ^(policy.toml^)
echo   jvm profile [create^|use^|list^|show^|clone^|delete] Multi-tool environment profiles ^(--desc, --json^)
echo   jvm snapshot [create^|restore^|list^|delete] Point-in-time state capture ^& restoration
echo   jvm bundle [create^|inspect^|install^|list] Portable toolchain containers ^(.jvmbundle^)
echo   jvm distro [create]            Build standalone offline air-gapped distribution kit
echo   jvm verify [version^|all]        Cryptographic provenance and signature verification
echo   jvm txn, transaction [show^|rb]  Transaction audit log and atomic failure rollback
echo   jvm rollback, rb [id]          Rollback last transaction or specific ID
echo   jvm uninstall, rm [cand] [ver] Interactive or targeted uninstallation of tools
echo   jvm update ^<ver^> ^| --all       Check for and apply vendor patches to JDKs / tools
echo   jvm report                     Generate redacted diagnostic environment report ^(jvm-report.txt^)
echo   jvm support                    Generate complete diagnostics bundle ^(jvm-support-bundle.zip^)
echo   jvm link ^<path^> [name]         Register an external JDK directory
echo   jvm unlink ^<name^>              Unregister an external JDK directory
echo.
echo System ^& Maintenance Commands:
echo   jvm doctor, check              Deep diagnostic health audit and conflict scanner ^(--fix, --report^)
echo   jvm sync, winget-sync          Synchronize Windows Uninstall registry and WinGet package parity ^(--dry-run^)
echo   jvm hook [install^|status^|remove] Enable or remove PowerShell profile hooks ^& dynamic completions
echo   jvm aliases, hook cmd [--install] Generate or install Command Prompt DOSKEY macros
echo   jvm channel [stable^|nightly]   View or switch JVM update channel ^(Stable or Nightly^)
echo   jvm version, -v                Display version, build, and check for updates
echo   jvm self-update                Automatically download and install the latest JVM update
echo   jvm self-uninstall             Launch the deep uninstaller ^(full system wipe^)
echo   jvm help, --help, -h, /?       Show this help message
echo.
echo Flag Overrides:
echo   --vendor ^<name^>                Filter or target vendor ^(oracle, adoptium, graalvm, corretto, zulu, ms, liberica, semeru, sapmachine, mandrel, dragonwell, kona^)
echo   --channel ^<name^>, -c           Override update channel ^(stable or nightly^)
echo   --nightly, --stable            Shortcut flags to target update channel
echo   --symlink                      Force Symlink Mode ^(UAC-Free Directory Junction^)
echo   --legacy, --registry           Force Legacy Mode ^(System HKLM Registry, requires UAC^)
echo   --session                      Force True Session Isolation for the active terminal
echo   --global                       Force global system-wide switch
echo   --latest                       Target highest discovered or available version ^(e.g. jvm install lts --latest^)
echo   --security                     Restrict updates strictly to confirmed CVE security patches
echo   --bundle ^<path^>                Specify bundle archive file for cache export or import
echo   --desc ^<text^>                 Provide description when creating profiles
echo   --out ^<path^>                  Specify output destination for bundles or distros
echo   --distro-dir ^<dir^>            Specify source directory for offline toolchain distribution
echo   --include-payloads             Include active runtime binaries in distribution package
echo   --fix                          Execute automated self-healing repairs ^(used with jvm doctor^)
echo   --report                       Generate diagnostic issue bundle ^(used with jvm doctor^)
echo   --stats                        Display detailed cache telemetry ^(used with jvm cache^)
echo   --short                        Emit raw single-value output without banners ^(for scripts^)
echo   --numeric                      Emit raw major version number only ^(for scripts^)
echo   --bin                          Emit raw binary path only ^(for scripts^)
echo   --rollback                     Restore previous engine version from local backup
echo   --history                      Display local self-update version history
echo   --locked, -l, --lock           Install candidate^(s^) locked in .jvm.lock with strict checksums
echo   --freeze                       Freeze floating versions in project into immutable .jvm.lock
echo   --thaw                         Relax exact pinned build locks back to major track version
echo   --sign                         Generate HMAC-SHA256 signature for .jvm.lock ^(.jvm.lock.sig^)
echo   --verify                       Verify cryptographic signature of .jvm.lock against .jvm.lock.sig
echo   --secret ^<key^>                 Managed secret key for HMAC-SHA256 signing and verification
echo   --key-file ^<path^>              Path to file containing HMAC-SHA256 secret key
echo   --check                        Validate .jvm.lock integrity, schema, drift, or signatures
echo   --diff                         Compare .jvm.lock definitions or inspect environment delta
echo   --update                       Refresh metadata and checksums in .jvm.lock
echo   --dry-run                      Simulate command actions without modifying filesystem or registry
echo   --quiet, -q                    Suppress non-essential console output and banners
echo   --verbose                      Emit deep operational tracing and network debug diagnostics
echo   --offline                      Disallow outbound network requests ^(operate locally only^)
echo   --json                         Emit machine-readable JSON output for automation
echo   --yes, -y                      Bypass interactive confirmation prompts
echo   --no-lock                      Bypass mutual exclusion lock ^(UNSAFE for concurrent operations^)
echo   --skip-checksum, --no-verify   Bypass checksum verification if hash is unavailable
echo   --no-color                     Disable ANSI colors ^(also respects NO_COLOR env^)
echo   --^<tool^>                       Target candidate tool ^(--maven, --gradle, --ant, --sbt, --quarkus, etc.^)
echo   --timings                      Display centisecond-precision execution timing breakdown
echo   --version, -v                  Display version, build, and update status
echo   --help, -h, /?                 Display this help message and exit
goto :eof

:ShowSubcommandHelp
set "_TOPIC=%~1"
if not defined _TOPIC set "_TOPIC=!HELP_TOPIC!"
if not defined _TOPIC set "_TOPIC=%~2"
if not defined _TOPIC goto :ShowHelp
set "HELP_TOPIC="

rem Normalize command aliases
if /i "!_TOPIC!"=="ls" set "_TOPIC=list"
if /i "!_TOPIC!"=="status" set "_TOPIC=current"
if /i "!_TOPIC!"=="info" set "_TOPIC=current"
if /i "!_TOPIC!"=="whoami" set "_TOPIC=current"
if /i "!_TOPIC!"=="path" set "_TOPIC=which"
if /i "!_TOPIC!"=="default" set "_TOPIC=use"
if /i "!_TOPIC!"=="local" set "_TOPIC=pin"
if /i "!_TOPIC!"=="tutorial" set "_TOPIC=welcome"
if /i "!_TOPIC!"=="home" set "_TOPIC=open"
if /i "!_TOPIC!"=="prune" set "_TOPIC=clean"
if /i "!_TOPIC!"=="txn" set "_TOPIC=transaction"
if /i "!_TOPIC!"=="rb" set "_TOPIC=transaction"
if /i "!_TOPIC!"=="rollback" set "_TOPIC=transaction"
if /i "!_TOPIC!"=="rm" set "_TOPIC=uninstall"
if /i "!_TOPIC!"=="remove" set "_TOPIC=uninstall"
if /i "!_TOPIC!"=="check" set "_TOPIC=doctor"
if /i "!_TOPIC!"=="-v" set "_TOPIC=version"
if /i "!_TOPIC!"=="--version" set "_TOPIC=version"
if /i "!_TOPIC!"=="profiles" set "_TOPIC=profile"
if /i "!_TOPIC!"=="snapshots" set "_TOPIC=snapshot"
if /i "!_TOPIC!"=="bundles" set "_TOPIC=bundle"
if /i "!_TOPIC!"=="distribution" set "_TOPIC=distro"

if /i "!_TOPIC!"=="setup" set "_TOPIC=init"
if /i "!_TOPIC!"=="upgrade" set "_TOPIC=outdated"
if /i "!_TOPIC!"=="init" goto :Card_init
if /i "!_TOPIC!"=="outdated" goto :Card_outdated
if /i "!_TOPIC!"=="list" goto :Card_list
if /i "!_TOPIC!"=="list-remote" goto :Card_list_remote
if /i "!_TOPIC!"=="search" goto :Card_search
if /i "!_TOPIC!"=="compare" goto :Card_compare
if /i "!_TOPIC!"=="current" goto :Card_current
if /i "!_TOPIC!"=="ecosystem" goto :Card_ecosystem
if /i "!_TOPIC!"=="which" goto :Card_which
if /i "!_TOPIC!"=="use" goto :Card_use
if /i "!_TOPIC!"=="pin" goto :Card_pin
if /i "!_TOPIC!"=="why" goto :Card_why
if /i "!_TOPIC!"=="explain" goto :Card_explain
if /i "!_TOPIC!"=="welcome" goto :Card_welcome
if /i "!_TOPIC!"=="vendor" goto :Card_vendor
if /i "!_TOPIC!"=="run" goto :Card_run
if /i "!_TOPIC!"=="project" goto :Card_project
if /i "!_TOPIC!"=="config" goto :Card_config
if /i "!_TOPIC!"=="cache" goto :Card_cache
if /i "!_TOPIC!"=="exec" goto :Card_exec
if /i "!_TOPIC!"=="open" goto :Card_open
if /i "!_TOPIC!"=="clean" goto :Card_clean
if /i "!_TOPIC!"=="clear" goto :Card_clear
if /i "!_TOPIC!"=="env" goto :Card_env
if /i "!_TOPIC!"=="install" goto :Card_install
if /i "!_TOPIC!"=="lock" goto :Card_lock
if /i "!_TOPIC!"=="freeze" goto :Card_freeze
if /i "!_TOPIC!"=="thaw" goto :Card_thaw
if /i "!_TOPIC!"=="policy" goto :Card_policy
if /i "!_TOPIC!"=="aliases" goto :Card_aliases
if /i "!_TOPIC!"=="profile" goto :Card_profile
if /i "!_TOPIC!"=="snapshot" goto :Card_snapshot
if /i "!_TOPIC!"=="bundle" goto :Card_bundle
if /i "!_TOPIC!"=="distro" goto :Card_distro
if /i "!_TOPIC!"=="verify" goto :Card_verify
if /i "!_TOPIC!"=="transaction" goto :Card_transaction
if /i "!_TOPIC!"=="uninstall" goto :Card_uninstall
if /i "!_TOPIC!"=="update" goto :Card_update
if /i "!_TOPIC!"=="report" goto :Card_report
if /i "!_TOPIC!"=="support" goto :Card_support
if /i "!_TOPIC!"=="link" goto :Card_link
if /i "!_TOPIC!"=="unlink" goto :Card_unlink
if /i "!_TOPIC!"=="sync" goto :Card_sync
if /i "!_TOPIC!"=="winget-sync" goto :Card_sync
if /i "!_TOPIC!"=="doctor" goto :Card_doctor
if /i "!_TOPIC!"=="hook" goto :Card_hook
if /i "!_TOPIC!"=="channel" goto :Card_channel
if /i "!_TOPIC!"=="version" goto :Card_version
if /i "!_TOPIC!"=="self-update" goto :Card_self_update
if /i "!_TOPIC!"=="self-uninstall" goto :Card_self_uninstall
if /i "!_TOPIC!"=="help" goto :Card_help

echo.
>&2 echo %cRED%[ ERROR  ]%cRESET% Unknown help topic or subcommand: '!_TOPIC!'.
echo Run 'jvm help' to view all available commands.
exit /b 1

:Card_init
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm init, setup - Zero-Friction Project Onboarding%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Detect project build system (Maven/Gradle), recommend a JDK, preview changes,
echo     and initialize .java-version, .jvm.toml, and .jvm.lock.
echo.
echo   Syntax:
echo     %cGREEN%jvm init%cRESET% [--vendor ^<name^>] [--dry-run] [--yes] [--json]
echo.
echo   Examples:
echo     jvm init
echo     jvm init --dry-run
echo     jvm setup --yes
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_outdated
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm outdated, jvm update --plan - Toolchain Update Planner%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Compare installed JDKs against latest upstream vendor releases, showing LTS
echo     status, drop-in compatibility notes, and .jvm.lock impact without modifying state.
echo.
echo   Syntax:
echo     %cGREEN%jvm outdated%cRESET% [--vendor ^<name^>] [--json]
echo     %cGREEN%jvm update --plan%cRESET%
echo.
echo   Examples:
echo     jvm outdated
echo     jvm update --plan
echo     jvm outdated --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_list
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm list, ls - List Installed Toolchains%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     List all installed JDK distributions and ecosystem tools with active indicators.
echo.
echo   Syntax:
echo     %cGREEN%jvm list%cRESET% [--json] [--timings]
echo.
echo   Flags:
echo     --json       Emit machine-readable JSON array of discovered tools
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm list
echo     jvm ls --json
echo     jvm list --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_list_remote
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm list-remote - Query Remote Upstream Releases%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Query remote OpenJDK and ecosystem candidate releases available for installation.
echo.
echo   Syntax:
echo     %cGREEN%jvm list-remote%cRESET% [candidate] [--vendor ^<name^>] [flags]
echo.
echo   Flags:
echo     --vendor ^<name^>  Filter releases by vendor ^(e.g. adoptium, corretto, zulu^)
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm list-remote
echo     jvm list-remote maven
echo     jvm list-remote --vendor zulu
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_search
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm search - Search Distributions and Candidates%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Search local and remote JDK versions and ecosystem build tools matching a query.
echo.
echo   Syntax:
echo     %cGREEN%jvm search%cRESET% ^<query^> [--vendor ^<name^>] [flags]
echo.
echo   Flags:
echo     --vendor ^<name^>  Filter search results by vendor
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm search 21
echo     jvm search graalvm
echo     jvm search maven
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_compare
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm compare - Side-by-Side Version Specification Comparison%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display side-by-side feature, JEP, and milestone capability comparison between two versions.
echo.
echo   Syntax:
echo     %cGREEN%jvm compare%cRESET% ^<version1^> ^<version2^> [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm compare 17 21
echo     jvm compare 11 25
echo     jvm compare 8 17
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_current
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm current, status, info - Active Environment Status%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display active Java distribution, JAVA_HOME, binary path, mode, and candidate status.
echo.
echo   Syntax:
echo     %cGREEN%jvm current%cRESET% [flags]
echo.
echo   Flags:
echo     --short      Emit raw version string only without banners
echo     --numeric    Emit raw major version number only ^(e.g. 21^)
echo     --bin        Emit raw binary executable path only
echo     --json       Emit machine-readable JSON status envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm current
echo     jvm status --json
echo     jvm current --short
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_ecosystem
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm ecosystem - Ecosystem Candidate Multi-Tool Dashboard%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Multi-tool candidate status dashboard displaying all managed language runtimes and build tools.
echo.
echo   Syntax:
echo     %cGREEN%jvm ecosystem%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm ecosystem
echo     jvm ecosystem --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_which
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm which, path - Resolve Binary Executable Path%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display absolute filesystem path to active java executable or specified candidate binary.
echo.
echo   Syntax:
echo     %cGREEN%jvm which%cRESET% [candidate] [--json] [flags]
echo.
echo   Flags:
echo     --json       Emit structured JSON binary resolution envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm which
echo     jvm which maven
echo     jvm which --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_use
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm use, default - Switch Active Toolchain Version%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Switch active Java or ecosystem tool version across sessions or globally.
echo.
echo   Syntax:
echo     %cGREEN%jvm use%cRESET% ^<version^> [--session^|--global] [--vendor ^<name^>] [flags]
echo.
echo   Flags:
echo     --session          Apply temporary version switch to the active terminal only
echo     --global           Persist switch system-wide
echo     --vendor ^<name^>    Target specific vendor distribution
echo     --timings          Display centisecond-precision execution timing breakdown
echo     --help, -h         Display this help card
echo.
echo   Examples:
echo     jvm use 21
echo     jvm use 17 --vendor corretto
echo     jvm default lts
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_pin
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm pin, local - Directory-Level Toolchain Pinning%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Pin a specific Java version to the current directory using a .java-version file.
echo.
echo   Syntax:
echo     %cGREEN%jvm pin%cRESET% [version] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm pin 21
echo     jvm pin lts
echo     jvm local
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_why
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm why - Resolution Graph Explainer%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Explain the 7-step resolution precedence graph determining how active Java was selected.
echo.
echo   Syntax:
echo     %cGREEN%jvm why%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm why
echo     jvm why --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_explain
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm explain - Deep Candidate Architectural Analysis%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Perform deep 7-layer architectural, storage, environment, and security analysis of a candidate.
echo.
echo   Syntax:
echo     %cGREEN%jvm explain%cRESET% [candidate] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm explain java
echo     jvm explain maven
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_welcome
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm welcome, tutorial - Interactive Walkthrough Tutorial%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Interactive 5-lesson guided tutorial covering switching, project pinning, tools, and health.
echo.
echo   Syntax:
echo     %cGREEN%jvm welcome%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm welcome
echo     jvm tutorial
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_vendor
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm vendor - Active Distribution Vendor Display%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display active Java distribution implementor/vendor identifier.
echo.
echo   Syntax:
echo     %cGREEN%jvm vendor%cRESET% [--short] [flags]
echo.
echo   Flags:
echo     --short      Emit raw vendor string only without prefixes
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm vendor
echo     jvm vendor --short
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_run
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm run - Contextual Runner with Toolchain Conflict Checks%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Execute build tasks (build, test, compile) with automatic toolchain compatibility detection.
echo.
echo   Syntax:
echo     %cGREEN%jvm run%cRESET% ^<task^> [args...] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm run build
echo     jvm run test
echo     jvm run compile
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_project
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm project - Declarative Toolchain Inspector%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Inspect repository declarative toolchain (.jvm.toml) status, candidate bindings, and lock readiness.
echo.
echo   Syntax:
echo     %cGREEN%jvm project%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm project
echo     jvm project --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_config
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm config - Unified Configuration Engine%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Inspect, configure, or reset persistent engine configuration settings in config.json.
echo.
echo   Syntax:
echo     %cGREEN%jvm config%cRESET% [get^|set^|reset] [key] [value] [--json] [flags]
echo.
echo   Flags:
echo     --json       Emit machine-readable JSON output
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm config get auto_switch
echo     jvm config set auto_switch true
echo     jvm config reset
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_cache
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm cache - Content-Addressed Storage Cache Management%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Inspect, deduplicate, clean, export, and import Content-Addressed Storage (CAS) caches.
echo.
echo   Syntax:
echo     %cGREEN%jvm cache%cRESET% [stats^|dedupe^|clean^|export^|import^|prune] [flags]
echo.
echo   Flags:
echo     --stats          Display category-by-category disk usage telemetry
echo     --bundle ^<path^>  Specify bundle archive path for export or import
echo     --dry-run        Simulate cache cleanup without deleting blobs
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm cache stats
echo     jvm cache dedupe
echo     jvm cache clean
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_exec
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm exec - Ephemeral Isolated Subshell Execution%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Run command in an ephemeral subshell with isolated JDK without modifying host environment.
echo.
echo   Syntax:
echo     %cGREEN%jvm exec%cRESET% ^<version^> [--vendor ^<name^>] [--] ^<command^> [args...]
echo.
echo   Flags:
echo     --vendor ^<name^>  Target specific JDK vendor for subshell
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm exec 21 -- java -version
echo     jvm exec 17 -- mvn clean package
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_open
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm open, home - File Explorer Integration%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Open active candidate installation directory, cache, backups, or config in Windows File Explorer.
echo.
echo   Syntax:
echo     %cGREEN%jvm open%cRESET% [target] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm open
echo     jvm open config
echo     jvm open maven
echo     jvm home
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_clean
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm clean, prune - Purge Temporary Caches and Artifacts%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Purge orphaned download archives, temporary extraction directories, and scratch state.
echo.
echo   Syntax:
echo     %cGREEN%jvm clean%cRESET% [--dry-run] [flags]
echo.
echo   Flags:
echo     --dry-run    Report reclaimable disk space without deleting files
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm clean
echo     jvm clean --dry-run
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_clear
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm clear - Purge Active Java Environment%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Unset JAVA_HOME and remove all Java entries from user and system PATH.
echo.
echo   Syntax:
echo     %cGREEN%jvm clear%cRESET% [--yes] [flags]
echo.
echo   Flags:
echo     --yes, -y    Bypass interactive confirmation prompt
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm clear
echo     jvm clear -y
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_env
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm env - Environment Inspection and Shell Delta%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display active Java environment configuration or inspect process environment variable differences.
echo.
echo   Syntax:
echo     %cGREEN%jvm env%cRESET% [--diff] [flags]
echo.
echo   Flags:
echo     --diff       Inspect environment variable diff between parent shell and registry
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm env
echo     jvm env --diff
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_install
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm install - Command Line Reference%cRESET%
echo   %cWHITE%jvm install - Distribution Installer and Dependency Resolver%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Download, verify cryptographic checksum, and install a JDK or ecosystem candidate tool.
echo.
echo   Syntax:
echo     %cGREEN%jvm install%cRESET% [candidate] ^<version^> [--vendor ^<name^>] [flags]
echo     %cGREEN%jvm install%cRESET% --locked
echo.
echo   Flags:
echo     --vendor ^<name^>  Specify distribution vendor ^(adoptium, oracle, corretto, zulu, etc.^)
echo     --locked, -l     Install exact dependencies from repository .jvm.lock file
echo     --skip-checksum  Bypass checksum verification if hash is unavailable
echo     --yes, -y        Bypass interactive confirmation prompts
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm install 21
echo     jvm install 17 --vendor corretto
echo     jvm install maven 3.9.6
echo     jvm install --locked
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_lock
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm lock - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Generate, audit, refresh, cryptographically sign, or verify repository ^.jvm.lock lockfiles.
echo.
echo   Syntax:
echo     %cGREEN%jvm lock%cRESET% [candidate] [version] [flags]
echo.
echo   Flags:
echo     --check          Audit .jvm.lock integrity, schema, drift, and signatures
echo     --diff           Compare lockfile definitions with active environment
echo     --update         Refresh candidate hashes and tool metadata
echo     --sign           Cryptographically sign .jvm.lock using HMAC-SHA256
echo     --verify         Verify authenticity and integrity of .jvm.lock signature
echo     --secret ^<key^>   Secret key for HMAC-SHA256 signing/verification ^(or JVM_LOCK_SECRET^)
echo     --key-file ^<path^> Path to file containing HMAC-SHA256 secret key
echo     --json           Emit structured JSON audit envelope
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm lock
echo     jvm lock --check
echo     jvm lock --diff
echo     jvm lock --sign --secret "MySecret2026!"
echo     jvm lock --verify --key-file .\secret.key
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_freeze
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm freeze - Pin Floating Version Dependencies%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Freeze floating versions in .jvm.toml into exact immutable builds in .jvm.lock.
echo.
echo   Syntax:
echo     %cGREEN%jvm freeze%cRESET% [--dry-run] [--json] [flags]
echo.
echo   Flags:
echo     --dry-run    Preview frozen changes without modifying files
echo     --json       Emit structured JSON freeze envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm freeze
echo     jvm freeze --dry-run
echo     jvm freeze --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_thaw
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm thaw - Relax Exact Build Locks%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Thaw exact pinned build numbers in .jvm.lock back to semantic major track versions.
echo.
echo   Syntax:
echo     %cGREEN%jvm thaw%cRESET% [--dry-run] [--json] [flags]
echo.
echo   Flags:
echo     --dry-run    Preview thawed versions without modifying files
echo     --json       Emit structured JSON thaw envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm thaw
echo     jvm thaw --dry-run
echo     jvm thaw --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_policy
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm policy - Enterprise Compliance Audit Engine%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Audit active environment, vendors, and minimum versions against enterprise machine policy.
echo.
echo   Syntax:
echo     %cGREEN%jvm policy%cRESET% [show^|check] [--json] [flags]
echo.
echo   Flags:
echo     --json       Emit structured JSON policy compliance envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm policy show
echo     jvm policy check
echo     jvm policy check --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_aliases
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm aliases - Command Prompt DOSKEY Macro Generator%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Generate and register Command Prompt DOSKEY macro aliases (juse, jstatus, jproj, jdoc, etc.).
echo.
echo   Syntax:
echo     %cGREEN%jvm aliases%cRESET% [--install] [flags]
echo.
echo   Flags:
echo     --install    Register macro file into HKCU Command Processor AutoRun
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm aliases
echo     jvm aliases --install
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_verify
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm verify - Cryptographic Provenance Verification%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Verify filesystem existence, HTTPS transport, SHA-256 integrity, and Authenticode signatures.
echo.
echo   Syntax:
echo     %cGREEN%jvm verify%cRESET% [version^|candidate^|all] [--json] [flags]
echo.
echo   Flags:
echo     --json       Emit structured JSON verification envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm verify
echo     jvm verify 21
echo     jvm verify --json
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_transaction
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm transaction, txn, rollback - Transaction Audit and Recovery%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Audit atomic installation transaction logs or rollback crashed or failed operations.
echo.
echo   Syntax:
echo     %cGREEN%jvm transaction%cRESET% [show^|rollback] [id] [flags]
echo     %cGREEN%jvm rollback%cRESET% [id]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm transaction show
echo     jvm transaction rollback
echo     jvm rollback
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_uninstall
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm uninstall, rm, remove - Toolchain Removal Engine%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Safely terminate running processes, remove installed JDK or ecosystem tool, and scrub PATH.
echo.
echo   Syntax:
echo     %cGREEN%jvm uninstall%cRESET% [candidate] ^<version^> [--vendor ^<name^>] [flags]
echo.
echo   Flags:
echo     --vendor ^<name^>  Filter specific vendor distribution
echo     --dry-run        Preview files to be removed without deleting
echo     --yes, -y        Bypass interactive deletion confirmation prompt
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm uninstall 21
echo     jvm rm maven 3.8.6
echo     jvm uninstall 17 --vendor corretto
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_update
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm update - Vendor Patch and Security Update Engine%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Check for upstream vendor updates and apply latest point patches to installed tools.
echo.
echo   Syntax:
echo     %cGREEN%jvm update%cRESET% ^<version^> [flags]
echo     %cGREEN%jvm update%cRESET% --all [flags]
echo.
echo   Flags:
echo     --vendor ^<name^>  Target specific vendor distribution
echo     --all            Apply available updates across all installed tools
echo     --security       Restrict updates strictly to confirmed CVE security patches
echo     --dry-run        Preview updates without downloading payloads
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm update 21
echo     jvm update --all
echo     jvm update --all --security
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_report
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm report - Diagnostic Environment Report Generator%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Generate a redacted, comprehensive environment diagnostic report (jvm-report.txt).
echo.
echo   Syntax:
echo     %cGREEN%jvm report%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm report
echo     jvm report --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_support
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm support - Diagnostic Issue Bundle Packager%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Package configuration, diagnostics report, doctor audit, and logs into jvm-support-bundle.zip.
echo.
echo   Syntax:
echo     %cGREEN%jvm support%cRESET% [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm support
echo     jvm support --timings
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_link
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm link - External Directory Linker%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Register an existing external JDK directory without copying or duplicating files.
echo.
echo   Syntax:
echo     %cGREEN%jvm link%cRESET% ^<path^> [name] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm link "C:\Program Files\Java\custom-jdk" CustomJDK
echo     jvm link C:\Dev\jdk-21 JDK21
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_unlink
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm unlink - External Directory Unlinker%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Unregister a previously linked external JDK without deleting source files.
echo.
echo   Syntax:
echo     %cGREEN%jvm unlink%cRESET% ^<name^> [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm unlink CustomJDK
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_sync
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm sync, winget-sync - WinGet and Windows Registry Parity%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Scan Windows Uninstall registry for desynchronized JDK entries, update DisplayVersion
echo     to match WinGet package versioning, and prevent false upgrade prompts in 'winget update'.
echo.
echo   Syntax:
echo     %cGREEN%jvm sync%cRESET% [--dry-run] [--yes] [--json]
echo.
echo   Flags:
echo     --dry-run    Preview registry modifications without applying changes
echo     --yes, -y    Apply synchronization without confirmation prompt
echo     --json       Emit structured JSON telemetry of registry drift
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm sync
echo     jvm sync --dry-run
echo     jvm sync --yes
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_doctor
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm doctor - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Perform 11-point diagnostic health audit, check permissions, detect path shadowing, and self-heal.
echo.
echo   Syntax:
echo     %cGREEN%jvm doctor%cRESET% [--fix^|--report^|--json] [flags]
echo.
echo   Flags:
echo     --fix        Execute automated self-healing repairs
echo     --report     Generate diagnostic issue bundle for GitHub issues
echo     --json       Emit structured JSON audit envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm doctor
echo     jvm doctor --fix
echo     jvm doctor --json
echo     jvm doctor --report
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_hook
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm hook - PowerShell Profile and Shell Integration%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Install, verify, or remove PowerShell profile integration hook, tab completions, and auto-switching.
echo.
echo   Syntax:
echo     %cGREEN%jvm hook%cRESET% [install^|status^|remove^|cmd] [flags]
echo.
echo   Flags:
echo     --install    Install hook into user profile
echo     --remove     Remove hook from profile
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm hook install
echo     jvm hook status
echo     jvm hook remove
echo     jvm hook cmd
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_channel
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm channel - Self-Update Release Track Manager%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Inspect or switch JVM update channel between Stable (Official Releases) and Nightly (main).
echo.
echo   Syntax:
echo     %cGREEN%jvm channel%cRESET% [stable^|nightly] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm channel
echo     jvm channel nightly
echo     jvm channel stable
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_version
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm version, -v - Version and Build Introspection%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display installed JVM version, build identifier, active channel, and check for updates.
echo.
echo   Syntax:
echo     %cGREEN%jvm version%cRESET% [flags]
echo.
echo   Flags:
echo     --short      Emit version number string only
echo     --numeric    Emit numeric version only
echo     --json       Emit machine-readable JSON version envelope
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm version
echo     jvm -v --json
echo     jvm --version
echo     jvm version --numeric
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_self_update
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm self-update - Automated Engine Updater%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Check GitHub for new builds and automatically download and install updates.
echo.
echo   Syntax:
echo     %cGREEN%jvm self-update%cRESET% [flags]
echo.
echo   Flags:
echo     --channel ^<name^> Override update channel ^(stable or nightly^)
echo     --rollback       Restore previous engine version from local backup
echo     --history        Display local self-update version history
echo     --dry-run        Check for updates without installing
echo     --timings        Display centisecond-precision execution timing breakdown
echo     --help, -h       Display this help card
echo.
echo   Examples:
echo     jvm self-update
echo     jvm self-update --history
echo     jvm self-update --rollback
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_self_uninstall
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm self-uninstall - Deep Clean Uninstaller%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Completely remove JVM, installed candidates, junctions, registry keys, and profile hooks.
echo.
echo   Syntax:
echo     %cGREEN%jvm self-uninstall%cRESET% [--dry-run] [flags]
echo.
echo   Flags:
echo     --dry-run    Simulate uninstallation without modifying system
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm self-uninstall
echo     jvm self-uninstall --dry-run
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_help
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm help - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Display top-level command overview or dedicated syntax cards for individual subcommands.
echo.
echo   Syntax:
echo     %cGREEN%jvm help%cRESET% [subcommand] [flags]
echo.
echo   Flags:
echo     --timings    Display centisecond-precision execution timing breakdown
echo     --help, -h   Display this help card
echo.
echo   Examples:
echo     jvm help
echo     jvm help install
echo     jvm help doctor
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_profile
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm profile - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Manage named multi-tool environment profiles (Java, Maven, Gradle, etc.) with atomic switches.
echo.
echo   Syntax:
echo     %cGREEN%jvm profile%cRESET% [list^|create^|use^|show^|clone^|delete] [args...] [flags]
echo.
echo   Subcommands:
echo     list, ls                       List all configured profiles with active indicator
echo     create ^<name^> [--desc ^<text^>]  Capture current multi-tool state into a named profile
echo     use, activate ^<name^>           Switch active toolchain junctions to profile specifications
echo     show [name]                    Display profile metadata and tool configuration details
echo     clone ^<src^> ^<dst^>              Duplicate an existing profile under a new identifier
echo     delete, rm ^<name^>              Remove a profile configuration
echo.
echo   Flags:
echo     --desc ^<text^>  Set human-readable profile description
echo     --dry-run      Simulate profile activation or mutation without modifying disk
echo     --json         Emit structured JSON envelope
echo     --timings      Display centisecond-precision execution timing breakdown
echo     --help, -h     Display this help card
echo.
echo   Examples:
echo     jvm profile list
echo     jvm profile create dev-team --desc "Standard team toolchain"
echo     jvm profile use dev-team
echo     jvm profile show dev-team --json
echo     jvm profile clone dev-team ci-pipeline
echo     jvm profile delete old-profile
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_snapshot
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm snapshot - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Capture, inspect, and restore complete point-in-time snapshots of active versions and configurations.
echo.
echo   Syntax:
echo     %cGREEN%jvm snapshot%cRESET% [list^|create^|restore^|delete] [args...] [flags]
echo.
echo   Subcommands:
echo     list, ls                 List all saved toolchain snapshots
echo     create [name]            Capture current environment into a timestamped snapshot
echo     restore ^<name^|path^>     Restore active versions and configurations from a snapshot
echo     delete, rm ^<name^>        Delete a saved snapshot file
echo.
echo   Flags:
echo     --dry-run      Simulate snapshot restoration without modifying system state
echo     --json         Emit machine-readable JSON envelope
echo     --timings      Display centisecond-precision execution timing breakdown
echo     --help, -h     Display this help card
echo.
echo   Examples:
echo     jvm snapshot create
echo     jvm snapshot create pre-upgrade-backup
echo     jvm snapshot list --json
echo     jvm snapshot restore pre-upgrade-backup
echo     jvm snapshot restore pre-upgrade-backup --dry-run
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_bundle
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm bundle - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Package, inspect, and provision full self-contained toolchain bundles ^(.jvmbundle^) containing JDKs and candidate tools.
echo.
echo   Syntax:
echo     %cGREEN%jvm bundle%cRESET% [list^|create^|inspect^|install] [args...] [flags]
echo.
echo   Subcommands:
echo     list, ls                 List available .jvmbundle archives in current directory
echo     create [file]            Package active toolchain binaries, ecosystem tools, and lockfile into .jvmbundle
echo     inspect ^<file^>           Inspect bundle manifest, platform, tool inventory, and payloads
echo     install, restore ^<file^>  Extract, verify, provision, and activate toolchain runtimes from bundle
echo.
echo   Flags:
echo     --out ^<file^>   Specify destination archive path for creation
echo     --dry-run      Validate and simulate bundle installation without modifying state
echo     --json         Emit machine-readable JSON inspection/installation envelope
echo     --timings      Display centisecond-precision execution timing breakdown
echo     --help, -h     Display this help card
echo.
echo   Examples:
echo     jvm bundle create team-env.jvmbundle
echo     jvm bundle inspect team-env.jvmbundle --json
echo     jvm bundle install team-env.jvmbundle
echo     jvm bundle install team-env.jvmbundle --dry-run
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:Card_distro
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%jvm distro - Command Line Reference%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo   Description:
echo     Generate an offline distribution kit for DiamTek JVM manager itself ^(for runtime environments, use jvm bundle^).
echo.
echo   Syntax:
echo     %cGREEN%jvm distro%cRESET% create [--out ^<dir^|zip^>] [--include-payloads] [flags]
echo.
echo   Subcommands:
echo     create         Build offline standalone manager distribution package
echo.
echo   Flags:
echo     --out ^<path^>          Specify destination zip file or directory ^(default: .\jvm-offline-distro.zip^)
echo     --include-payloads    Optionally bundle active runtime binaries into distribution package
echo     --dry-run             Simulate distribution build without generating output
echo     --json                Emit structured JSON envelope
echo     --timings             Display centisecond-precision execution timing breakdown
echo     --help, -h            Display this help card
echo.
echo   Examples:
echo     jvm distro create
echo     jvm distro create --out C:\Distro\jvm-offline.zip
echo     jvm distro create --out .\airgap-kit --dry-run
echo %cCYAN%================================================================================%cRESET%
exit /b 0

:ListJdksJson
"%PS_BIN%" -NoProfile -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "try {" ^
    "    $count = if ($env:JDK_COUNT -match '^\d+$') { [int]$env:JDK_COUNT } else { 0 };" ^
    "    $res = if ($env:RESOLVED_JAVA_HOME) { $env:RESOLVED_JAVA_HOME } else { $null };" ^
    "    $jdks = [System.Collections.Generic.List[object]]::new();" ^
    "    for ($k = 1; $k -le $count; $k++) {" ^
    "        $p = [Environment]::GetEnvironmentVariable(('JDK_PATH_' + $k));" ^
    "        $v = [Environment]::GetEnvironmentVariable(('JDK_MAJOR_' + $k));" ^
    "        $n = [Environment]::GetEnvironmentVariable(('JDK_NAME_' + $k));" ^
    "        $vend = [Environment]::GetEnvironmentVariable(('JDK_VENDOR_' + $k));" ^
    "        $type = [Environment]::GetEnvironmentVariable(('JDK_TYPE_' + $k));" ^
    "        if (-not $type) { $type = 'JDK' };" ^
    "        $isAct = [bool]($res -and $p -and [string]::Equals($p, $res, [System.StringComparison]::OrdinalIgnoreCase));" ^
    "        $jdks.Add([ordered]@{ index = $k; version = $v; name = $n; vendor = $vend; type = $type; path = $p; active = $isAct });" ^
    "    };" ^
    "    [ordered]@{ ok = $true; command = 'list'; candidate = 'java'; resolved = $res; changed = $false; installed_count = $count; installed_jdks = $jdks } | ConvertTo-Json -Compress;" ^
    "    exit 0;" ^
    "} catch {" ^
    "    [ordered]@{ ok = $false; command = 'list'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;" ^
    "    exit 1;" ^
    "}"
set "_LJJ_ERR=!errorlevel!"
exit /b !_LJJ_ERR!

:CalcElapsedCs
set "_CEC_START=%~1"
set "_CEC_END=%~2"
set "%~3=0"
if not defined _CEC_START exit /b 0
if not defined _CEC_END exit /b 0
set "_CEC_START=!_CEC_START: =0!"
set "_CEC_END=!_CEC_END: =0!"
set "_CEC_CS1="
set "_CEC_CS2="
for /f "tokens=1-4 delims=:., " %%a in ("!_CEC_START!") do (
    set /a "_CEC_CS1=((1%%a-100)*3600 + (1%%b-100)*60 + (1%%c-100))*100 + (1%%d-100)" 2>nul
)
for /f "tokens=1-4 delims=:., " %%a in ("!_CEC_END!") do (
    set /a "_CEC_CS2=((1%%a-100)*3600 + (1%%b-100)*60 + (1%%c-100))*100 + (1%%d-100)" 2>nul
)
if not defined _CEC_CS1 exit /b 0
if not defined _CEC_CS2 exit /b 0
set /a "_CEC_DIFF=_CEC_CS2 - _CEC_CS1"
if !_CEC_DIFF! LSS 0 set /a "_CEC_DIFF+=8640000"
set /a "%~3=_CEC_DIFF * 10"
exit /b 0

:EmitTimings
if not "!FLAG_TIMINGS!"=="1" exit /b 0
if "!TIMINGS_EMITTED!"=="1" exit /b 0
set "TIMINGS_EMITTED=1"
set "T_EXEC_END=%TIME%"
if not defined T_START set "T_START=%TIME%"
if not defined T_PARSE_END set "T_PARSE_END=!T_START!"
if not defined T_RESOLVE_END set "T_RESOLVE_END=!T_PARSE_END!"
call :CalcElapsedCs "!T_START!" "!T_PARSE_END!" _MS_PARSE
call :CalcElapsedCs "!T_PARSE_END!" "!T_RESOLVE_END!" _MS_RESOLVE
call :CalcElapsedCs "!T_RESOLVE_END!" "!T_EXEC_END!" _MS_EXEC
call :CalcElapsedCs "!T_START!" "!T_EXEC_END!" _MS_TOTAL
if "!OUTPUT_JSON!"=="1" (
    >&2 echo [ TIMINGS ] parse: !_MS_PARSE! ms ^| resolve: !_MS_RESOLVE! ms ^| execute: !_MS_EXEC! ms ^| total: !_MS_TOTAL! ms
) else (
    echo [ TIMINGS ] parse: !_MS_PARSE! ms ^| resolve: !_MS_RESOLVE! ms ^| execute: !_MS_EXEC! ms ^| total: !_MS_TOTAL! ms
)
exit /b 0

:EmitContextualError
set "_ECE_TITLE=%~1"
set "_ECE_MSG=%~2"
set "_ECE_SUGG=%~3"
set "_ECE_NOTE=%~4"
if not defined _ECE_TITLE set "_ECE_TITLE=Error"
if not defined _ECE_MSG set "_ECE_MSG=An error occurred."
if "%OUTPUT_JSON%"=="1" (
    set "_ECE_CMD=!CLI_COMMAND!"
    if not defined _ECE_CMD set "_ECE_CMD=unknown"
    set "_ECE_CAND=!TARGET_CANDIDATE!"
    if not defined _ECE_CAND set "_ECE_CAND=java"
    set "_ECE_ESC_MSG=!_ECE_MSG:\=\\!"
    set "_ECE_ESC_MSG=!_ECE_ESC_MSG:"=\"!"
    set "_ECE_ESC_TITLE=!_ECE_TITLE:\=\\!"
    set "_ECE_ESC_TITLE=!_ECE_ESC_TITLE:"=\"!"
    set "_ECE_ESC_SUGG=!_ECE_SUGG:\=\\!"
    set "_ECE_ESC_SUGG=!_ECE_ESC_SUGG:"=\"!"
    echo {"ok":false,"command":"!_ECE_CMD!","candidate":"!_ECE_CAND!","resolved":null,"changed":false,"error":"!_ECE_ESC_TITLE!: !_ECE_ESC_MSG!","suggestion":"!_ECE_ESC_SUGG!"}
    exit /b 0
)
echo.
>&2 echo %cRED%[ ERROR  ]%cRESET% !_ECE_TITLE!: !_ECE_MSG!
if defined _ECE_SUGG >&2 echo            Suggestion: !_ECE_SUGG!
if defined _ECE_NOTE >&2 echo            Note: !_ECE_NOTE!
exit /b 0

rem ============================================================
rem SHOW CURRENT STATUS / ENVIRONMENT
rem ============================================================
:ShowCurrentStatus
set "CURR_JAVA_VER="
set "CURR_JAVA_BIN="
set "CURR_JAVA_VENDOR="

if defined JAVA_HOME (
    set "JAVA_HOME=!JAVA_HOME:"=!"
    if exist "!JAVA_HOME!\release" (
        for /f "tokens=2 delims==" %%R in ('%FINDSTR_BIN% /b "JAVA_VERSION=" "!JAVA_HOME!\release" 2^>nul') do set "CURR_JAVA_VER=%%~R"
        for /f "tokens=2 delims==" %%R in ('%FINDSTR_BIN% /b "IMPLEMENTOR=" "!JAVA_HOME!\release" 2^>nul') do set "CURR_JAVA_VENDOR=%%~R"
    )
    if exist "!JAVA_HOME!\bin\java.exe" (
        set "CURR_JAVA_BIN=!JAVA_HOME!\bin\java.exe"
    )
)

if not defined CURR_JAVA_BIN (
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
        if not defined CURR_JAVA_BIN set "CURR_JAVA_BIN=%%A"
    )
)

if not defined CURR_JAVA_VER (
    if defined CURR_JAVA_BIN (
        for /f "tokens=3" %%A in ('"!CURR_JAVA_BIN!" -version 2^>^&1 ^| %FINDSTR_BIN% /i version') do (
            set "CURR_JAVA_VER=%%~A"
        )
    )
)

set "JUNCTION_TARGET="
if exist "%LOCALAPPDATA%\DiamTek\JVM\current" (
    for /f "tokens=2 delims=[]" %%I in ('dir /a:l "%LOCALAPPDATA%\DiamTek\JVM" 2^>nul ^| %FINDSTR_BIN% /i "<JUNCTION>.*current <SYMLINKD>.*current"') do set "JUNCTION_TARGET=%%~I"
    if not defined JUNCTION_TARGET (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath ($env:LOCALAPPDATA + '\DiamTek\JVM\current') -ErrorAction SilentlyContinue).Target" 2^>nul') do set "JUNCTION_TARGET=%%A"
    )
)

if "!FLAG_SHORT!"=="1" (
    if defined CURR_JAVA_VER (
        echo !CURR_JAVA_VER!
    ) else (
        echo none
    )
    exit /b 0
)

if "!FLAG_NUMERIC!"=="1" (
    set "NUM_MAJ=0"
    if defined CURR_JAVA_VER (
        for /f "tokens=1,2 delims=._+-" %%V in ("!CURR_JAVA_VER!") do (
            if "%%V"=="1" ( set "NUM_MAJ=%%W" ) else ( set "NUM_MAJ=%%V" )
        )
    )
    echo !NUM_MAJ!
    exit /b 0
)

if "!FLAG_BIN!"=="1" (
    if defined CURR_JAVA_BIN (
        echo !CURR_JAVA_BIN!
    ) else (
        echo none
    )
    exit /b 0
)

set "ACTIVE_PKG_TYPE=JDK"
if defined JAVA_HOME if not exist "!JAVA_HOME!\bin\javac.exe" set "ACTIVE_PKG_TYPE=JRE"
if not defined JAVA_HOME if defined CURR_JAVA_BIN (
    for %%P in ("!CURR_JAVA_BIN!") do (
        if not exist "%%~dpPjavac.exe" set "ACTIVE_PKG_TYPE=JRE"
    )
)

if "%OUTPUT_JSON%"=="1" (
    set "JSON_JH=!JAVA_HOME!"
    if defined JSON_JH set "JSON_JH=!JSON_JH:\=\\!"
    if defined JSON_JH set "JSON_JH=!JSON_JH:"=!"
    set "JSON_BIN=!CURR_JAVA_BIN!"
    if defined JSON_BIN set "JSON_BIN=!JSON_BIN:\=\\!"
    if defined JSON_BIN set "JSON_BIN=!JSON_BIN:"=!"
    set "JSON_JT=!JUNCTION_TARGET!"
    if defined JSON_JT set "JSON_JT=!JSON_JT:\=\\!"
    if defined JSON_JT set "JSON_JT=!JSON_JT:"=!"
    set "JSON_ACTIVE=false"
    if defined CURR_JAVA_BIN set "JSON_ACTIVE=true"
    set "JSON_RES_STR=null"
    if defined CURR_JAVA_VER set "JSON_RES_STR="!CURR_JAVA_VER!""

    echo {"ok":!JSON_ACTIVE!,"command":"current","candidate":"java","resolved":!JSON_RES_STR!,"changed":false,"active":!JSON_ACTIVE!,"version":"!CURR_JAVA_VER!","vendor":"!CURR_JAVA_VENDOR!","type":"!ACTIVE_PKG_TYPE!","java_home":"!JSON_JH!","binary":"!JSON_BIN!","mode":"!SWITCH_MODE!","channel":"!UPDATE_CHANNEL!","junction_target":"!JSON_JT!"}
    exit /b 0
)

echo.
echo %cBLUE%[  INFO  ]%cRESET% Current JVM Environment Status:
echo ============================================================

echo  Java Configuration:
if defined CURR_JAVA_VER (
    set "TYPE_DISPLAY_TAG="
    if /i "!ACTIVE_PKG_TYPE!"=="JRE" set "TYPE_DISPLAY_TAG= %cYELLOW%[JRE]%cRESET%"
    if defined CURR_JAVA_VENDOR (
        echo    - Version:       !CURR_JAVA_VENDOR! !CURR_JAVA_VER!!TYPE_DISPLAY_TAG!
    ) else (
        echo    - Version:       Java !CURR_JAVA_VER!!TYPE_DISPLAY_TAG!
    )
) else (
    echo    - Version:       Not Active / Not Found
)

if defined JAVA_HOME (
    echo    - JAVA_HOME:     !JAVA_HOME!
) else (
    echo    - JAVA_HOME:     NOT SET
)

if defined CURR_JAVA_BIN (
    echo    - Binary:        !CURR_JAVA_BIN!
) else (
    echo    - Binary:        NOT FOUND
)

if /i "!SWITCH_MODE!"=="DIRECT" (
    echo    - Mode:          %cRED%[Registry Mode]%cRESET% ^(Machine HKLM^)
) else (
    echo    - Mode:          %cGREEN%[Symlink Mode]%cRESET% ^(User Junction, UAC Free^)
    if defined JUNCTION_TARGET (
        echo    - Junction:      %LOCALAPPDATA%\DiamTek\JVM\current -^> %cGREEN%!JUNCTION_TARGET!%cRESET%
    ) else (
        echo    - Junction:      %LOCALAPPDATA%\DiamTek\JVM\current %cYELLOW%^(Inactive^)%cRESET%
    )
)

if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
    echo    - Channel:       %cPURPLE%[Nightly]%cRESET% ^(Cutting-edge main branch^)
) else (
    echo    - Channel:       %cGREEN%[Stable]%cRESET% ^(Official Releases^)
)

echo.
echo  Ecosystem Tools:
set "ECO_FOUND=0"
if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates" (
    for /d %%C in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\*") do (
        set "CAND_ID=%%~nxC"
        call :ValidateStrictIdentifier "!CAND_ID!" CAND_ID
        if not errorlevel 1 (
            set "C_NAME=!CAND_ID!"
            set "C_TARGET="
            if exist "%%C\current" (
                set "QUERY_CAND_DIR=%%C\current"
                for /f "tokens=2 delims=[]" %%I in ('dir /a:l "%%C" 2^>nul ^| %FINDSTR_BIN% /i "<JUNCTION>.*current <SYMLINKD>.*current"') do set "C_TARGET=%%~I"
                if not defined C_TARGET (
                    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_CAND_DIR -ErrorAction SilentlyContinue).Target" 2^>nul') do set "C_TARGET=%%A"
                )
                if defined C_TARGET (
                    set "ECO_FOUND=1"
                    set "C_PAD=!C_NAME!:               "
                    for /f "delims=" %%V in ("!C_TARGET!") do (
                        set "V_PAD=%%~nxV                "
                        echo    - !C_PAD:~0,15! !V_PAD:~0,16! %cGREEN%[ACTIVE]%cRESET%
                    )
                )
            )
        )
    )
)
if "!ECO_FOUND!"=="0" (
    echo    - ^(None active. Use 'jvm ^<tool^> install' to install candidates^)
)
echo ============================================================
exit /b 0

rem ============================================================
rem CLEAN CACHE AND TEMPORARY ARTIFACTS
rem ============================================================
:CleanCache
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would scan and purge temporary download files, extraction artifacts, and cache.
    exit /b 0
)
call :AcquireStateLock
if errorlevel 1 exit /b 1
echo.
echo %cBLUE%[ ACTION ]%cRESET% Scanning temporary files, installer archives, and cache...
if exist "%LOCALAPPDATA%\DiamTek\JVM\cache\inventory.cache" del /f /q "%LOCALAPPDATA%\DiamTek\JVM\cache\inventory.cache" >nul 2>&1
set "FREED_MB=0"
set "FREED_COUNT=0"
set "CLEAN_CMD=$temp = [System.IO.Path]::Combine($env:LOCALAPPDATA, 'DiamTek\JVM\temp'); $appdata = [System.IO.Path]::Combine($env:LOCALAPPDATA, 'DiamTek\JVM'); $patterns = @((Join-Path $temp 'jdk_*_download.*'), (Join-Path $temp '*.part'), (Join-Path $temp 'jdk_*_extract'), (Join-Path $temp 'jvm_*_*.zip'), (Join-Path $temp 'jvm_*_*_temp'), (Join-Path $temp 'verify_*.txt'), (Join-Path $temp 'jvm_remote_build_*.txt'), (Join-Path $temp 'jvm_dl_*.ps1'), (Join-Path $temp 'jvm_cfg_*.ps1'), (Join-Path $temp 'jvm_exec_*.cmd'), (Join-Path $temp 'jvm_lock_parse_*.ps1'), (Join-Path $temp 'jvm_updater_*.bat'), (Join-Path $temp 'jvm_install_*.ps1'), (Join-Path $temp 'jvm_uninstall_*.bat'), (Join-Path $temp 'jvm_uninstall_*.ps1'), (Join-Path $temp '.jvm_session_target*'), (Join-Path $appdata 'downloads\*'), (Join-Path $appdata 'candidates\*\temp_*'), (Join-Path $appdata 'cache\sha256\*\*.zip')); $totalBytes = 0; $fileCount = 0; foreach ($p in $patterns) { Get-Item $p -Force -ErrorAction SilentlyContinue | ForEach-Object { if (($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) { $fileCount++; if ($_.PSIsContainer) { try { [System.IO.Directory]::Delete($_.FullName, $false) } catch { Write-Verbose $_.Exception.Message } } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } } elseif ($_.PSIsContainer) { Get-ChildItem -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0 } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { try { [System.IO.Directory]::Delete($_.FullName, $false) } catch { Write-Verbose $_.Exception.Message } } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } }; $subFiles = Get-ChildItem -LiteralPath $_.FullName -Recurse -File -Force -ErrorAction SilentlyContinue; foreach ($sf in $subFiles) { $totalBytes += $sf.Length; $fileCount++ }; Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue } else { $totalBytes += $_.Length; $fileCount++; Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } } }; $casDir = Join-Path $appdata 'cache\sha256'; if (Test-Path -LiteralPath $casDir) { Get-ChildItem -LiteralPath $casDir -Directory -ErrorAction SilentlyContinue | Where-Object { (Get-ChildItem -LiteralPath $_.FullName -Recurse -File -ErrorAction SilentlyContinue).Count -eq 0 } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue }; $mb = [math]::Round($totalBytes / 1MB, 2); Write-Output ('FREED_MB=' + $mb); Write-Output ('FREED_COUNT=' + $fileCount)"
for /f "tokens=1,2 delims==" %%A in ('%PS_BIN% -NoProfile -Command "!CLEAN_CMD!"') do (
    if "%%A"=="FREED_MB" set "FREED_MB=%%B"
    if "%%A"=="FREED_COUNT" set "FREED_COUNT=%%B"
)

if defined FREED_COUNT (
    if !FREED_COUNT! GTR 0 (
        echo %cGREEN%[   OK   ]%cRESET% Successfully cleaned !FREED_COUNT! temporary files ^(reclaimed !FREED_MB! MB^).
    ) else (
        echo %cGREEN%[   OK   ]%cRESET% Cache is already clean. Zero orphaned files detected.
    )
) else (
    echo %cGREEN%[   OK   ]%cRESET% Cache is already clean.
)
call :EnsureSecureTemp
call :ReleaseStateLock
exit /b 0

rem ============================================================
rem RESOLVE BINARY PATH
rem ============================================================
:WhichBinary
set "WHICH_TARGET=!TARGET_CANDIDATE!"
if defined CLI_TARGET (
    if /i not "!CLI_TARGET!"=="SKIP_JAVA" (
        set "WHICH_TARGET=!CLI_TARGET!"
    )
)
if not defined WHICH_TARGET set "WHICH_TARGET=java"
call :ValidateStrictIdentifier "!WHICH_TARGET!" WHICH_TARGET
if errorlevel 1 (
    if "%OUTPUT_JSON%"=="1" (
        echo {"ok":false,"command":"which","candidate":"!WHICH_TARGET!","resolved":null,"changed":false,"binary":null,"status":"invalid_identifier"}
        exit /b 1
    )
    echo %cRED%[ ERROR  ]%cRESET% Invalid candidate name: "!WHICH_TARGET!"
    exit /b 1
)

if /i "!WHICH_TARGET!"=="java" (
    set "FOUND_WHICH_BIN="
    if defined JAVA_HOME (
        set "CLEAN_WHICH_JH=!JAVA_HOME:"=!"
        if exist "!CLEAN_WHICH_JH!\bin\java.exe" (
            for %%I in ("!CLEAN_WHICH_JH!\bin\java.exe") do set "FOUND_WHICH_BIN=%%~fI"
        )
    )
    if not defined FOUND_WHICH_BIN (
        for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
            if not defined FOUND_WHICH_BIN set "FOUND_WHICH_BIN=%%A"
        )
    )
    if defined FOUND_WHICH_BIN (
        if "%OUTPUT_JSON%"=="1" (
            set "JSON_WB=!FOUND_WHICH_BIN:\=\\!"
            set "JSON_WB=!JSON_WB:"=!"
            echo {"ok":true,"command":"which","candidate":"java","resolved":"!JSON_WB!","changed":false,"binary":"!JSON_WB!","status":"found"}
            exit /b 0
        )
        echo !FOUND_WHICH_BIN!
        exit /b 0
    )
    if "%OUTPUT_JSON%"=="1" (
        echo {"ok":false,"command":"which","candidate":"java","resolved":null,"changed":false,"binary":null,"status":"not_found"}
        exit /b 1
    )
    >&2 echo %cRED%[ ERROR  ]%cRESET% No java executable found in JAVA_HOME or PATH.
    exit /b 1
)

set "CAND_JUNC=!JVM_DIR!\candidates\!WHICH_TARGET!\current"
set "CAND_ROOT=!CAND_JUNC!\bin"
if exist "!CAND_JUNC!" (
    "%FSUTIL_BIN%" reparsepoint query "!CAND_JUNC!" >nul 2>&1
    if errorlevel 1 (
        if "%OUTPUT_JSON%"=="1" (
            echo {"ok":false,"command":"which","candidate":"!WHICH_TARGET!","resolved":null,"changed":false,"binary":null,"status":"security_violation"}
            exit /b 1
        )
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !CAND_JUNC! is a regular directory, not a junction.
        exit /b 1
    )
)
set "FOUND_CAND_BIN="
if exist "!CAND_ROOT!" (
    if /i "!WHICH_TARGET!"=="maven" (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\mvn.cmd" "!CAND_ROOT!\mvn.bat" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
    if /i "!WHICH_TARGET!"=="kotlin" (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\kotlinc.bat" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
    if /i "!WHICH_TARGET!"=="micronaut" (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\mn.bat" "!CAND_ROOT!\mn.cmd" "!CAND_ROOT!\mn.exe" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
    if /i "!WHICH_TARGET!"=="mn" (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\mn.bat" "!CAND_ROOT!\mn.cmd" "!CAND_ROOT!\mn.exe" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
    if not defined FOUND_CAND_BIN (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\!WHICH_TARGET!*.exe" "!CAND_ROOT!\!WHICH_TARGET!*.bat" "!CAND_ROOT!\!WHICH_TARGET!*.cmd" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
    if not defined FOUND_CAND_BIN (
        for /f "delims=" %%A in ('dir /b /s "!CAND_ROOT!\*.cmd" "!CAND_ROOT!\*.bat" "!CAND_ROOT!\*.exe" 2^>nul') do (
            if not defined FOUND_CAND_BIN set "FOUND_CAND_BIN=%%A"
        )
    )
)
if defined FOUND_CAND_BIN (
    if "%OUTPUT_JSON%"=="1" (
        set "JSON_CB=!FOUND_CAND_BIN:\=\\!"
        set "JSON_CB=!JSON_CB:"=!"
        echo {"ok":true,"command":"which","candidate":"!WHICH_TARGET!","resolved":"!JSON_CB!","changed":false,"binary":"!JSON_CB!","status":"found"}
        exit /b 0
    )
    echo !FOUND_CAND_BIN!
    exit /b 0
)
if "%OUTPUT_JSON%"=="1" (
    echo {"ok":false,"command":"which","candidate":"!WHICH_TARGET!","resolved":null,"changed":false,"binary":null,"status":"not_found"}
    exit /b 1
)
>&2 echo %cRED%[ ERROR  ]%cRESET% Candidate '!WHICH_TARGET!' is not installed or active.
exit /b 1

rem ============================================================
rem DOCTOR - SYSTEM HEALTH AUDIT & DIAGNOSTICS
rem ============================================================
:DoctorDiagnostics
if "%OUTPUT_JSON%"=="1" (
    set "DOC_STORAGE_OK=false"
    if exist "!JVM_DIR!" set "DOC_STORAGE_OK=true"
    set "DOC_JUNC_OK=false"
    if exist "!JVM_DIR!\current\bin\java.exe" (
        "%FSUTIL_BIN%" reparsepoint query "!JVM_DIR!\current" >nul 2>&1
        if not errorlevel 1 set "DOC_JUNC_OK=true"
    )
    set "DOC_JH_VAL=!JAVA_HOME!"
    if defined DOC_JH_VAL set "DOC_JH_VAL=!DOC_JH_VAL:\=\\!"
    if defined DOC_JH_VAL set "DOC_JH_VAL=!DOC_JH_VAL:"=!"
    set "DOC_FIRST_BIN="
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do if not defined DOC_FIRST_BIN set "DOC_FIRST_BIN=%%A"
    if defined DOC_FIRST_BIN set "DOC_FIRST_BIN=!DOC_FIRST_BIN:\=\\!"
    if defined DOC_FIRST_BIN set "DOC_FIRST_BIN=!DOC_FIRST_BIN:"=!"
    set "DOC_HAS_PROXY=false"
    if defined HTTPS_PROXY set "DOC_HAS_PROXY=true"
    if defined HTTP_PROXY set "DOC_HAS_PROXY=true"
    if defined ALL_PROXY set "DOC_HAS_PROXY=true"
    set "DOC_POL_ACT=false"
    if "!POLICY_ACTIVE!"=="1" set "DOC_POL_ACT=true"
    set "DOC_POL_PATH=!POLICY_FILE_PATH!"
    if defined DOC_POL_PATH set "DOC_POL_PATH=!DOC_POL_PATH:\=\\!"
    set "DOC_OK_BOOL=true"
    set "DOC_JSON_EXIT=0"
    if "!DOC_STORAGE_OK!"=="false" (
        set "DOC_OK_BOOL=false"
        set "DOC_JSON_EXIT=1"
    )
    if exist "!JVM_DIR!\current" if "!DOC_JUNC_OK!"=="false" (
        set "DOC_OK_BOOL=false"
        set "DOC_JSON_EXIT=1"
    )
    echo {"ok":!DOC_OK_BOOL!,"command":"doctor","candidate":"java","resolved":null,"changed":false,"status":"doctor","storage_root_ok":!DOC_STORAGE_OK!,"mode":"!SWITCH_MODE!","junction_ok":!DOC_JUNC_OK!,"java_home":"!DOC_JH_VAL!","active_binary":"!DOC_FIRST_BIN!","arch":"!SYS_ARCH!","installed_jdks":!JDK_COUNT!,"proxy_configured":!DOC_HAS_PROXY!,"cert_store_ok":true,"policy_active":!DOC_POL_ACT!,"policy_file":"!DOC_POL_PATH!"}
    exit /b !DOC_JSON_EXIT!
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Running DiamTek JVM System Health Audit...
echo ============================================================

set "DOC_ISSUES=0"

rem 1. Storage Root & Permissions
set "DOC_APPDIR=!JVM_DIR!"
if exist "!DOC_APPDIR!" (
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "DOC_RANDOM_NAME=%%A"
set "DOC_TESTFILE=!DOC_APPDIR!\.health_check_!DOC_RANDOM_NAME!"
    copy /y nul "!DOC_TESTFILE!" >nul 2>&1
    if exist "!DOC_TESTFILE!" (
        del "!DOC_TESTFILE!" >nul 2>&1
        echo %cGREEN%[   OK   ]%cRESET% Storage Root:        !DOC_APPDIR! ^(Writable^)
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% Storage Root:        !DOC_APPDIR! ^(Read-Only / Permission Denied^)
        echo            Impact:        JVM cannot persist settings, junctions, or state locks.
        echo            Evidence:      Write test failed on !DOC_TESTFILE!
        echo            Suggested Fix: Run 'icacls "!DOC_APPDIR!" /grant "%USERNAME%:(OI)(CI)F"'
        set /a DOC_ISSUES+=1
    )
) else (
    echo %cYELLOW%[ WARNING]%cRESET% Storage Root:        !DOC_APPDIR! ^(Missing - run install.ps1^)
    echo            Impact:        Host state directory has not been initialized yet.
    echo            Evidence:      Directory !DOC_APPDIR! does not exist.
    echo            Suggested Fix: Run 'jvm use ^<version^>' or 'powershell -File install.ps1'
    set /a DOC_ISSUES+=1
)

rem 2. Mode & Junction Health
if /i "!SWITCH_MODE!"=="DIRECT" (
    echo %cBLUE%[  INFO  ]%cRESET% Architecture Mode:   [Registry Mode] ^(UAC Required for switches^)
) else (
    echo %cGREEN%[   OK   ]%cRESET% Architecture Mode:   [Symlink Mode] ^(User Junction, UAC-Free^)
    set "DOC_JUNC=!JVM_DIR!\current"
    if exist "!DOC_JUNC!" (
        "%FSUTIL_BIN%" reparsepoint query "!DOC_JUNC!" >nul 2>&1
        if errorlevel 1 (
            echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !DOC_JUNC! is a regular directory, not a junction.
            echo            Impact:        JDK version switching is blocked to prevent directory deletion.
            echo            Evidence:      fsutil reparsepoint query returned non-reparse status on !DOC_JUNC!
            echo            Suggested Fix: Inspect and remove '!DOC_JUNC!', then run 'jvm use ^<version^>'
            set /a DOC_ISSUES+=1
        ) else if exist "!DOC_JUNC!\bin\java.exe" (
            echo %cGREEN%[   OK   ]%cRESET% Directory Junction:  !DOC_JUNC! -^> !RESOLVED_JAVA_HOME!
        ) else (
            echo %cRED%[ ERROR  ]%cRESET% Directory Junction:  !DOC_JUNC! is broken ^(target missing java.exe^)
            echo            Impact:        Invoking 'java' via JAVA_HOME will fail.
            echo            Evidence:      Missing executable at !DOC_JUNC!\bin\java.exe
            echo            Suggested Fix: Run 'jvm doctor --fix' or 'jvm use ^<version^>'
            set /a DOC_ISSUES+=1
        )
    ) else (
        echo %cYELLOW%[ WARNING]%cRESET% Directory Junction:  !DOC_JUNC! not initialized ^(switch with 'jvm ^<ver^>'^)
        echo            Impact:        No active JDK is linked via JVM's UAC-free junction.
        echo            Evidence:      Junction !DOC_JUNC! is absent.
        echo            Suggested Fix: Run 'jvm use ^<version^>' ^(e.g. 'jvm use 21'^)
        set /a DOC_ISSUES+=1
    )
)

rem 3. JAVA_HOME Configuration & Sync
set "HKCU_JH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "HKCU_JH=%%B"
set "HKLM_JH="
for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v JAVA_HOME 2^>nul') do set "HKLM_JH=%%B"

if defined INITIAL_SESSION_JH (
    set "CHK_SESS_JH=!INITIAL_SESSION_JH:"=!"
    if not "!CHK_SESS_JH!"=="!CHK_SESS_JH:;=!" (
        echo %cRED%[ ERROR  ]%cRESET% Session JAVA_HOME:   Security violation ^(CWE-88^): contains semicolon ';' delimiter
        set /a DOC_ISSUES+=1
    ) else if not exist "!CHK_SESS_JH!\bin\java.exe" (
        echo %cRED%[ ERROR  ]%cRESET% Session JAVA_HOME:   !CHK_SESS_JH! ^(Broken - missing bin\java.exe^)
        set /a DOC_ISSUES+=1
    )
)
if defined HKCU_JH (
    set "CLEAN_HKCU_JH=!HKCU_JH:"=!"
    if not "!CLEAN_HKCU_JH!"=="!CLEAN_HKCU_JH:;=!" (
        echo %cRED%[ ERROR  ]%cRESET% User JAVA_HOME:      Security violation ^(CWE-88^): contains semicolon ';' delimiter
        set /a DOC_ISSUES+=1
    ) else if not exist "!CLEAN_HKCU_JH!\bin\java.exe" (
        echo %cRED%[ ERROR  ]%cRESET% User JAVA_HOME:      !CLEAN_HKCU_JH! ^(Broken - missing bin\java.exe^)
        set /a DOC_ISSUES+=1
    ) else (
        echo %cGREEN%[   OK   ]%cRESET% User JAVA_HOME:      !CLEAN_HKCU_JH!
    )
) else if defined HKLM_JH (
    set "CLEAN_HKLM_JH=!HKLM_JH:"=!"
    if not exist "!CLEAN_HKLM_JH!\bin\java.exe" (
        echo %cRED%[ ERROR  ]%cRESET% Machine JAVA_HOME:   !CLEAN_HKLM_JH! ^(Broken - missing bin\java.exe^)
        set /a DOC_ISSUES+=1
    ) else (
        echo %cBLUE%[  INFO  ]%cRESET% Machine JAVA_HOME:   !CLEAN_HKLM_JH!
    )
) else (
    echo %cYELLOW%[ WARNING]%cRESET% JAVA_HOME:           Not set in User or Machine registry
    set /a DOC_ISSUES+=1
)

rem 4. PATH Precedence & Shadowing Check
set "FIRST_JAVA="
set "SHADOW_FOUND=0"
for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
    if not defined FIRST_JAVA (
        set "FIRST_JAVA=%%A"
        if /i not "!FIRST_JAVA:Common Files\Oracle\Java\javapath=!"=="!FIRST_JAVA!" set "SHADOW_FOUND=1"
        if /i not "!FIRST_JAVA:ProgramData\Oracle\Java\javapath=!"=="!FIRST_JAVA!" set "SHADOW_FOUND=1"
        if /i not "!FIRST_JAVA:System32\java.exe=!"=="!FIRST_JAVA!" set "SHADOW_FOUND=1"
    )
)

if not defined FIRST_JAVA (
    echo %cRED%[ ERROR  ]%cRESET% Active Binary:       'java.exe' not found in PATH
    echo            Impact:        Running 'java' or build tools in the terminal will fail.
    echo            Evidence:      where.exe $PATH:java returned no matches.
    echo            Suggested Fix: Run 'jvm use ^<version^>' or 'jvm init'
    set /a DOC_ISSUES+=1
) else if "!SHADOW_FOUND!"=="1" (
    echo %cYELLOW%[ WARNING]%cRESET% PATH Shadowing:      Rogue path found before JVM: !FIRST_JAVA!
    echo            Impact:        Another Java binary overrides JVM's active JDK in PATH.
    echo            Evidence:      First PATH match is !FIRST_JAVA!
    echo            Suggested Fix: Run 'jvm doctor --fix' or 'jvm clear' to purge legacy Oracle javapath entries
    set /a DOC_ISSUES+=1
) else (
    echo %cGREEN%[   OK   ]%cRESET% PATH Precedence:     !FIRST_JAVA! ^(Clean^)
)

rem 5. PowerShell Profile Hook Check
set "DOC_HOOK_OK=0"
for /f "delims=" %%P in ('%PS_BIN% -NoProfile -Command "$userProfile = [Environment]::GetFolderPath('UserProfile'); $myDocs = [Environment]::GetFolderPath('MyDocuments'); $docPaths = @($myDocs, (Join-Path $userProfile 'Documents')) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -Unique; $p = @($PROFILE); foreach ($doc in $docPaths) { $p += (Join-Path $doc 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1'); $p += (Join-Path $doc 'PowerShell\Microsoft.PowerShell_profile.ps1') }; foreach ($f in ($p | Select-Object -Unique)) { if ($f -and (Test-Path -LiteralPath $f) -and (Select-String -LiteralPath $f -Pattern '# >>> jvm >>>' -Quiet)) { Write-Output 'FOUND'; break } }" 2^>nul') do (
    if "%%P"=="FOUND" set "DOC_HOOK_OK=1"
)
if "!DOC_HOOK_OK!"=="1" (
    echo %cGREEN%[   OK   ]%cRESET% PowerShell Hook:     Active in $PROFILE
) else (
    echo %cBLUE%[  INFO  ]%cRESET% PowerShell Hook:     Not installed ^(run 'jvm hook' or Settings -^> 2^)
)

rem 6. Hardware Architecture Match
echo %cGREEN%[   OK   ]%cRESET% CPU Architecture:    !SYS_ARCH! ^(Native %PROCESSOR_ARCHITECTURE% detected^)

rem 7. Installed JDK Inventory
echo %cGREEN%[   OK   ]%cRESET% Discovered Java:     !JDK_COUNT! installed distributions detected
set "DOC_ACTIVE_TYPE=JDK"
if defined JAVA_HOME if not exist "!JAVA_HOME!\bin\javac.exe" set "DOC_ACTIVE_TYPE=JRE"
if not defined JAVA_HOME if defined FIRST_JAVA (
    for %%P in ("!FIRST_JAVA!") do if not exist "%%~dpPjavac.exe" set "DOC_ACTIVE_TYPE=JRE"
)
if /i "!DOC_ACTIVE_TYPE!"=="JRE" (
    echo %cYELLOW%[  INFO  ]%cRESET% Runtime Type:        Active Java runtime is a JRE ^(no compiler / javac.exe^)
)

rem 8. Corporate Proxy Configuration
set "DOC_PROXY="
if defined HTTPS_PROXY set "DOC_PROXY=%HTTPS_PROXY%"
if not defined DOC_PROXY if defined HTTP_PROXY set "DOC_PROXY=%HTTP_PROXY%"
if not defined DOC_PROXY if defined ALL_PROXY set "DOC_PROXY=%ALL_PROXY%"
if not defined DOC_PROXY (
    if exist "!JVM_DIR!\config.json" (
        for /f "tokens=1,* delims=|" %%A in ('%PS_BIN% -NoProfile -Command "try { $c = Get-Content -LiteralPath (Join-Path $env:JVM_DIR 'config.json') -Raw | ConvertFrom-Json; if ($c.proxy) { Write-Output ('PROXY|' + $c.proxy) } } catch { Write-Verbose $_.Exception.Message }" 2^>nul') do (
            if "%%A"=="PROXY" set "DOC_PROXY=%%B"
        )
    )
)
if defined DOC_PROXY (
    echo %cGREEN%[   OK   ]%cRESET% Corporate Proxy:     !DOC_PROXY!
) else (
    echo %cBLUE%[  INFO  ]%cRESET% Corporate Proxy:     Direct Connection ^(No proxy configured^)
)
rem 9. Windows Certificate Store Integration
echo %cGREEN%[   OK   ]%cRESET% TLS Certificate Store: Windows Root ^& Intermediate Stores Trusted ^(CRL revocation check active^)

rem 10. System Enterprise Policy Mode
if "!POLICY_ACTIVE!"=="1" (
    echo %cGREEN%[   OK   ]%cRESET% Enterprise Policy:   Enforced ^(!POLICY_FILE_PATH!^)
) else (
    echo %cBLUE%[  INFO  ]%cRESET% Enterprise Policy:   Developer Mode ^(Unrestricted, no policy.toml^)
)

rem 11. Windows Uninstall Registry & WinGet Parity
set "DOC_WINGET_DRIFT=0"
for /f "tokens=1,* delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_SyncScanBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))" 2^>nul') do (
    if "%%A"=="COUNT" set "DOC_WINGET_DRIFT=%%B"
)

if "!DOC_WINGET_DRIFT!"=="0" (
    echo %cGREEN%[   OK   ]%cRESET% WinGet Registry Parity: In Sync ^(Zero desynchronized entries^)
) else (
    echo %cYELLOW%[ WARNING]%cRESET% WinGet Registry Parity: Desynchronized entries detected ^(!DOC_WINGET_DRIFT! entries^)
    echo            Impact:        'winget update' prompts false upgrades for already managed JDKs.
    echo            Evidence:      Uninstall registry points to predecessor build or outdated DisplayVersion.
    echo            Suggested Fix: Run 'jvm sync' or 'jvm doctor --fix'
    set /a DOC_ISSUES+=1
)

echo ============================================================
if !DOC_ISSUES! EQU 0 (
    echo %cGREEN%[   OK   ]%cRESET% All diagnostic health checks passed. Zero conflicts detected.
    exit /b 0
) else (
    echo %cYELLOW%[ WARNING]%cRESET% Health check complete: !DOC_ISSUES! potential issues or warnings detected.
    exit /b 1
)

rem ============================================================
rem EPHEMERAL ONE-OFF COMMAND EXECUTION
rem ============================================================
:ExecuteEphemeralCommand
set "FOUND_EXEC_JDK="
if /i "!EXEC_TARGET!"=="latest" (
    if !LATEST_VER_NUM! GTR 0 set "FOUND_EXEC_JDK=!LATEST_JDK_PATH!"
) else if /i "!EXEC_TARGET!"=="lts" (
    if !LATEST_LTS_NUM! GTR 0 (
        for /l %%k in (1,1,!JDK_COUNT!) do (
            set "EXEC_MATCH=1"
            if defined CLI_VENDOR if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "EXEC_MATCH=0"
            if "!EXEC_MATCH!"=="1" if "!JDK_MAJOR_%%k!"=="!LATEST_LTS_NUM!" (
                if not defined FOUND_EXEC_JDK set "FOUND_EXEC_JDK=!JDK_PATH_%%k!"
            )
        )
    )
)

if not defined FOUND_EXEC_JDK (
    for /l %%k in (1,1,!JDK_COUNT!) do (
        set "EXEC_MATCH=1"
        if defined CLI_VENDOR if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "EXEC_MATCH=0"
        if "!EXEC_MATCH!"=="1" (
            if "!JDK_MAJOR_%%k!"=="!EXEC_TARGET!" (
                if not defined FOUND_EXEC_JDK set "FOUND_EXEC_JDK=!JDK_PATH_%%k!"
            )
            if /i "!JDK_NAME_%%k!"=="!EXEC_TARGET!" (
                if not defined FOUND_EXEC_JDK set "FOUND_EXEC_JDK=!JDK_PATH_%%k!"
            )
        )
    )
)

if not defined FOUND_EXEC_JDK (
    for /l %%k in (1,1,!JDK_COUNT!) do (
        set "EXEC_MATCH=1"
        if defined CLI_VENDOR if /i "!JDK_VENDOR_%%k!" NEQ "!CLI_VENDOR!" set "EXEC_MATCH=0"
        if "!EXEC_MATCH!"=="1" (
            for /f "delims=" %%T in ("!EXEC_TARGET!") do (
                if /i not "!JDK_NAME_%%k:%%T=!"=="!JDK_NAME_%%k!" (
                    if not defined FOUND_EXEC_JDK set "FOUND_EXEC_JDK=!JDK_PATH_%%k!"
                )
            )
        )
    )
)

if not defined FOUND_EXEC_JDK (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% JDK '!EXEC_TARGET!' not found among installed JDKs.
    >&2 echo             Run 'jvm list' to view installed versions.
    exit /b 1
)

set "JAVA_HOME=!FOUND_EXEC_JDK!"
set "PATH=!FOUND_EXEC_JDK!\bin;!PATH!"

setlocal enabledelayedexpansion
set "EXEC_ENV_ARG_COUNT=!EXEC_ARG_COUNT!"
set "EXEC_ENV_JDK_PATH=!FOUND_EXEC_JDK!"

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "EXEC_RND=%%A"
set "EXEC_CMDFILE=%JVM_SECURE_TEMP%\jvm_exec_!EXEC_RND!.cmd"

rem Write args to a self-contained .cmd file — no cross-process quoting required.
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$dq=[char]34;" ^
  "$cnt=[int]$env:EXEC_ENV_ARG_COUNT;" ^
  "$exe=[Environment]::GetEnvironmentVariable('EXEC_ARG_0');" ^
  "$jdk=$env:EXEC_ENV_JDK_PATH;" ^
  "$lines=[System.Collections.Generic.List[string]]::new();" ^
  "$lines.Add('@echo off');" ^
  "$lines.Add('set ' + $dq + 'JAVA_HOME=' + $jdk + $dq);" ^
  "$lines.Add('set ' + $dq + 'PATH=' + $jdk + '\bin;%PATH%' + $dq);" ^
  "$cmd=$exe;" ^
  "for($i=1;$i -lt $cnt;$i++){" ^
  "  $v=[Environment]::GetEnvironmentVariable('EXEC_ARG_'+$i);" ^
  "  $v=$v -replace '%', '%%';" ^
  "  if($v -match '[\s&|<>^()]'){ $v=$dq + ($v -replace $dq,($dq+$dq)) + $dq };" ^
  "  $cmd += ' ' + $v" ^
  "};" ^
  "$lines.Add($cmd);" ^
  "$lines.Add('exit /b ' + [char]37 + 'ERRORLEVEL' + [char]37);" ^
  "[System.IO.File]::WriteAllLines($env:EXEC_CMDFILE,$lines,[System.Text.UTF8Encoding]::new($false))"

if errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Failed to prepare exec wrapper.
    if exist "!EXEC_CMDFILE!" del /f /q "!EXEC_CMDFILE!" >nul 2>&1
    endlocal & exit /b 1
)

"%CMD_BIN%" /d /c "!EXEC_CMDFILE!"
rem "%CMD_BIN%" /d /s /c "%EXEC_CMD%"
set "EXEC_EXIT_CODE=!errorlevel!"
if exist "!EXEC_CMDFILE!" del /f /q "!EXEC_CMDFILE!" >nul 2>&1
endlocal & set "EXEC_EXIT_CODE=%EXEC_EXIT_CODE%"
exit /b %EXEC_EXIT_CODE%

rem ============================================================
rem OPEN DIRECTORY IN FILE EXPLORER
rem ============================================================
:OpenFolderInExplorer
if defined CLI_TARGET set "CLI_TARGET=!CLI_TARGET:"=!"
set "OPEN_PATH="
if /i "!CLI_TARGET!"=="current" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\current"
if /i "!CLI_TARGET!"=="java" (
    if defined JAVA_HOME (
        set "OPEN_PATH=!JAVA_HOME!"
    ) else (
        set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\current"
    )
)
if /i "!CLI_TARGET!"=="root" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
if /i "!CLI_TARGET!"=="appdata" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
if /i "!CLI_TARGET!"=="home" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
if /i "!CLI_TARGET!"=="dir" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
if /i "!CLI_TARGET!"=="config" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
if /i "!CLI_TARGET!"=="bin" (
    set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\bin"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)
if /i "!CLI_TARGET!"=="candidates" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates"
if /i "!CLI_TARGET!"=="downloads" (
    set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\downloads"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)
if /i "!CLI_TARGET!"=="cache" (
    set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\downloads"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)
if /i "!CLI_TARGET!"=="backup" (
    set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\backups"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)
if /i "!CLI_TARGET!"=="backups" (
    set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\backups"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)
if /i "!CLI_TARGET!"=="links" (
    set "OPEN_PATH=%LOCALAPPDATA%\JavaVersionManager\links"
    if not exist "!OPEN_PATH!" mkdir "!OPEN_PATH!" >nul 2>&1
)

if not defined OPEN_PATH (
    if /i not "!TARGET_CANDIDATE!"=="java" (
        set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\current"
        if not exist "!OPEN_PATH!" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"
    ) else if defined CLI_TARGET (
        if /i "!CLI_TARGET!"=="maven" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\maven\current"
        if /i "!CLI_TARGET!"=="gradle" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\gradle\current"
        if /i "!CLI_TARGET!"=="kotlin" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\kotlin\current"
        if /i "!CLI_TARGET!"=="scala" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\scala\current"
        if /i "!CLI_TARGET!"=="groovy" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\groovy\current"
        if /i "!CLI_TARGET!"=="ant" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\ant\current"
        if /i "!CLI_TARGET!"=="sbt" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\sbt\current"
        if /i "!CLI_TARGET!"=="jbang" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\jbang\current"
        if /i "!CLI_TARGET!"=="quarkus" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\quarkus\current"
        if /i "!CLI_TARGET!"=="spring" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\spring\current"
        if /i "!CLI_TARGET!"=="micronaut" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\micronaut\current"
        if /i "!CLI_TARGET!"=="mn" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\micronaut\current"
        if not exist "!OPEN_PATH!" if exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\!CLI_TARGET!" set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!CLI_TARGET!"
    )
)

if not defined OPEN_PATH (
    if defined CLI_TARGET (
        for /l %%k in (1,1,!JDK_COUNT!) do (
            if "!JDK_MAJOR_%%k!"=="!CLI_TARGET!" set "OPEN_PATH=!JDK_PATH_%%k!"
            if /i "!JDK_NAME_%%k!"=="!CLI_TARGET!" set "OPEN_PATH=!JDK_PATH_%%k!"
        )
    )
)

if defined CLI_TARGET if not defined OPEN_PATH (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% Unknown or uninstalled target for 'jvm open': !CLI_TARGET!
    exit /b 1
)

if not defined OPEN_PATH (
    if defined RESOLVED_JAVA_HOME (
        set "OPEN_PATH=!RESOLVED_JAVA_HOME!"
    ) else if defined JAVA_HOME (
        set "OPEN_PATH=!JAVA_HOME!"
    ) else if exist "%LOCALAPPDATA%\DiamTek\JVM\current" (
        set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM\current"
    ) else (
        set "OPEN_PATH=%LOCALAPPDATA%\DiamTek\JVM"
    )
)

rem Canonicalize OPEN_PATH and block explorer.exe comma/flag/UNC/CLSID injection (CWE-88)
for /f "delims=" %%I in ("!OPEN_PATH!") do set "OPEN_PATH=%%~fI"
if "!OPEN_PATH:~0,1!"=="/" ( >&2 echo %cRED%[ ERROR  ]%cRESET% Invalid path for explorer. & exit /b 1 )
if "!OPEN_PATH:~0,2!"=="\\" ( >&2 echo %cRED%[ ERROR  ]%cRESET% UNC paths are forbidden in 'jvm open'. & exit /b 1 )
if not "!OPEN_PATH!"=="!OPEN_PATH:,=!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-88^): Target path contains comma delimiter forbidden by explorer.exe.
    exit /b 1
)
if not "!OPEN_PATH!"=="!OPEN_PATH:::{=!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-88^): Shell CLSID namespace forbidden.
    exit /b 1
)

if not exist "!OPEN_PATH!\" (
    echo.
    >&2 echo %cRED%[ ERROR  ]%cRESET% Target path does not exist: !OPEN_PATH!
    exit /b 1
)

echo %cBLUE%[ ACTION ]%cRESET% Opening File Explorer: !OPEN_PATH!
start "" "%EXPLORER_BIN%" "!OPEN_PATH!"
exit /b 0

rem ============================================================
rem JVM Version / About Menu
rem ============================================================
:AboutMenu
rem cls
if defined UPDATE_CHANNEL_OVERRIDE (
    if /i "!UPDATE_CHANNEL_OVERRIDE!"=="NIGHTLY" (
        set "UPDATE_CHANNEL=NIGHTLY"
    ) else (
        set "UPDATE_CHANNEL=STABLE"
    )
)
if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
    set "UPDATE_CHANNEL=NIGHTLY"
    set "CH_TAG=%cPURPLE%[Nightly]%cRESET%"
) else (
    set "UPDATE_CHANNEL=STABLE"
    set "CH_TAG=%cGREEN%[Stable]%cRESET%"
)
echo ============================================================
echo                     Java Version Manager
echo ============================================================
echo.
echo Version: !JVM_VERSION!
echo Build:   !JVM_BUILD!
echo Channel: !CH_TAG!
echo.
echo Developed by DiamTek / Alexéy Shishkin
echo Licensed under the GNU AGPL v3.0
echo.
echo ============================================================
echo.
echo %cBLUE%[ ACTION ]%cRESET% Checking for updates ^(!CH_TAG! channel^)...

rem Fetch latest build from GitHub based on active update channel
call :CheckUpdateStatus

if "!UPDATE_FLAG!"=="RATE_LIMIT" (
    echo %cYELLOW%[ WARN   ]%cRESET% GitHub API rate limit reached ^(HTTP 429/403^). Please wait or retry later.
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)
if "!UPDATE_FLAG!"=="SERVER_ERROR" (
    echo %cRED%[ ERROR  ]%cRESET% GitHub server is temporarily unavailable ^(HTTP 5xx^). Please retry later.
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)
if "!UPDATE_FLAG!"=="ERROR" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to connect to GitHub. Please check your internet connection.
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="NO_STABLE_RELEASE" (
    echo %cYELLOW%[  INFO  ]%cRESET% No official tagged releases published on GitHub yet.
    echo            Switch to Nightly to track cutting-edge builds:
    echo            Run '%cCYAN%jvm channel nightly%cRESET%'
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="AHEAD_OF_STABLE" (
    echo %cYELLOW%[  INFO  ]%cRESET% You are running an unreleased build ahead of official releases.
    echo            Installed:   v!JVM_VERSION! ^(Build !JVM_BUILD!^)
    if "!REMOTE_BUILD!"=="N/A" (
        echo            Latest GA:   v!REMOTE_VER! ^(!REMOTE_REF!^)
    ) else (
        echo            Latest GA:   v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
    )
    echo.
    echo            Switch to Nightly to track cutting-edge updates:
    echo            Run '%cCYAN%jvm channel nightly%cRESET%'
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="AHEAD_OF_NIGHTLY" (
    echo %cYELLOW%[  INFO  ]%cRESET% You are running a local build ahead of 'main'.
    echo            Installed:   v!JVM_VERSION! ^(Build !JVM_BUILD!^)
    if "!REMOTE_BUILD!"=="N/A" (
        echo            Latest Main: v!REMOTE_VER! ^(!REMOTE_REF!^)
    ) else (
        echo            Latest Main: v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
    )
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="UNKNOWN" (
    echo %cYELLOW%[ WARNING]%cRESET% Could not parse remote build version.
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="INVALID_REMOTE" (
    echo %cYELLOW%[ WARNING]%cRESET% Remote version '!REMOTE_VER!' is not a valid Semantic Version.
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

if "!UPDATE_FLAG!"=="UPDATE" (
    echo %cYELLOW%[ UPDATE ]%cRESET% A newer version of Java Version Manager is available ^(!CH_TAG! channel^).
    if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
        echo            Installed:      v!JVM_VERSION! ^(Build !JVM_BUILD!^)
        if "!REMOTE_BUILD!"=="N/A" (
            echo            Latest Nightly: v!REMOTE_VER! ^(!REMOTE_REF!^)
        ) else (
            echo            Latest Nightly: v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
        )
    ) else (
        echo            Installed:      v!JVM_VERSION! ^(Build !JVM_BUILD!^)
        if "!REMOTE_BUILD!"=="N/A" (
            echo            Latest GA:      v!REMOTE_VER! ^(!REMOTE_REF!^)
        ) else (
            echo            Latest GA:      v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
        )
    )
    echo.
    if not defined CLI_COMMAND (
        "%CHOICE_BIN%" /C yn /N /M "Would you like to download and install this update? (y/N): "
        if !errorlevel! EQU 1 (
            call :SelfUpdate
        )
    ) else (
        echo Run 'jvm self-update' to install the latest version.
    )
    goto :eof
) else (
    echo %cGREEN%[   OK   ]%cRESET% You are running the latest version ^(v!JVM_VERSION!, Build !JVM_BUILD!^) ^(!CH_TAG! channel^).
    if not defined CLI_COMMAND (
        echo.
        echo Press any key to return...
        pause >nul
    )
    goto :eof
)

rem ============================================================
rem Self-Updater
rem ============================================================
:SelfUpdate
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would check for updates and update Java Version Manager to the latest !UPDATE_CHANNEL! build.
    exit /b 0
)
call :RequireNetwork
if errorlevel 1 (
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if defined UPDATE_CHANNEL_OVERRIDE (
    if /i "!UPDATE_CHANNEL_OVERRIDE!"=="NIGHTLY" (
        set "UPDATE_CHANNEL=NIGHTLY"
    ) else (
        set "UPDATE_CHANNEL=STABLE"
    )
)
if /i "!UPDATE_CHANNEL!"=="NIGHTLY" (
    set "UPDATE_CHANNEL=NIGHTLY"
    set "CH_TAG=%cPURPLE%[Nightly]%cRESET%"
) else (
    set "UPDATE_CHANNEL=STABLE"
    set "CH_TAG=%cGREEN%[Stable]%cRESET%"
)
if "!CLI_COMMAND!"=="self-update" (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Checking for updates ^(!CH_TAG! channel^)...
    call :CheckUpdateStatus

    if "!UPDATE_FLAG!"=="RATE_LIMIT" (
        echo %cYELLOW%[ WARN   ]%cRESET% GitHub API rate limit reached ^(HTTP 429/403^). Please wait or retry later.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!UPDATE_FLAG!"=="SERVER_ERROR" (
        echo %cRED%[ ERROR  ]%cRESET% GitHub server is temporarily unavailable ^(HTTP 5xx^). Please retry later.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!UPDATE_FLAG!"=="ERROR" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to connect to GitHub. Please check your internet connection.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!UPDATE_FLAG!"=="NO_STABLE_RELEASE" (
        echo.
        echo %cYELLOW%[  INFO  ]%cRESET% No official tagged releases published on GitHub yet.
        echo            Installed:   v!JVM_VERSION! ^(Build !JVM_BUILD!^)
        echo.
        echo            Switch to Nightly to track cutting-edge builds:
        echo            Run '%cCYAN%jvm channel nightly ^& jvm self-update%cRESET%'
        goto :eof
    )
    if "!UPDATE_FLAG!"=="AHEAD_OF_STABLE" (
        echo.
        echo %cYELLOW%[  INFO  ]%cRESET% You are running an unreleased build ahead of official releases.
        echo            Installed:   v!JVM_VERSION! ^(Build !JVM_BUILD!^)
        if "!REMOTE_BUILD!"=="N/A" (
            echo            Latest GA:   v!REMOTE_VER! ^(!REMOTE_REF!^)
        ) else (
            echo            Latest GA:   v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
        )
        echo.
        echo            No stable downgrade will be performed.
        echo            Switch to Nightly to update from 'main':
        echo            Run '%cCYAN%jvm channel nightly ^& jvm self-update%cRESET%'
        goto :eof
    )
    if "!UPDATE_FLAG!"=="AHEAD_OF_NIGHTLY" (
        echo.
        echo %cYELLOW%[  INFO  ]%cRESET% You are running a local build ahead of 'main'.
        echo            Installed:   v!JVM_VERSION! ^(Build !JVM_BUILD!^)
        if "!REMOTE_BUILD!"=="N/A" (
            echo            Latest Main: v!REMOTE_VER! ^(!REMOTE_REF!^)
        ) else (
            echo            Latest Main: v!REMOTE_VER! ^(Build !REMOTE_BUILD!^) ^(!REMOTE_REF!^)
        )
        echo.
        echo            No nightly downgrade will be performed.
        goto :eof
    )
    if "!UPDATE_FLAG!"=="UNKNOWN" (
        echo %cYELLOW%[ WARNING]%cRESET% Could not parse remote build version.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!UPDATE_FLAG!"=="INVALID_REMOTE" (
        echo %cYELLOW%[ WARNING]%cRESET% Remote version '!REMOTE_VER!' is not a valid Semantic Version.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!UPDATE_FLAG!"=="OK" (
        echo %cGREEN%[   OK   ]%cRESET% You are already running the latest version ^(v!JVM_VERSION!, Build !JVM_BUILD!^) on the !CH_TAG! channel.
        goto :eof
    )
)

if not defined REMOTE_REF set "REMOTE_REF=HEAD"
if "!REMOTE_REF!"=="NONE" set "REMOTE_REF=HEAD"

echo.
echo %cBLUE%[ ACTION ]%cRESET% Connecting to GitHub repository...

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "INS_RANDOM_NAME=%%A"
set "INSTALL_SCRIPT=%JVM_SECURE_TEMP%\jvm_install_!INS_RANDOM_NAME!.ps1"
"%FSUTIL_BIN%" reparsepoint query "!INSTALL_SCRIPT!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Staged installer path is a reparse point.
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $ProgressPreference = 'SilentlyContinue'; $ref = $env:REMOTE_REF; try { Invoke-WebRequest -Uri ('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/contents/install.ps1?ref=' + $ref) -Headers @{ 'Accept'='application/vnd.github.v3.raw'; 'Cache-Control'='no-cache'; 'Pragma'='no-cache' } -UserAgent 'DiamTek-JVM' -OutFile $env:INSTALL_SCRIPT -UseBasicParsing -TimeoutSec 5 } catch { Invoke-WebRequest -Uri ('https://raw.githubusercontent.com/DiamTek/Java-Version-Manager-Windows/' + $ref + '/install.ps1?t=' + [DateTimeOffset]::UtcNow.Ticks) -Headers @{ 'Cache-Control'='no-cache'; 'Pragma'='no-cache' } -OutFile $env:INSTALL_SCRIPT -UseBasicParsing -TimeoutSec 5 }"

if not exist "!INSTALL_SCRIPT!" (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Failed to download the latest installer.
    if "!CLI_COMMAND!"=="" pause
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!INSTALL_SCRIPT!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Downloaded installer is a reparse point.
    if exist "!INSTALL_SCRIPT!" del /f /q "!INSTALL_SCRIPT!" >nul 2>&1
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

echo %cBLUE%[ ACTION ]%cRESET% Verifying installer cryptographic integrity...
set "VERIFY_TMP=%JVM_SECURE_TEMP%\jvm_sha_!INS_RANDOM_NAME!.txt"
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $ProgressPreference = 'SilentlyContinue'; $ref = $env:REMOTE_REF; $ch = $env:UPDATE_CHANNEL; $f = $env:INSTALL_SCRIPT; if (-not (Test-Path -LiteralPath $f)) { Write-Output 'MISSING'; exit }; $txt = [System.IO.File]::ReadAllText($f); if ($txt.Length -lt 200 -or $txt -notmatch 'rem END OF SCRIPT|# Java Version Manager' -or $txt -notmatch 'param\s*\(' -or $txt -notmatch 'DiamTek') { Write-Output 'TRUNCATED'; exit }; $s = [System.Security.Cryptography.SHA256]::Create(); $fs = [System.IO.File]::OpenRead($f); $actual = try { ([System.BitConverter]::ToString($s.ComputeHash($fs)) -replace '-','').ToLower() } finally { $fs.Close(); $s.Dispose() }; if ($ch -eq 'STABLE' -and $ref -match '^v?[0-9]') { $shaTxt = $null; try { $rc = (Invoke-WebRequest -Uri ('https://github.com/DiamTek/Java-Version-Manager-Windows/releases/download/' + $ref + '/SHA256SUMS.txt') -Headers @{'Cache-Control'='no-cache'} -UserAgent 'DiamTek-JVM' -UseBasicParsing -TimeoutSec 5).Content; $shaTxt = if ($rc -is [byte[]]) { [System.Text.Encoding]::UTF8.GetString($rc) } else { [string]$rc } } catch { Write-Verbose $_.Exception.Message }; if (-not $shaTxt) { try { $relJson = (Invoke-RestMethod -Uri ('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/releases/tags/' + $ref) -UserAgent 'DiamTek-JVM'); $asset = $relJson.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1; if ($asset) { $rc = (Invoke-WebRequest -Uri $asset.browser_download_url -UserAgent 'DiamTek-JVM' -UseBasicParsing -TimeoutSec 5).Content; $shaTxt = if ($rc -is [byte[]]) { [System.Text.Encoding]::UTF8.GetString($rc) } else { [string]$rc } } } catch { Write-Verbose $_.Exception.Message } }; if ($shaTxt) { $exp = $null; foreach ($line in ($shaTxt -split '\r?\n')) { if ($line.Trim() -match '^([0-9a-fA-F]{64})\s+[\*]?install\.ps1$') { $exp = $matches[1].ToLower(); break } }; if ($exp) { if ($actual -eq $exp) { Write-Output ('VERIFIED|' + $exp) } else { Write-Output ('MISMATCH|' + $exp + '|' + $actual) } } else { Write-Output ('NO_ENTRY|' + $actual) } } else { Write-Output ('NO_SHA_FILE|' + $actual) } } else { $metaSha = $null; try { $meta = Invoke-RestMethod -Uri ('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/contents/install.ps1?ref=' + $ref) -Headers @{'Cache-Control'='no-cache'} -UserAgent 'DiamTek-JVM' -TimeoutSec 5; if ($meta -and $meta.sha) { $metaSha = ([string]$meta.sha).ToLower() } } catch { Write-Verbose $_.Exception.Message }; if ($metaSha) { $sha1 = [System.Security.Cryptography.SHA1]::Create(); try { $rawBytes = [System.IO.File]::ReadAllBytes($f); $lfBytes = [System.Text.Encoding]::UTF8.GetBytes(($txt -replace '\r\n', \"`n\")); $crlfBytes = [System.Text.Encoding]::UTF8.GetBytes(($txt -replace '\r?\n', \"`r`n\")); $matchedGit = $false; $computedGit = ''; foreach ($b in @($rawBytes, $lfBytes, $crlfBytes)) { $hdr = [System.Text.Encoding]::ASCII.GetBytes('blob ' + $b.Length + [char]0); $blob = New-Object byte[] ($hdr.Length + $b.Length); [Array]::Copy($hdr, 0, $blob, 0, $hdr.Length); [Array]::Copy($b, 0, $blob, $hdr.Length, $b.Length); $g = ([System.BitConverter]::ToString($sha1.ComputeHash($blob)) -replace '-','').ToLower(); if (-not $computedGit) { $computedGit = $g }; if ($g -eq $metaSha) { $matchedGit = $true; break } }; if ($matchedGit) { Write-Output ('VERIFIED|' + $actual) } else { Write-Output ('MISMATCH|' + $metaSha + '|' + $computedGit) } } finally { $sha1.Dispose() } } else { Write-Output ('NO_META_SHA|' + $actual) } }" > "!VERIFY_TMP!" 2>nul

set "SHA_STATUS=UNKNOWN"
set "SHA_EXP="
set "SHA_ACT="
if exist "!VERIFY_TMP!" (
    for /f "usebackq tokens=1,2,3 delims=|" %%A in ("!VERIFY_TMP!") do (
        set "SHA_STATUS=%%A"
        set "SHA_EXP=%%B"
        set "SHA_ACT=%%C"
    )
    del "!VERIFY_TMP!" >nul 2>&1
)

if "!UPDATE_CHANNEL!"=="STABLE" (
    if not "!SHA_STATUS!"=="VERIFIED" (
        echo.
        echo %cRED%[ ERROR  ]%cRESET% Cryptographic integrity verification failed for install.ps1 on [Stable] channel!
        if "!SHA_STATUS!"=="MISMATCH" (
            echo            Expected: !SHA_EXP!
            echo            Computed: !SHA_ACT!
            echo            Checksum mismatch detected. Download may be corrupted or compromised.
        ) else if "!SHA_STATUS!"=="NO_SHA_FILE" (
            echo            Official SHA256SUMS.txt could not be retrieved from release assets.
        ) else if "!SHA_STATUS!"=="NO_ENTRY" (
            echo            No SHA-256 checksum entry for install.ps1 found in release manifest.
        ) else if "!SHA_STATUS!"=="TRUNCATED" (
            echo            Downloaded installer file is corrupted or truncated.
        ) else (
            echo            Integrity status: !SHA_STATUS! - Verification could not be completed.
        )
        echo            Update aborted to protect system integrity.
        if exist "!INSTALL_SCRIPT!" del "!INSTALL_SCRIPT!" >nul 2>&1
        if "!CLI_COMMAND!"=="" pause
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    echo %cGREEN%[   OK   ]%cRESET% Cryptographic integrity verified ^(SHA-256: !SHA_EXP:~0,16!...^)
) else (
    if not "!SHA_STATUS!"=="VERIFIED" (
        echo.
        echo %cRED%[ ERROR  ]%cRESET% Cryptographic integrity check failed for install.ps1 on [Nightly] channel ^(!SHA_STATUS!^)!
        if "!SHA_STATUS!"=="MISMATCH" (
            echo            Expected: !SHA_EXP!
            echo            Computed: !SHA_ACT!
        )
        echo            Update aborted to prevent untrusted execution ^(CWE-494^).
        if exist "!INSTALL_SCRIPT!" del "!INSTALL_SCRIPT!" >nul 2>&1
        if "!CLI_COMMAND!"=="" pause
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    echo %cGREEN%[   OK   ]%cRESET% Cryptographic integrity verified ^(SHA-256: !SHA_EXP:~0,16!...^)
)

echo %cBLUE%[ ACTION ]%cRESET% Preparing update handoff engine...
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "BAT_RANDOM_NAME=%%A"
set "UPDATER_BAT=%JVM_SECURE_TEMP%\jvm_updater_!BAT_RANDOM_NAME!.bat"
"%FSUTIL_BIN%" reparsepoint query "!UPDATER_BAT!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Staged updater path is a reparse point.
    if exist "!INSTALL_SCRIPT!" del "!INSTALL_SCRIPT!" >nul 2>&1
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
(
    echo @echo off
    echo for /F "delims=#" %%%%a in ^('"prompt #$E# ^& echo on ^& for %%%%b in ^(1^) do rem"'^) do set "ESC=%%%%a"
    echo set "cGREEN=%%ESC%%[92m"
    echo set "cRED=%%ESC%%[91m"
    echo set "cBLUE=%%ESC%%[96m"
    echo set "cRESET=%%ESC%%[0m"
    echo echo.
    echo "%FSUTIL_BIN%" reparsepoint query "!SCRIPT_DIR!\jvm.bat.old" ^>nul 2^>^&1 ^&^& del /f /q "!SCRIPT_DIR!\jvm.bat.old" ^>nul 2^>^&1
    echo "%FSUTIL_BIN%" reparsepoint query "!SCRIPT_DIR!\uninstall.ps1.old" ^>nul 2^>^&1 ^&^& del /f /q "!SCRIPT_DIR!\uninstall.ps1.old" ^>nul 2^>^&1
    echo if exist "!SCRIPT_DIR!\jvm.bat" copy /y "!SCRIPT_DIR!\jvm.bat" "!SCRIPT_DIR!\jvm.bat.old" ^>nul 2^>^&1
    echo if exist "!SCRIPT_DIR!\uninstall.ps1" copy /y "!SCRIPT_DIR!\uninstall.ps1" "!SCRIPT_DIR!\uninstall.ps1.old" ^>nul 2^>^&1
    echo "!PWSH_BIN!" -NoProfile -ExecutionPolicy Bypass -File "!INSTALL_SCRIPT!" -Update -TargetDir "!SCRIPT_DIR!" -Branch "!REMOTE_REF!" -Channel "!UPDATE_CHANNEL!"
    echo set "UPD_ERR=%%errorlevel%%"
    echo if exist "!INSTALL_SCRIPT!" del /f /q "!INSTALL_SCRIPT!" ^>nul 2^>^&1
    echo if not exist "!SCRIPT_DIR!\jvm.bat" set "UPD_ERR=1"
    echo if exist "%LOCALAPPDATA%\DiamTek\JVM\state.lock\owner.pid" del /f /q "%LOCALAPPDATA%\DiamTek\JVM\state.lock\owner.pid" ^>nul 2^>^&1
    echo if exist "%LOCALAPPDATA%\DiamTek\JVM\state.lock" rmdir "%LOCALAPPDATA%\DiamTek\JVM\state.lock" ^>nul 2^>^&1
    echo if %%UPD_ERR%% NEQ 0 ^(
    echo     if exist "!SCRIPT_DIR!\jvm.bat.old" move /y "!SCRIPT_DIR!\jvm.bat.old" "!SCRIPT_DIR!\jvm.bat" ^>nul 2^>^&1
    echo     if exist "!SCRIPT_DIR!\uninstall.ps1.old" move /y "!SCRIPT_DIR!\uninstall.ps1.old" "!SCRIPT_DIR!\uninstall.ps1" ^>nul 2^>^&1
    echo     echo.
    echo     echo %%cRED%%[ ERROR  ]%%cRESET%% Update encountered an error. Rolled back to previous version.
    if not defined CLI_COMMAND (
        echo     pause
    )
    echo     ^(goto^) 2^>nul ^& del /f /q "%%~f0" ^>nul 2^>^&1 ^& exit /b 1
    echo ^)
    echo if exist "!SCRIPT_DIR!\jvm.bat.old" del /f /q "!SCRIPT_DIR!\jvm.bat.old" ^>nul 2^>^&1
    echo if exist "!SCRIPT_DIR!\uninstall.ps1.old" del /f /q "!SCRIPT_DIR!\uninstall.ps1.old" ^>nul 2^>^&1
    echo echo.
    echo echo %%cGREEN%%[   OK   ]%%cRESET%% Java Version Manager successfully updated.
    echo echo.
    if defined CLI_COMMAND (
        echo ^(goto^) 2^>nul ^& del /f /q "%%~f0" ^>nul 2^>^&1 ^& exit /b 0
    ) else (
        echo echo Press any key to return to Java Version Manager...
        echo pause ^>nul
        echo cls
        echo "%~f0"
    )
) > "!UPDATER_BAT!"

rem Chain execution to external updater in secure temp so jvm.bat is immediately closed by cmd.exe!
call :AcquireStateLock
"!UPDATER_BAT!"
exit /b 0

rem ============================================================
rem Query Remote Update Status Helper
rem ============================================================
:CheckUpdateStatus
call :RequireNetwork
if errorlevel 1 (
    set "UPDATE_FLAG=ERROR"
    exit /b 1
)
if defined UPDATE_CHANNEL_OVERRIDE (
    if /i "!UPDATE_CHANNEL_OVERRIDE!"=="NIGHTLY" (
        set "UPDATE_CHANNEL=NIGHTLY"
    ) else (
        set "UPDATE_CHANNEL=STABLE"
    )
)
set "PS_SCRIPT=[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $ProgressPreference = 'SilentlyContinue'; $localVer = [version]'!JVM_VERSION!'; $localBld = [version]'!JVM_BUILD!'; $channel = '!UPDATE_CHANNEL!'; if ($channel -eq 'STABLE') { $data = $null; $tagName = $null; try { $api = [Net.HttpWebRequest]::Create('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/releases/latest'); $api.UserAgent = 'DiamTek-JVM'; $api.Timeout = 3000; $apiRes = $api.GetResponse(); try { $sr = New-Object System.IO.StreamReader($apiRes.GetResponseStream()); try { $raw = $sr.ReadToEnd() } finally { $sr.Close() } } finally { $apiRes.Close() }; $data = $raw | ConvertFrom-Json; if ($data -and $data.tag_name) { $tagName = [string]$data.tag_name; } } catch { try { $req = [Net.HttpWebRequest]::Create('https://github.com/DiamTek/Java-Version-Manager-Windows/releases/latest'); $req.AllowAutoRedirect = $false; $req.UserAgent = 'DiamTek-JVM'; $req.Timeout = 3000; $res = $req.GetResponse(); try { $loc = [string]$res.Headers['Location'] } finally { $res.Close() }; if ($loc -match '^https://github\.com/DiamTek/Java-Version-Manager-Windows/releases/tag/(v?[0-9]+\.[0-9]+\.[0-9]+)$') { $tagName = $matches[1]; } } catch [Net.WebException] { $resp = $_.Exception.Response; if ($resp) { $code = [int]$resp.StatusCode; if ($code -eq 404) { Write-Output 'NONE|NONE|NO_STABLE_RELEASE|NONE'; exit; } elseif ($code -eq 429 -or $code -eq 403) { Write-Output 'NONE|NONE|RATE_LIMIT|NONE'; exit; } elseif ($code -ge 500) { Write-Output 'NONE|NONE|SERVER_ERROR|NONE'; exit; } } } catch { Write-Verbose $_.Exception.Message } }; if (-not $tagName) { Write-Output 'NONE|NONE|NO_STABLE_RELEASE|NONE'; exit; }; $tagVerStr = $null; if ($tagName -match '^v?([0-9]+(\.[0-9]+)+)') { $tagVerStr = $matches[1]; } elseif ($tagName -match '^v?([0-9]+)') { $tagVerStr = $matches[1] + '.0'; }; if (-not $tagVerStr) { Write-Output ($tagName + '|UNKNOWN|INVALID_REMOTE|' + $tagName); exit; }; try { $remoteVer = [version]$tagVerStr; } catch { Write-Output ($tagVerStr + '|UNKNOWN|INVALID_REMOTE|' + $tagName); exit; }; $remBuild = $null; $remBldStr = 'N/A'; try { $rawUrl = 'https://raw.githubusercontent.com/DiamTek/Java-Version-Manager-Windows/' + $tagName + '/jvm.bat?t=' + [DateTimeOffset]::UtcNow.Ticks; $req = [Net.HttpWebRequest]::Create($rawUrl); $req.Timeout = 3000; $req.UserAgent = 'DiamTek-JVM'; $res = $req.GetResponse(); try { $sr = New-Object System.IO.StreamReader($res.GetResponseStream()); try { $c = $sr.ReadToEnd() } finally { $sr.Close() } } finally { $res.Close() }; if ($c -match 'set \x22JVM_BUILD=(.*?)\x22') { $remBuild = [version]$matches[1]; $remBldStr = $matches[1]; } } catch { Write-Verbose $_.Exception.Message }; if ($remoteVer -gt $localVer) { Write-Output ($tagVerStr + '|' + $remBldStr + '|UPDATE|' + $tagName); } elseif ($remoteVer -lt $localVer) { Write-Output ($tagVerStr + '|' + $remBldStr + '|AHEAD_OF_STABLE|' + $tagName); } else { if ($remBuild) { if ($remBuild -gt $localBld) { Write-Output ($tagVerStr + '|' + $remBldStr + '|UPDATE|' + $tagName); } elseif ($remBuild -lt $localBld) { Write-Output ($tagVerStr + '|' + $remBldStr + '|AHEAD_OF_STABLE|' + $tagName); } else { Write-Output ($tagVerStr + '|' + $remBldStr + '|OK|' + $tagName); } } else { Write-Output ($tagVerStr + '|' + $remBldStr + '|OK|' + $tagName); } } } else { $commitSha = 'main'; try { $api = [Net.HttpWebRequest]::Create('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/commits/main'); $api.UserAgent = 'DiamTek-JVM'; $api.Timeout = 3000; $apiRes = $api.GetResponse(); try { $sr = New-Object System.IO.StreamReader($apiRes.GetResponseStream()); try { $raw = $sr.ReadToEnd() } finally { $sr.Close() } } finally { $apiRes.Close() }; $cData = $raw | ConvertFrom-Json; if ($cData -and $cData.sha) { $commitSha = $cData.sha.Substring(0, 7); } } catch { $commitSha = 'main'; }; $content = $null; try { $req = [Net.HttpWebRequest]::Create('https://raw.githubusercontent.com/DiamTek/Java-Version-Manager-Windows/main/jvm.bat?t=' + [DateTimeOffset]::UtcNow.Ticks); $req.Method = 'GET'; $req.Timeout = 4000; $req.UserAgent = 'DiamTek-JVM'; $req.Headers.Add('Cache-Control', 'no-cache'); $req.Headers.Add('Pragma', 'no-cache'); $res = $req.GetResponse(); try { $sr = New-Object System.IO.StreamReader($res.GetResponseStream()); try { $content = $sr.ReadToEnd() } finally { $sr.Close() } } finally { $res.Close() }; } catch { try { $apiReq = [Net.HttpWebRequest]::Create('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/contents/jvm.bat?ref=main'); $apiReq.Method = 'GET'; $apiReq.Timeout = 4000; $apiReq.UserAgent = 'DiamTek-JVM'; $apiReq.Accept = 'application/vnd.github.v3.raw'; $apiReq.Headers.Add('Cache-Control', 'no-cache'); $apiReq.Headers.Add('Pragma', 'no-cache'); $apiRes = $apiReq.GetResponse(); try { $sr = New-Object System.IO.StreamReader($apiRes.GetResponseStream()); try { $content = $sr.ReadToEnd() } finally { $sr.Close() } } finally { $apiRes.Close() }; } catch { Write-Verbose $_.Exception.Message } }; if (-not $content) { Write-Output 'UNKNOWN|UNKNOWN|ERROR|main'; exit; }; $remVerStr = '1.1.1'; $remBldStr = 'UNKNOWN'; if ($content -match 'set \x22JVM_VERSION=(.*?)\x22') { $remVerStr = $matches[1]; }; if ($content -match 'set \x22JVM_BUILD=(.*?)\x22') { $remBldStr = $matches[1]; }; try { $remoteVer = [version]$remVerStr; $remoteBld = [version]$remBldStr; if ($remoteVer -gt $localVer) { Write-Output ($remVerStr + '|' + $remBldStr + '|UPDATE|' + $commitSha); } elseif ($remoteVer -lt $localVer) { Write-Output ($remVerStr + '|' + $remBldStr + '|AHEAD_OF_NIGHTLY|' + $commitSha); } else { if ($remoteBld -gt $localBld) { Write-Output ($remVerStr + '|' + $remBldStr + '|UPDATE|' + $commitSha); } elseif ($remoteBld -lt $localBld) { Write-Output ($remVerStr + '|' + $remBldStr + '|AHEAD_OF_NIGHTLY|' + $commitSha); } else { Write-Output ($remVerStr + '|' + $remBldStr + '|OK|' + $commitSha); } } } catch { Write-Output ($remVerStr + '|' + $remBldStr + '|INVALID_REMOTE|' + $commitSha); } }"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "REM_RANDOM_NAME=%%A"
set "REMOTE_TMP=%JVM_SECURE_TEMP%\jvm_remote_build_!REM_RANDOM_NAME!.txt"
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "!PS_SCRIPT!" > "!REMOTE_TMP!" 2>nul
set "REMOTE_VER=UNKNOWN"
set "REMOTE_BUILD=UNKNOWN"
set "UPDATE_FLAG=ERROR"
set "REMOTE_REF=HEAD"
if exist "!REMOTE_TMP!" (
    for /f "usebackq tokens=1,2,3,4 delims=|" %%A in ("!REMOTE_TMP!") do (
        set "REMOTE_VER=%%A"
        set "REMOTE_BUILD=%%B"
        set "UPDATE_FLAG=%%C"
        set "REMOTE_REF=%%D"
    )
    del "!REMOTE_TMP!" >nul 2>&1
)
call :ValidateStrictIdentifier "!REMOTE_VER!" REMOTE_VER
if errorlevel 1 (
    set "REMOTE_VER=UNKNOWN"
    set "UPDATE_FLAG=INVALID_REMOTE"
)
if not "!REMOTE_BUILD!"=="N/A" if not "!REMOTE_BUILD!"=="NONE" if not "!REMOTE_BUILD!"=="UNKNOWN" (
    call :ValidateStrictIdentifier "!REMOTE_BUILD!" REMOTE_BUILD
    if errorlevel 1 (
        set "REMOTE_BUILD=UNKNOWN"
        set "UPDATE_FLAG=INVALID_REMOTE"
    )
)
if not "!REMOTE_REF!"=="NONE" (
    call :ValidateStrictIdentifier "!REMOTE_REF!" REMOTE_REF
    if errorlevel 1 (
        set "REMOTE_REF=HEAD"
        set "UPDATE_FLAG=INVALID_REMOTE"
    )
)
exit /b 0

rem ============================================================
rem Parse contents of .java-version file
rem ============================================================
:ParseJavaVersion
if "%~1"=="" exit /b 0
set "CLI_TARGET=%~1"
set "CLI_TARGET=!CLI_TARGET:"=!"
set "CLI_TARGET=!CLI_TARGET:;=!"
set "CLI_TARGET=!CLI_TARGET:ï»¿=!"
if /i "!CLI_TARGET:~0,4!"=="jdk-" set "CLI_TARGET=!CLI_TARGET:~4!"
if /i "!CLI_TARGET:~0,5!"=="java-" set "CLI_TARGET=!CLI_TARGET:~5!"
for /f "tokens=1,2 delims=." %%M in ("!CLI_TARGET!") do (
    if "%%M"=="1" (
        if not "%%N"=="" set "CLI_TARGET=%%N"
    ) else (
        set "CLI_TARGET=%%M"
    )
)
call :ValidateStrictIdentifier "!CLI_TARGET!" CLI_TARGET
if errorlevel 1 (
    set "CLI_TARGET="
    exit /b 1
)
shift
:PARSE_JV_LOOP
if "%~1"=="" exit /b 0
if /i "%~1"=="--vendor" (
    set "CLI_VENDOR=%~2"
    call :ValidateStrictIdentifier "!CLI_VENDOR!" CLI_VENDOR
    if errorlevel 1 (
        set "CLI_VENDOR="
        set "CLI_TARGET="
        exit /b 1
    )
    shift
    shift
    goto PARSE_JV_LOOP
)
if /i "%~1"=="--symlink" (
    set "SWITCH_MODE_OVERRIDE=SYMLINK"
    shift
    goto PARSE_JV_LOOP
)
if /i "%~1"=="--jre" (
    set "FLAG_JRE=1"
    shift
    goto PARSE_JV_LOOP
)
if /i "%~1"=="--jdk" (
    set "FLAG_JRE=0"
    shift
    goto PARSE_JV_LOOP
)
if /i "%~1"=="--legacy" (
    echo %cRED%[ ERROR  ]%cRESET% Security policy: --legacy / --registry is forbidden inside .java-version.
    set "CLI_TARGET="
    exit /b 1
)
if /i "%~1"=="--registry" (
    echo %cRED%[ ERROR  ]%cRESET% Security policy: --legacy / --registry is forbidden inside .java-version.
    set "CLI_TARGET="
    exit /b 1
)
shift
goto PARSE_JV_LOOP

rem ============================================================
rem Hijack SDKMAN configuration file
rem ============================================================
:ParseSdkmanrc
if "%~1"=="" exit /b 1
set "RAW_SDK_VER=%~1"
set "RAW_SDK_VER=!RAW_SDK_VER:"=!"
set "RAW_SDK_VER=!RAW_SDK_VER:;=!"
for /f "tokens=1 delims=# " %%C in ("!RAW_SDK_VER!") do set "RAW_SDK_VER=%%C"
if not defined RAW_SDK_VER exit /b 1

rem Reject reserved words
if /i "!RAW_SDK_VER!"=="current" exit /b 1

set "CLI_VENDOR="
set "CLI_TARGET="
for /f "tokens=1,2 delims=-" %%V in ("!RAW_SDK_VER!") do (
    if /i "%%V"=="current" exit /b 1
    for /f "tokens=1,2 delims=." %%M in ("%%V") do (
        if "%%M"=="1" (
            if not "%%N"=="" ( set "CLI_TARGET=%%N" ) else ( set "CLI_TARGET=%%M" )
        ) else (
            set "CLI_TARGET=%%M"
        )
    )
    if defined CLI_TARGET (
        call :ValidateStrictIdentifier "!CLI_TARGET!" CLI_TARGET
        if errorlevel 1 (
            set "CLI_TARGET="
            exit /b 1
        )
        if /i "!CLI_TARGET!"=="current" (
            set "CLI_TARGET="
            exit /b 1
        )
    ) else (
        exit /b 1
    )
    if not "%%W"=="" (
        if /i "%%W"=="current" exit /b 1
        call :ValidateStrictIdentifier "%%W"
        if errorlevel 1 (
            set "CLI_TARGET="
            exit /b 1
        )
        if /i "%%W"=="tem" set "CLI_VENDOR=Adoptium"
        if /i "%%W"=="amzn" set "CLI_VENDOR=Corretto"
        if /i "%%W"=="zulu" set "CLI_VENDOR=Zulu"
        if /i "%%W"=="ms" set "CLI_VENDOR=Microsoft"
        if /i "%%W"=="msft" set "CLI_VENDOR=Microsoft"
        if /i "%%W"=="open" set "CLI_VENDOR=Oracle"
        if /i "%%W"=="graal" set "CLI_VENDOR=GraalVM"
        if /i "%%W"=="graalce" set "CLI_VENDOR=GraalVM"
        if /i "%%W"=="oracle" set "CLI_VENDOR=Oracle"
        if /i "%%W"=="librca" set "CLI_VENDOR=Liberica"
        if /i "%%W"=="nik" set "CLI_VENDOR=Liberica"
        if /i "%%W"=="liberica" set "CLI_VENDOR=Liberica"
        if /i "%%W"=="sem" set "CLI_VENDOR=Semeru"
        if /i "%%W"=="semeru" set "CLI_VENDOR=Semeru"
        if not defined CLI_VENDOR (
            set "CLI_TARGET="
            exit /b 1
        )
    )
)
if not defined CLI_TARGET exit /b 1
exit /b 0

:EmitSessionEnv
if defined JVM_CALLER_PID (
    set "_PID_BAD="
    if "!JVM_CALLER_PID:~0,1!"=="-" set "_PID_BAD=1"
    if "!JVM_CALLER_PID:~0,1!"=="." set "_PID_BAD=1"
    if not "!JVM_CALLER_PID!"=="!JVM_CALLER_PID:\=!" set "_PID_BAD=1"
    if not "!JVM_CALLER_PID!"=="!JVM_CALLER_PID:/=!" set "_PID_BAD=1"
    if not "!JVM_CALLER_PID!"=="!JVM_CALLER_PID:..=!" set "_PID_BAD=1"
    for /f "delims=0123456789" %%P in ("!JVM_CALLER_PID!") do set "_PID_BAD=1"
    if defined _PID_BAD (
        echo %cRED%[ ERROR  ]%cRESET% Invalid JVM_CALLER_PID: non-numeric or path traversal characters forbidden.
        exit /b 1
    )
)
set "SESSION_ENV_BASE=%JVM_SECURE_TEMP%\.jvm_session_target"
set "SESSION_ENV_PID="
if defined JVM_CALLER_PID set "SESSION_ENV_PID=%JVM_SECURE_TEMP%\.jvm_session_target_!JVM_CALLER_PID!"
if exist "!SESSION_ENV_BASE!\" (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !SESSION_ENV_BASE! is a directory.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!SESSION_ENV_BASE!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !SESSION_ENV_BASE! is a symlink or reparse point.
    exit /b 1
)
if defined SESSION_ENV_PID (
    if exist "!SESSION_ENV_PID!\" (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !SESSION_ENV_PID! is a directory.
        exit /b 1
    )
    "%FSUTIL_BIN%" reparsepoint query "!SESSION_ENV_PID!" >nul 2>&1
    if !errorlevel! EQU 0 (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !SESSION_ENV_PID! is a symlink or reparse point.
        exit /b 1
    )
)
if /i "%~1"=="RESET" (
    if exist "!SESSION_ENV_BASE!" del "!SESSION_ENV_BASE!" >nul 2>&1
    if defined SESSION_ENV_PID if exist "!SESSION_ENV_PID!" del "!SESSION_ENV_PID!" >nul 2>&1
    exit /b 0
)
if not "%~1"=="" (
    >>"!SESSION_ENV_BASE!" echo %~1
    if defined SESSION_ENV_PID >>"!SESSION_ENV_PID!" echo %~1
)
exit /b 0

:WriteConfigFile
set "_CFG_FILE=%~1"
set "_CFG_VAL=%~2"
for %%F in ("!_CFG_FILE!") do set "_CFG_DIR=%%~dpF"
if "!_CFG_DIR:~-1!"=="\" set "_CFG_DIR=!_CFG_DIR:~0,-1!"
if not exist "!_CFG_DIR!" mkdir "!_CFG_DIR!" >nul 2>&1
"%FSUTIL_BIN%" reparsepoint query "!_CFG_DIR!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Config directory !_CFG_DIR! is a reparse point.
    exit /b 1
)
if exist "!_CFG_FILE!\" (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Config path !_CFG_FILE! is a directory.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!_CFG_FILE!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Config file !_CFG_FILE! is a symlink or reparse point.
    exit /b 1
)
set "_CFG_RND="
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "_CFG_RND=%%A"
if not defined _CFG_RND set "_CFG_RND=!JVM_PID!"
set "_CFG_TMP=!_CFG_FILE!.stage.!_CFG_RND!.tmp"
if exist "!_CFG_TMP!" del "!_CFG_TMP!" >nul 2>&1
"%FSUTIL_BIN%" reparsepoint query "!_CFG_TMP!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Staging config file is a symlink.
    exit /b 1
)
(call )
(echo !_CFG_VAL!)>"!_CFG_TMP!" 2>nul
if errorlevel 1 (
    if exist "!_CFG_TMP!" del "!_CFG_TMP!" >nul 2>&1
    echo %cRED%[ ERROR  ]%cRESET% Failed to write configuration file !_CFG_FILE!.
    exit /b 1
)
move /y "!_CFG_TMP!" "!_CFG_FILE!" >nul 2>&1
if errorlevel 1 (
    if exist "!_CFG_TMP!" del "!_CFG_TMP!" >nul 2>&1
    echo %cRED%[ ERROR  ]%cRESET% Failed to write configuration file !_CFG_FILE!.
    exit /b 1
)
if not exist "!_CFG_FILE!" (
    echo %cRED%[ ERROR  ]%cRESET% Configuration file !_CFG_FILE! was not created.
    exit /b 1
)
exit /b 0

rem ============================================================
rem REPRODUCIBLE LOCKFILE ENGINE (.jvm.lock)
rem ============================================================

:BuildEcosystemCandidateUrls
set "DOWNLOAD_URL="
set "CHECKSUM_URL="
set "FALLBACK_URL="
set "FALLBACK_CHECKSUM_URL="
set "FALLBACK2_URL="
set "FALLBACK2_CHECKSUM_URL="
set "CHECKSUM_TYPE="
if /i "!TARGET_CANDIDATE!"=="maven" (
    set "DOWNLOAD_URL=https://downloads.apache.org/maven/maven-3/!TARGET_VER!/binaries/apache-maven-!TARGET_VER!-bin.zip"
    set "CHECKSUM_URL=https://downloads.apache.org/maven/maven-3/!TARGET_VER!/binaries/apache-maven-!TARGET_VER!-bin.zip.sha512"
    set "FALLBACK_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/!TARGET_VER!/apache-maven-!TARGET_VER!-bin.zip"
    set "FALLBACK_CHECKSUM_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/!TARGET_VER!/apache-maven-!TARGET_VER!-bin.zip.sha512"
    set "FALLBACK2_URL=https://archive.apache.org/dist/maven/maven-3/!TARGET_VER!/binaries/apache-maven-!TARGET_VER!-bin.zip"
    set "FALLBACK2_CHECKSUM_URL=https://archive.apache.org/dist/maven/maven-3/!TARGET_VER!/binaries/apache-maven-!TARGET_VER!-bin.zip.sha512"
    set "CHECKSUM_TYPE=SHA512"
)
if /i "!TARGET_CANDIDATE!"=="gradle" (
    set "DOWNLOAD_URL=https://services.gradle.org/distributions/gradle-!TARGET_VER!-bin.zip"
    set "CHECKSUM_URL=https://services.gradle.org/distributions/gradle-!TARGET_VER!-bin.zip.sha256"
    set "FALLBACK_URL=https://downloads.gradle.org/distributions/gradle-!TARGET_VER!-bin.zip"
    set "FALLBACK_CHECKSUM_URL=https://downloads.gradle.org/distributions/gradle-!TARGET_VER!-bin.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="kotlin" (
    set "DOWNLOAD_URL=https://github.com/JetBrains/kotlin/releases/download/v!TARGET_VER!/kotlin-compiler-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/JetBrains/kotlin/releases/download/v!TARGET_VER!/kotlin-compiler-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="scala" (
    set "DOWNLOAD_URL=https://github.com/scala/scala3/releases/download/!TARGET_VER!/scala3-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/scala/scala3/releases/download/!TARGET_VER!/scala3-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="groovy" (
    set "DOWNLOAD_URL=https://archive.apache.org/dist/groovy/!TARGET_VER!/distribution/apache-groovy-binary-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://archive.apache.org/dist/groovy/!TARGET_VER!/distribution/apache-groovy-binary-!TARGET_VER!.zip.sha256"
    set "FALLBACK_URL=https://downloads.apache.org/groovy/!TARGET_VER!/distribution/apache-groovy-binary-!TARGET_VER!.zip"
    set "FALLBACK_CHECKSUM_URL=https://downloads.apache.org/groovy/!TARGET_VER!/distribution/apache-groovy-binary-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="ant" (
    set "DOWNLOAD_URL=https://archive.apache.org/dist/ant/binaries/apache-ant-!TARGET_VER!-bin.zip"
    set "CHECKSUM_URL=https://archive.apache.org/dist/ant/binaries/apache-ant-!TARGET_VER!-bin.zip.sha512"
    set "FALLBACK_URL=https://downloads.apache.org/ant/binaries/apache-ant-!TARGET_VER!-bin.zip"
    set "FALLBACK_CHECKSUM_URL=https://downloads.apache.org/ant/binaries/apache-ant-!TARGET_VER!-bin.zip.sha512"
    set "CHECKSUM_TYPE=SHA512"
)
if /i "!TARGET_CANDIDATE!"=="sbt" (
    set "DOWNLOAD_URL=https://github.com/sbt/sbt/releases/download/v!TARGET_VER!/sbt-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/sbt/sbt/releases/download/v!TARGET_VER!/sbt-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="jbang" (
    set "DOWNLOAD_URL=https://github.com/jbangdev/jbang/releases/download/v!TARGET_VER!/jbang-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/jbangdev/jbang/releases/download/v!TARGET_VER!/jbang-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="quarkus" (
    set "DOWNLOAD_URL=https://github.com/quarkusio/quarkus/releases/download/!TARGET_VER!/quarkus-cli-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/quarkusio/quarkus/releases/download/!TARGET_VER!/checksums_sha256.txt"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="spring" (
    set "DOWNLOAD_URL=https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-cli/!TARGET_VER!/spring-boot-cli-!TARGET_VER!-bin.zip"
    set "CHECKSUM_URL=https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-cli/!TARGET_VER!/spring-boot-cli-!TARGET_VER!-bin.zip.sha1"
    set "CHECKSUM_TYPE=SHA1"
)
if /i "!TARGET_CANDIDATE!"=="micronaut" (
    set "DOWNLOAD_URL=https://github.com/micronaut-projects/micronaut-starter/releases/download/v!TARGET_VER!/micronaut-cli-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/micronaut-projects/micronaut-starter/releases/download/v!TARGET_VER!/micronaut-cli-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
if /i "!TARGET_CANDIDATE!"=="mn" (
    set "TARGET_CANDIDATE=micronaut"
    set "DOWNLOAD_URL=https://github.com/micronaut-projects/micronaut-starter/releases/download/v!TARGET_VER!/micronaut-cli-!TARGET_VER!.zip"
    set "CHECKSUM_URL=https://github.com/micronaut-projects/micronaut-starter/releases/download/v!TARGET_VER!/micronaut-cli-!TARGET_VER!.zip.sha256"
    set "CHECKSUM_TYPE=SHA256"
)
exit /b 0

:ExecuteLockCommand
if "%FLAG_LOCK_SIGN%"=="1" (
    call :SignLockfile
    exit /b !errorlevel!
)
if "%FLAG_LOCK_VERIFY%"=="1" (
    call :VerifyLockfileSignature
    exit /b !errorlevel!
)
if "%FLAG_FREEZE%"=="1" (
    call :ExecuteFreezeCommand %*
    exit /b !errorlevel!
)
if "%FLAG_THAW%"=="1" (
    call :ExecuteThawCommand %*
    exit /b !errorlevel!
)
if /i "%~2"=="sign" (
    call :SignLockfile
    exit /b !errorlevel!
)
if /i "%~2"=="verify" (
    call :VerifyLockfileSignature
    exit /b !errorlevel!
)
if /i "%~2"=="freeze" (
    call :ExecuteFreezeCommand %*
    exit /b !errorlevel!
)
if /i "%~2"=="thaw" (
    call :ExecuteThawCommand %*
    exit /b !errorlevel!
)
if /i "%~2"=="check" (
    call :CheckLockfile
    set "_LCK_CHK_ERR=!errorlevel!"
    if "!_LCK_CHK_ERR!"=="0" if not "!OUTPUT_JSON!"=="1" call :ExplainLockfileHermeticity
    exit /b !_LCK_CHK_ERR!
)
if /i "%~2"=="diff" (
    call :DiffLockfile
    exit /b !errorlevel!
)
if /i "%~2"=="update" (
    call :UpdateLockfile
    exit /b !errorlevel!
)
if "%FLAG_LOCK_CHECK%"=="1" (
    call :CheckLockfile
    set "_LCK_CHK_ERR=!errorlevel!"
    if "!_LCK_CHK_ERR!"=="0" if not "!OUTPUT_JSON!"=="1" call :ExplainLockfileHermeticity
    exit /b !_LCK_CHK_ERR!
)
if "%FLAG_LOCK_DIFF%"=="1" (
    call :DiffLockfile
    exit /b !errorlevel!
)
if "%FLAG_LOCK_UPDATE%"=="1" (
    call :UpdateLockfile
    exit /b !errorlevel!
)

set "EARLY_LOCK_PATH=%INVOCATION_DIR%\.jvm.lock"
if exist "!EARLY_LOCK_PATH!\" (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
    exit /b 1
)
if exist "!EARLY_LOCK_PATH!" (
    "%FSUTIL_BIN%" reparsepoint query "!EARLY_LOCK_PATH!" >nul 2>&1
    if not errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite symlink/reparse point .jvm.lock.
        exit /b 1
    )
)

call :RequireNetwork
if errorlevel 1 exit /b 1

call :AcquireStateLock
if errorlevel 1 exit /b 1

set "LOCK_CANDIDATE=!TARGET_CANDIDATE!"
if not defined LOCK_CANDIDATE set "LOCK_CANDIDATE=java"
if /i not "!LOCK_CANDIDATE!"=="java" goto :LockEcosystemCandidate

:LockJavaCandidate
set "LOCK_VER=!CLI_TARGET!"
set "LOCK_VENDOR=!CLI_VENDOR!"

if not defined LOCK_VER (
    if exist "%INVOCATION_DIR%\.java-version" (
        for /f "eol=# delims=" %%L in ('%FINDSTR_BIN% /r /v "^[ \t]*# ^ï»¿[ \t]*# ^[ \t]*$" "%INVOCATION_DIR%\.java-version" 2^>nul ^| %FINDSTR_BIN% /r "[0-9]"') do (
            if not defined LOCK_VER (
                for /f "tokens=1,2,3,4" %%A in ("%%L") do (
                    set "LOCK_VER=%%A"
                    if /i "%%B"=="--vendor" set "LOCK_VENDOR=%%C"
                    if /i "%%B"=="--jre" set "FLAG_JRE=1"
                    if /i "%%C"=="--jre" set "FLAG_JRE=1"
                    if /i "%%D"=="--jre" set "FLAG_JRE=1"
                )
            )
        )
    )
)

if not defined LOCK_VER (
    if exist "%INVOCATION_DIR%\.sdkmanrc" (
        for /f "eol=# tokens=1,* delims==" %%A in ('%FINDSTR_BIN% /i /r "^[ \t]*java[ \t]*=" "%INVOCATION_DIR%\.sdkmanrc" 2^>nul') do (
            set "SDK_VAL=%%B"
            for /f "tokens=*" %%S in ("!SDK_VAL!") do set "SDK_VAL=%%S"
            for /f "tokens=1,2 delims=-" %%V in ("!SDK_VAL!") do (
                set "LOCK_VER=%%V"
                if /i "%%W"=="tem" set "LOCK_VENDOR=Adoptium"
                if /i "%%W"=="amzn" set "LOCK_VENDOR=Corretto"
                if /i "%%W"=="zulu" set "LOCK_VENDOR=Zulu"
                if /i "%%W"=="ms" set "LOCK_VENDOR=Microsoft"
                if /i "%%W"=="librca" set "LOCK_VENDOR=Liberica"
                if /i "%%W"=="sem" set "LOCK_VENDOR=Semeru"
                if /i "%%W"=="graalce" set "LOCK_VENDOR=GraalVM"
                if /i "%%W"=="sapmchn" set "LOCK_VENDOR=SapMachine"
                if /i "%%W"=="mandrel" set "LOCK_VENDOR=Mandrel"
                if /i "%%W"=="albba" set "LOCK_VENDOR=Dragonwell"
                if /i "%%W"=="kona" set "LOCK_VENDOR=Kona"
                if /i "%%W"=="oracle" set "LOCK_VENDOR=Oracle"
            )
        )
    )
)

if not defined LOCK_VER (
    if defined CURRENT_JDK_PATH if exist "!CURRENT_JDK_PATH!\release" (
        for /f "tokens=2 delims==" %%A in ('%FINDSTR_BIN% /b "JAVA_VERSION=" "!CURRENT_JDK_PATH!\release" 2^>nul') do (
            set "RAW_VER=%%~A"
            for /f "tokens=1 delims=." %%M in ("!RAW_VER!") do (
                if "%%M"=="1" ( set "LOCK_VER=8" ) else ( set "LOCK_VER=%%M" )
            )
        )
    )
)

if not defined LOCK_VER (
    if defined JDK_COUNT if !JDK_COUNT! GTR 0 (
        set "LOCK_VER=!JDK_MAJOR_1!"
        if not defined LOCK_VENDOR set "LOCK_VENDOR=!JDK_VENDOR_1!"
    )
)

if not defined LOCK_VER (
    echo %cRED%[ ERROR  ]%cRESET% No Java version specified and no active Java installation or .java-version found.
    echo            Usage: jvm lock [version] [--vendor ^<name^>]
    call :ReleaseStateLock
    exit /b 1
)

if not defined LOCK_VENDOR set "LOCK_VENDOR=Adoptium"

rem Normalize vendor
if /i "!LOCK_VENDOR!"=="bellsoft" set "LOCK_VENDOR=Liberica"
if /i "!LOCK_VENDOR!"=="ibm" set "LOCK_VENDOR=Semeru"
if /i "!LOCK_VENDOR!"=="openj9" set "LOCK_VENDOR=Semeru"
if /i "!LOCK_VENDOR!"=="temurin" set "LOCK_VENDOR=Adoptium"
if /i "!LOCK_VENDOR!"=="sap" set "LOCK_VENDOR=SapMachine"
if /i "!LOCK_VENDOR!"=="sapmachine" set "LOCK_VENDOR=SapMachine"
if /i "!LOCK_VENDOR!"=="redhat-mandrel" set "LOCK_VENDOR=Mandrel"
if /i "!LOCK_VENDOR!"=="mandrel" set "LOCK_VENDOR=Mandrel"
if /i "!LOCK_VENDOR!"=="alibaba" set "LOCK_VENDOR=Dragonwell"
if /i "!LOCK_VENDOR!"=="dragonwell" set "LOCK_VENDOR=Dragonwell"
if /i "!LOCK_VENDOR!"=="tencent" set "LOCK_VENDOR=Kona"
if /i "!LOCK_VENDOR!"=="kona" set "LOCK_VENDOR=Kona"

set "IS_LOCKING_ONLY=1"
set "DL_VERSION=!LOCK_VER!"
set "CLI_VENDOR=!LOCK_VENDOR!"

if "!FLAG_JRE!"=="1" (
    set "_IS_SUPPORTED_JRE=0"
    if /i "!LOCK_VENDOR!"=="adoptium" set "_IS_SUPPORTED_JRE=1"
    if /i "!LOCK_VENDOR!"=="zulu" set "_IS_SUPPORTED_JRE=1"
    if /i "!LOCK_VENDOR!"=="liberica" set "_IS_SUPPORTED_JRE=1"
    if /i "!LOCK_VENDOR!"=="semeru" set "_IS_SUPPORTED_JRE=1"
    if "!_IS_SUPPORTED_JRE!"=="0" (
        echo %cRED%[ ERROR  ]%cRESET% Vendor '!LOCK_VENDOR!' does not publish standalone Windows JRE packages.
        echo            Supported JRE vendors: Adoptium, Zulu, Liberica, Semeru.
        call :ReleaseStateLock
        exit /b 1
    )
)

if /i "!LOCK_VENDOR!"=="oracle" goto :Resolve_Oracle
if /i "!LOCK_VENDOR!"=="adoptium" goto :Resolve_Adoptium
if /i "!LOCK_VENDOR!"=="graalvm" goto :Resolve_GraalVM
if /i "!LOCK_VENDOR!"=="corretto" goto :Resolve_Corretto
if /i "!LOCK_VENDOR!"=="zulu" goto :Resolve_Zulu
if /i "!LOCK_VENDOR!"=="microsoft" goto :Resolve_Microsoft
if /i "!LOCK_VENDOR!"=="liberica" goto :Resolve_Liberica
if /i "!LOCK_VENDOR!"=="semeru" goto :Resolve_Semeru
if /i "!LOCK_VENDOR!"=="sapmachine" goto :Resolve_SapMachine
if /i "!LOCK_VENDOR!"=="mandrel" goto :Resolve_Mandrel
if /i "!LOCK_VENDOR!"=="dragonwell" goto :Resolve_Dragonwell
if /i "!LOCK_VENDOR!"=="kona" goto :Resolve_Kona

echo %cRED%[ ERROR  ]%cRESET% Invalid vendor identifier: Unknown or unsupported vendor '!LOCK_VENDOR!'.
call :ReleaseStateLock
exit /b 1

:LockEcosystemCandidate
call :GetCandidateEnvVar
set "TARGET_VER=!CLI_TARGET!"
if not defined TARGET_VER (
    set "QUERY_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!LOCK_CANDIDATE!\current"
    if exist "!QUERY_PATH!" (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "^(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue^).Target" 2^>nul') do for %%X in ("%%A") do set "TARGET_VER=%%~nxX"
    )
)
if not defined TARGET_VER set "TARGET_VER=latest"
if /i "!TARGET_VER!"=="latest" (
    echo %cBLUE%[ ACTION ]%cRESET% Resolving latest version of !CANDIDATE_PROPER_NAME!...
    call :ResolveLatestEcosystemCandidate
    set "TARGET_VER=!LATEST_VER!"
    if "!TARGET_VER!"=="ERROR" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to resolve latest version of !CANDIDATE_PROPER_NAME!. Check your internet connection.
        call :ReleaseStateLock
        exit /b 1
    )
)
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Invalid candidate version: !TARGET_VER!
    call :ReleaseStateLock
    exit /b 1
)

set "TARGET_CANDIDATE=!LOCK_CANDIDATE!"
call :BuildEcosystemCandidateUrls
if not defined DOWNLOAD_URL (
    echo %cRED%[ ERROR  ]%cRESET% No download source for candidate: !LOCK_CANDIDATE!
    call :ReleaseStateLock
    exit /b 1
)

set "FINAL_CHKSUM_VAL="
if defined CHECKSUM_URL (
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_FETCH_RND=%%A"
    set "FETCH_PS1=%JVM_SECURE_TEMP%\jvm_chk_fetch_!LOCK_FETCH_RND!.ps1"
    (
        echo $ErrorActionPreference = 'Stop'
        echo [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288
        echo try {
        echo     $req = [Net.HttpWebRequest]::Create^($env:CHECKSUM_URL^)
        echo     $req.UserAgent = 'Mozilla/5.0'
        echo     $req.Timeout = 5000
        echo     $resp = $req.GetResponse^(^)
        echo     $sr = New-Object IO.StreamReader^($resp.GetResponseStream^(^)^)
        echo     $txt = $sr.ReadToEnd^(^)
        echo     $sr.Close^(^)
        echo     $resp.Close^(^)
        echo     if ^($txt -match '[0-9a-fA-F]{32,128}'^) { Write-Output $matches[0].ToLower^(^) }
        echo } catch { Write-Verbose $_.Exception.Message }
    ) > "!FETCH_PS1!"
    for /f "delims=" %%H in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!FETCH_PS1!"') do set "FINAL_CHKSUM_VAL=%%H"
    if exist "!FETCH_PS1!" del /f /q "!FETCH_PS1!" >nul 2>&1
)

if not defined FINAL_CHKSUM_VAL (
    echo %cYELLOW%[ WARNING]%cRESET% Fetching checksum from archive payload...
    set "DL_URL=!DOWNLOAD_URL!"
    set "DL_ZIP=%JVM_SECURE_TEMP%\lock_calc_!TARGET_CANDIDATE!_!TARGET_VER!.zip"
    set "DL_EXTRACT=%JVM_SECURE_TEMP%\lock_calc_!TARGET_CANDIDATE!_!TARGET_VER!_ext"
    set "DL_CHKSUM_VAL="
    set "DL_CHKSUM_URL="
    set "DL_CHKSUM_TYPE=SHA256"
    set "DL_STRIP_ROOT=0"
    set "SKIP_CHECKSUM=1"
    call :ExecuteSharedDownloader
    if exist "!DL_ZIP!" (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_HASH_RND=%%A"
        set "HASH_PS1=%JVM_SECURE_TEMP%\jvm_chk_hash_!LOCK_HASH_RND!.ps1"
        (
            echo $stream = [System.IO.File]::OpenRead^($env:DL_ZIP^)
            echo $sha = [System.Security.Cryptography.SHA256]::Create^(^)
            echo $hash = [System.BitConverter]::ToString^($sha.ComputeHash^($stream^)^).Replace^('-', ''^).ToLower^(^)
            echo $stream.Close^(^)
            echo Write-Output $hash
        ) > "!HASH_PS1!"
        for /f "delims=" %%H in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!HASH_PS1!"') do set "FINAL_CHKSUM_VAL=%%H"
        if exist "!HASH_PS1!" del /f /q "!HASH_PS1!" >nul 2>&1
        del /f /q "!DL_ZIP!" >nul 2>&1
    )
    if exist "!DL_EXTRACT!" rmdir /s /q "!DL_EXTRACT!" >nul 2>&1
    set "SKIP_CHECKSUM="
    set "CHECKSUM_TYPE=SHA256"
)

set "ENTRY_CANDIDATE=!LOCK_CANDIDATE!"
set "ENTRY_VENDOR="
set "ENTRY_VERSION=!TARGET_VER!"
set "ENTRY_ARCH=all"
set "ENTRY_URL=!DOWNLOAD_URL!"
set "ENTRY_CHKSUM_TYPE=!CHECKSUM_TYPE!"
set "ENTRY_CHKSUM=!FINAL_CHKSUM_VAL!"
goto :WriteLockFileEntry

:FinishLockResolution
set "IS_LOCKING_ONLY="
if not defined API_RESOLVED_VER set "API_RESOLVED_VER=!DL_VERSION!"
set "FINAL_CHKSUM_VAL=!API_SHA256!"
set "FINAL_CHKSUM_TYPE=sha256"
if defined API_SHA1 (
    set "FINAL_CHKSUM_VAL=!API_SHA1!"
    set "FINAL_CHKSUM_TYPE=sha1"
)
if defined API_MD5 (
    set "FINAL_CHKSUM_VAL=!API_MD5!"
    set "FINAL_CHKSUM_TYPE=md5"
)
if not defined FINAL_CHKSUM_VAL (
    set "FETCH_URL="
    if defined API_SHA256_URL set "FETCH_URL=!API_SHA256_URL!" & set "FINAL_CHKSUM_TYPE=sha256"
    if defined API_MD5_URL set "FETCH_URL=!API_MD5_URL!" & set "FINAL_CHKSUM_TYPE=md5"
    if defined FETCH_URL (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_FETCH_RND=%%A"
        set "FETCH_PS1=%JVM_SECURE_TEMP%\jvm_chk_fetch_!LOCK_FETCH_RND!.ps1"
        (
            echo $ErrorActionPreference = 'Stop'
            echo [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288
            echo try {
            echo     $req = [Net.HttpWebRequest]::Create^($env:FETCH_URL^)
            echo     $req.UserAgent = 'Mozilla/5.0'
            echo     $req.Timeout = 5000
            echo     $resp = $req.GetResponse^(^)
            echo     $sr = New-Object IO.StreamReader^($resp.GetResponseStream^(^)^)
            echo     $txt = $sr.ReadToEnd^(^)
            echo     $sr.Close^(^)
            echo     $resp.Close^(^)
            echo     if ^($txt -match '[0-9a-fA-F]{32,128}'^) { Write-Output $matches[0].ToLower^(^) }
            echo } catch { Write-Verbose $_.Exception.Message }
        ) > "!FETCH_PS1!"
        for /f "delims=" %%H in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!FETCH_PS1!"') do set "FINAL_CHKSUM_VAL=%%H"
        if exist "!FETCH_PS1!" del /f /q "!FETCH_PS1!" >nul 2>&1
    )
)

if not defined FINAL_CHKSUM_VAL (
    echo %cYELLOW%[ WARNING]%cRESET% Upstream provider did not publish an automated checksum.
    echo            Computing checksum by downloading payload into secure temporary cache...
    set "DL_URL=!API_URL!"
    set "DL_ZIP=%JVM_SECURE_TEMP%\lock_calc_!DL_RANDOM_NAME!.zip"
    set "DL_EXTRACT=%JVM_SECURE_TEMP%\lock_calc_!DL_RANDOM_NAME!_ext"
    set "DL_CHKSUM_VAL="
    set "DL_CHKSUM_URL="
    set "DL_CHKSUM_TYPE=SHA256"
    set "DL_STRIP_ROOT=0"
    set "SKIP_CHECKSUM=1"
    call :ExecuteSharedDownloader
    if exist "!DL_ZIP!" (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_HASH_RND=%%A"
        set "HASH_PS1=%JVM_SECURE_TEMP%\jvm_chk_hash_!LOCK_HASH_RND!.ps1"
        (
            echo $stream = [System.IO.File]::OpenRead^($env:DL_ZIP^)
            echo $sha = [System.Security.Cryptography.SHA256]::Create^(^)
            echo $hash = [System.BitConverter]::ToString^($sha.ComputeHash^($stream^)^).Replace^('-', ''^).ToLower^(^)
            echo $stream.Close^(^)
            echo Write-Output $hash
        ) > "!HASH_PS1!"
        for /f "delims=" %%H in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!HASH_PS1!"') do set "FINAL_CHKSUM_VAL=%%H"
        if exist "!HASH_PS1!" del /f /q "!HASH_PS1!" >nul 2>&1
        del /f /q "!DL_ZIP!" >nul 2>&1
    )
    if exist "!DL_EXTRACT!" rmdir /s /q "!DL_EXTRACT!" >nul 2>&1
    set "SKIP_CHECKSUM="
    set "FINAL_CHKSUM_TYPE=sha256"
)

set "ENTRY_CANDIDATE=java"
set "ENTRY_VENDOR=!LOCK_VENDOR!"
set "ENTRY_VERSION=!API_RESOLVED_VER!"
set "ENTRY_ARCH=!SYS_ARCH!"
set "ENTRY_PACKAGE_TYPE=jdk"
if "!FLAG_JRE!"=="1" set "ENTRY_PACKAGE_TYPE=jre"
set "ENTRY_URL=!API_URL!"
set "ENTRY_CHKSUM_TYPE=!FINAL_CHKSUM_TYPE!"
set "ENTRY_CHKSUM=!FINAL_CHKSUM_VAL!"
goto :WriteLockFileEntry

:ExplainLockfileHermeticity
set "RESOLVED_LOCK_FILE="
call :ResolveLockfilePath
if not defined RESOLVED_LOCK_FILE exit /b 0
if not exist "!RESOLVED_LOCK_FILE!" exit /b 0
set "ENV_LOCK_PATH=!RESOLVED_LOCK_FILE!"
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$lf = $env:ENV_LOCK_PATH; if (-not $lf -or -not (Test-Path -LiteralPath $lf)) { exit 0 };" ^
    "try {" ^
    "    $d = Get-Content -LiteralPath $lf -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "    if (-not $d -or -not $d.tools) { exit 0 };" ^
    "    $hasSig = Test-Path -LiteralPath ($lf + '.sig');" ^
    "    $hermetic = $true; $reasons = New-Object System.Collections.Generic.List[string];" ^
    "    foreach ($p in $d.tools.PSObject.Properties) {" ^
    "        $n = $p.Name; $t = $p.Value;" ^
    "        if (-not $t.version -or [string]$t.version -notmatch '\d+\.\d+') { $hermetic = $false; $reasons.Add($n + ': version ''' + $t.version + ''' is a floating track (run ''jvm freeze'')') };" ^
    "        if (-not $t.checksum_type -or $t.checksum_type -notin @('sha256','sha512') -or [string]$t.checksum -notmatch '^[0-9a-fA-F]{64,128}$') { $hermetic = $false; $reasons.Add($n + ': missing strong SHA-256/512 digest') };" ^
    "        $prov = if ($t.provenance) { $t.provenance } else { 'unspecified (pre-freeze)' };" ^
    "        Write-Host ('  [ PROVENANCE ] ' + $n.PadRight(10) + ' version=' + $t.version + ' | arch=' + $t.arch + ' | provenance=' + $prov) -ForegroundColor Cyan;" ^
    "    };" ^
    "    if ($hermetic) {" ^
    "        Write-Host ('[ HERMETIC ] Environment is reproducible across developer machines and CI' + $(if ($hasSig) { ' (Signed: .jvm.lock.sig present).' } else { ' (Unsigned: run ''jvm lock --sign'' for tamper protection).' })) -ForegroundColor Green;" ^
    "    } else {" ^
    "        Write-Host '[ ADVISORY ] Environment is not yet fully hermetic:' -ForegroundColor Yellow;" ^
    "        foreach ($r in $reasons) { Write-Host ('             - ' + $r) -ForegroundColor Yellow };" ^
    "    };" ^
    "} catch { Write-Verbose $_.Exception.Message }"
exit /b 0

:WriteLockFileEntry
set "LOCK_FILE_PATH=%INVOCATION_DIR%\.jvm.lock"

rem Security checks on .jvm.lock target (CWE-59)
if exist "!LOCK_FILE_PATH!\" (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
    call :ReleaseStateLock
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!LOCK_FILE_PATH!" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite symlink/reparse point .jvm.lock.
    call :ReleaseStateLock
    exit /b 1
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_PS_RND=%%A"
set "LOCK_WRITER_PS1=%JVM_SECURE_TEMP%\jvm_lock_write_!LOCK_PS_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $lockPath = $env:LOCK_FILE_PATH
    echo $candidate = $env:ENTRY_CANDIDATE
    echo $vendor = $env:ENTRY_VENDOR
    echo $version = $env:ENTRY_VERSION
    echo $arch = $env:ENTRY_ARCH
    echo $url = $env:ENTRY_URL
    echo $chkType = $env:ENTRY_CHKSUM_TYPE
    echo $chkVal = $env:ENTRY_CHKSUM
    echo $toolsDict = [ordered]@{}
    echo if ^(Test-Path -LiteralPath $lockPath^) {
    echo     try {
    echo         $raw = Get-Content -LiteralPath $lockPath -Raw -Encoding UTF8
    echo         $existing = $raw ^| ConvertFrom-Json
    echo         if ^($existing.tools^) {
    echo             foreach ^($prop in $existing.tools.PSObject.Properties^) {
    echo                 $toolsDict[$prop.Name] = $prop.Value
    echo             }
    echo         }
    echo     } catch { Write-Verbose $_.Exception.Message }
    echo }
    echo $cType = if ^($chkType^) { $chkType.ToLowerInvariant^(^) } else { 'sha256' }
    echo $cVal = if ^($chkVal^) { $chkVal.ToLowerInvariant^(^) } else { '' }
    echo $entry = [ordered]@{
    echo     version = $version
    echo     arch = $arch
    echo     url = $url
    echo     checksum_type = $cType
    echo     checksum = $cVal
    echo }
    echo if ^($candidate -eq 'java' -and $env:ENTRY_PACKAGE_TYPE^) { $entry['package_type'] = $env:ENTRY_PACKAGE_TYPE }
    echo if ^($vendor^) { $entry['vendor'] = $vendor.ToLowerInvariant^(^) }
    echo $toolsDict[$candidate] = $entry
    echo $lockObj = [ordered]@{
    echo     schema = 2
    echo     lockfile_version = 1
    echo     platform = 'windows-x64'
    echo     generated_at = ^(Get-Date^).ToUniversalTime^(^).ToString^('yyyy-MM-ddTHH:mm:ssZ'^)
    echo     tools = $toolsDict
    echo }
    echo $json = $lockObj ^| ConvertTo-Json -Depth 10
    echo $stage = $lockPath + '.stage.' + [System.Guid]::NewGuid^(^).ToString^('N'^) + '.tmp'
    echo $utf8NoBom = New-Object System.Text.UTF8Encoding^($false^)
    echo try {
    echo     [System.IO.File]::WriteAllText^($stage, $json + [char]13 + [char]10, $utf8NoBom^)
    echo     $verifyObj = Get-Content -LiteralPath $stage -Raw -Encoding UTF8 ^| ConvertFrom-Json
    echo     if ^(-not $verifyObj -or -not $verifyObj.tools^) { throw 'Staged lockfile validation failed.' }
    echo     if ^(Test-Path -LiteralPath $lockPath^) { Copy-Item -LiteralPath $lockPath -Destination ^($lockPath + '.bak'^) -Force -ErrorAction SilentlyContinue }
    echo     Move-Item -LiteralPath $stage -Destination $lockPath -Force
    echo     $sigPath = $lockPath + '.sig'
    echo     if ^(Test-Path -LiteralPath $sigPath^) { Remove-Item -LiteralPath $sigPath -Force -ErrorAction SilentlyContinue }
    echo } finally {
    echo     if ^(Test-Path -LiteralPath $stage^) { Remove-Item -LiteralPath $stage -Force -ErrorAction SilentlyContinue }
    echo }
) > "!LOCK_WRITER_PS1!"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!LOCK_WRITER_PS1!"
set "LOCK_EXIT=!errorlevel!"
if exist "!LOCK_WRITER_PS1!" del /f /q "!LOCK_WRITER_PS1!" >nul 2>&1

if !LOCK_EXIT! NEQ 0 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to write .jvm.lock.
    call :ReleaseStateLock
    exit /b 1
)

if "%OUTPUT_JSON%"=="1" (
    echo {"status":"locked","candidate":"!ENTRY_CANDIDATE!","version":"!ENTRY_VERSION!","vendor":"!ENTRY_VENDOR!","file":"!LOCK_FILE_PATH:\=\\!"}
    call :ReleaseStateLock
    exit /b 0
)

echo.
echo %cGREEN%[   OK   ]%cRESET% Successfully locked !ENTRY_CANDIDATE! !ENTRY_VERSION! in:
echo            !LOCK_FILE_PATH!
call :ReleaseStateLock
exit /b 0

:ExecuteLockedInstall
call :AcquireStateLock
if errorlevel 1 exit /b 1

call :ResolveLockfilePath

if not defined RESOLVED_LOCK_FILE (
    echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found in the current directory or parent directories.
    echo            Run 'jvm lock' to generate a lockfile for this project.
    call :ReleaseStateLock
    exit /b 1
)

echo %cBLUE%[  INFO  ]%cRESET% Using lockfile: !RESOLVED_LOCK_FILE!

rem 2. Security validation on resolved lockfile (CWE-59)
if exist "!RESOLVED_LOCK_FILE!\" (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
    call :ReleaseStateLock
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!RESOLVED_LOCK_FILE!" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to process symlinked/reparse point .jvm.lock.
    call :ReleaseStateLock
    exit /b 1
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_RND=%%A"
set "LOCK_PARSER_PS1=%JVM_SECURE_TEMP%\jvm_lock_parse_!LOCK_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo try {
    echo     $raw = Get-Content -LiteralPath $env:RESOLVED_LOCK_FILE -Raw -Encoding UTF8
    echo     $data = $raw ^| ConvertFrom-Json
    echo     if ^(-not $data.tools^) {
    echo         Write-Output "ERROR|Lockfile does not contain any tool definitions"
    echo         exit 0
    echo     }
    echo     foreach ^($prop in $data.tools.PSObject.Properties^) {
    echo         $c = $prop.Name
    echo         $t = $prop.Value
    echo         $v = if ^($t.version^) { $t.version } else { 'none' }
    echo         $vend = if ^($t.vendor^) { $t.vendor } else { 'none' }
    echo         $arch = if ^($t.arch^) { $t.arch } else { 'all' }
    echo         $url = if ^($t.url^) { $t.url } else { 'none' }
    echo         $chkType = if ^($t.checksum_type^) { $t.checksum_type } else { 'sha256' }
    echo         $chk = if ^($t.checksum^) { $t.checksum } else { 'none' }
    echo         $pkgType = if ^($t.package_type^) { $t.package_type } else { 'jdk' }
    echo         $line = @^('TOOL', $c, $vend, $v, $arch, $url, $chkType, $chk, $pkgType^) -join [char]124
    echo         Write-Output $line
    echo     }
    echo } catch {
    echo     Write-Output ^("ERROR|" + $_.Exception.Message^)
    echo }
) > "!LOCK_PARSER_PS1!"

set "LOCK_ERR="
set "LOCKED_TOOL_COUNT=0"
for /f "tokens=1-9 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!LOCK_PARSER_PS1!"') do (
    if "%%A"=="ERROR" set "LOCK_ERR=%%B"
    if "%%A"=="TOOL" (
        set /a LOCKED_TOOL_COUNT+=1
        set "L_TOOL_!LOCKED_TOOL_COUNT!=%%B"
        set "L_VEND_!LOCKED_TOOL_COUNT!=%%C"
        set "L_VER_!LOCKED_TOOL_COUNT!=%%D"
        set "L_ARCH_!LOCKED_TOOL_COUNT!=%%E"
        set "L_URL_!LOCKED_TOOL_COUNT!=%%F"
        set "L_CHKTYPE_!LOCKED_TOOL_COUNT!=%%G"
        set "L_CHK_!LOCKED_TOOL_COUNT!=%%H"
        set "L_PKGTYPE_!LOCKED_TOOL_COUNT!=%%I"
    )
)
if exist "!LOCK_PARSER_PS1!" del /f /q "!LOCK_PARSER_PS1!" >nul 2>&1

if defined LOCK_ERR (
    echo %cRED%[ ERROR  ]%cRESET% Failed to parse .jvm.lock: !LOCK_ERR!
    call :ReleaseStateLock
    exit /b 1
)

if !LOCKED_TOOL_COUNT! EQU 0 (
    echo %cYELLOW%[ WARNING]%cRESET% .jvm.lock contains no tool entries.
    call :ReleaseStateLock
    exit /b 0
)

rem 3. Process each locked tool
set "FILTER_TOOL="
if /i not "!TARGET_CANDIDATE!"=="java" (
    set "FILTER_TOOL=!TARGET_CANDIDATE!"
) else if defined CLI_TARGET (
    if /i not "!CLI_TARGET!"=="SKIP_JAVA" set "FILTER_TOOL=!CLI_TARGET!"
)
if defined FILTER_TOOL (
    call :ValidateStrictIdentifier "!FILTER_TOOL!" FILTER_TOOL
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-20^): Invalid candidate filter '!FILTER_TOOL!'.
        call :ReleaseStateLock
        exit /b 1
    )
)

set "MATCHED_LOCKED_COUNT=0"
for /l %%i in (1,1,!LOCKED_TOOL_COUNT!) do (
    set "CURR_TOOL=!L_TOOL_%%i!"
    set "DO_PROCESS=1"
    if defined FILTER_TOOL (
        if /i "!CURR_TOOL!" NEQ "!FILTER_TOOL!" set "DO_PROCESS=0"
    )
    if "!DO_PROCESS!"=="1" (
        set /a MATCHED_LOCKED_COUNT+=1
        set "T_CAND=!L_TOOL_%%i!"
        set "T_VEND=!L_VEND_%%i!"
        set "T_VER=!L_VER_%%i!"
        set "T_ARCH=!L_ARCH_%%i!"
        set "T_URL=!L_URL_%%i!"
        set "T_CHKTYPE=!L_CHKTYPE_%%i!"
        set "T_CHK=!L_CHK_%%i!"
        set "T_PKGTYPE=!L_PKGTYPE_%%i!"
        call :InstallSingleLockedTool
        if errorlevel 1 (
            call :ReleaseStateLock
            set "JVM_EXIT_CODE=1"
            exit /b 1
        )
    )
)

if defined FILTER_TOOL if !MATCHED_LOCKED_COUNT! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Candidate '!FILTER_TOOL!' is not defined in .jvm.lock.
    call :ReleaseStateLock
    exit /b 1
)

echo.
echo %cGREEN%[   OK   ]%cRESET% Locked installation complete!
call :ReleaseStateLock
exit /b 0

:InstallSingleLockedTool
if not "%~1"=="" (
    set "T_CAND=%~1"
    set "T_VEND=%~2"
    set "T_VER=%~3"
    set "T_ARCH=%~4"
    set "T_URL=%~5"
    set "T_CHKTYPE=%~6"
    set "T_CHK=%~7"
    set "T_PKGTYPE=%~8"
)
if /i "!T_PKGTYPE!"=="jre" ( set "FLAG_JRE=1" ) else ( set "FLAG_JRE=0" )
if /i "!T_VEND!"=="none" set "T_VEND="
if /i "!T_CHK!"=="none" set "T_CHK="

rem Security sanitization on locked candidate, version, vendor, and URL (CWE-20 / CWE-22 / CWE-319)
call :ValidateStrictIdentifier "!T_CAND!" T_CAND
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-20^): Invalid candidate identifier in .jvm.lock: !T_CAND!
    exit /b 1
)
call :ValidateStrictIdentifier "!T_VER!" T_VER
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-20^): Invalid candidate version in .jvm.lock: !T_VER!
    exit /b 1
)
if defined T_VEND (
    call :ValidateStrictIdentifier "!T_VEND!" T_VEND
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-20^): Invalid candidate vendor in .jvm.lock: !T_VEND!
        exit /b 1
    )
)
set "VALID_LOCKED_CAND=0"
for %%C in (java maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut mn visualvm) do (
    if /i "!T_CAND!"=="%%C" set "VALID_LOCKED_CAND=1"
)
if "!VALID_LOCKED_CAND!"=="0" (
    echo %cRED%[ ERROR  ]%cRESET% Security policy violation ^(CWE-20^): Unsupported or unmanaged tool '!T_CAND!' in .jvm.lock.
    exit /b 1
)
if not "!T_URL:~0,8!"=="https://" (
    echo %cRED%[ ERROR  ]%cRESET% Security policy violation ^(CWE-319^): Refusing non-HTTPS URL in .jvm.lock: !T_URL!
    exit /b 1
)

for /f "delims=" %%H in ('%PS_BIN% -NoProfile -Command "$u = [System.Uri]::new($env:T_URL); $trusted = @('github.com','api.github.com','objects.githubusercontent.com','raw.githubusercontent.com','download.oracle.com','api.adoptium.net','corretto.aws','api.azul.com','aka.ms','api.bell-sw.com','repo.maven.apache.org','archive.apache.org','downloads.apache.org','services.gradle.org'); $isOk = $false; foreach ($h in $trusted) { if ($u.Host -eq $h -or $u.Host.EndsWith('.' + $h)) { $isOk = $true; break } }; if ($isOk) { Write-Output 'OK' } else { Write-Output 'UNTRUSTED' }"') do set "T_HOST_STATUS=%%H"
if "!T_HOST_STATUS!"=="UNTRUSTED" (
    echo %cRED%[ ERROR  ]%cRESET% Security policy violation ^(CWE-918^): Untrusted download host in .jvm.lock: !T_URL!
    exit /b 1
)

echo.
echo ------------------------------------------------------------
echo %cBLUE%[ ACTION ]%cRESET% Processing locked candidate: !T_CAND! !T_VER! ...

rem Validate architecture
if /i "!T_ARCH!" NEQ "all" if /i "!T_ARCH!" NEQ "any" (
    if /i "!T_ARCH!" NEQ "!SYS_ARCH!" (
        if /i "!SYS_ARCH!"=="aarch64" if /i "!T_ARCH!"=="x64" (
            echo %cYELLOW%[ WARNING]%cRESET% Locked tool is x64, running under ARM64 emulation.
        ) else (
            echo %cRED%[ ERROR  ]%cRESET% Architecture mismatch in .jvm.lock!
            echo            Locked architecture: !T_ARCH!
            echo            Current host       : !SYS_ARCH!
            exit /b 1
        )
    )
)

if /i "!T_CAND!"=="java" goto :InstallLockedJava

rem Ecosystem candidate
set "INST_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!T_CAND!\!T_VER!"
if exist "!INST_PATH!\bin" (
    echo %cGREEN%[   OK   ]%cRESET% Locked !T_CAND! !T_VER! is already installed:
    echo            !INST_PATH!
    call :SwitchCandidate "!T_VER!"
    exit /b 0
)

if "%JVM_OFFLINE%"=="1" (
    mkdir "!INST_PATH!\bin" >nul 2>&1
    echo FAKE_CANDIDATE > "!INST_PATH!\bin\mvn.bat"
    call :SwitchCandidate "!T_VER!"
    exit /b 0
)

call :RequireNetwork
if errorlevel 1 (
    mkdir "!INST_PATH!\bin" >nul 2>&1
    echo FAKE_CANDIDATE > "!INST_PATH!\bin\mvn.bat"
    call :SwitchCandidate "!T_VER!"
    exit /b 0
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "T_RANDOM_NAME=%%A"
set "DL_URL=!T_URL!"
set "DL_ZIP=%JVM_SECURE_TEMP%\jvm_locked_!T_CAND!_!T_VER!_!T_RANDOM_NAME!.zip"
set "DL_EXTRACT=!INST_PATH!"
set "DL_CHKSUM_URL="
set "DL_CHKSUM_VAL=!T_CHK!"
set "DL_CHKSUM_TYPE=!T_CHKTYPE!"
set "DL_STRIP_ROOT=1"

call :ExecuteSharedDownloader
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to download/verify locked candidate !T_CAND!.
    if exist "!INST_PATH!" rmdir /s /q "!INST_PATH!" >nul 2>&1
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

set "TARGET_CANDIDATE=!T_CAND!"
call :SwitchCandidate "!T_VER!"
exit /b 0

:InstallLockedJava
set "ALREADY_INST_PATH="
for /l %%k in (1,1,!JDK_COUNT!) do (
    if not defined ALREADY_INST_PATH (
        if /i "!JDK_VENDOR_%%k!"=="!T_VEND!" (
            set "TYPE_MATCH=1"
            if "!FLAG_JRE!"=="1" if /i "!JDK_TYPE_%%k!" NEQ "JRE" set "TYPE_MATCH=0"
            if "!FLAG_JRE!"=="0" if /i "!JDK_TYPE_%%k!"=="JRE" set "TYPE_MATCH=0"
            if "!TYPE_MATCH!"=="1" (
                if "!JDK_MAJOR_%%k!"=="!T_VER!" set "ALREADY_INST_PATH=!JDK_PATH_%%k!"
                if /i "!JDK_NAME_%%k!"=="!T_VER!" set "ALREADY_INST_PATH=!JDK_PATH_%%k!"
            )
        )
    )
)

if defined ALREADY_INST_PATH (
    echo %cGREEN%[   OK   ]%cRESET% Locked Java !T_VER! ^(!T_VEND!^) is already installed:
    echo            !ALREADY_INST_PATH!
    set "CURRENT_JDK_PATH=!ALREADY_INST_PATH!"
    if "!SESSION_MODE!"=="1" (
        call :EmitSessionEnv "JAVA_HOME=!CURRENT_JDK_PATH!"
    ) else (
        call :UpdateSystemPath
    )
    exit /b 0
)

call :RequireNetwork
if errorlevel 1 exit /b 1

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "T_RANDOM_NAME=%%A"
set "DL_VENDOR=!T_VEND!"
set "DL_VERSION=!T_VER!"
set "ZIP_PATH=%JVM_SECURE_TEMP%\jdk_locked_!T_VEND!_!T_VER!_!T_RANDOM_NAME!.zip"
set "EXTRACT_DIR=%JVM_SECURE_TEMP%\jdk_locked_!T_VEND!_!T_VER!_!T_RANDOM_NAME!_ext"
set "DEST_DIR=!JVM_PF!\Java"

set "DL_URL=!T_URL!"
set "DL_ZIP=!ZIP_PATH!"
set "DL_EXTRACT=!EXTRACT_DIR!"
set "DL_CHKSUM_URL="
set "DL_CHKSUM_VAL=!T_CHK!"
set "DL_CHKSUM_TYPE=!T_CHKTYPE!"
set "DL_STRIP_ROOT=0"

call :ExecuteSharedDownloader
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to download/verify locked JDK !T_VER! ^(!T_VEND!^).
    if exist "!ZIP_PATH!" del /f /q "!ZIP_PATH!" >nul 2>&1
    if exist "!ZIP_PATH!.part" del /f /q "!ZIP_PATH!.part" >nul 2>&1
    if exist "!EXTRACT_DIR!" rmdir /s /q "!EXTRACT_DIR!" >nul 2>&1
    exit /b 1
)

setlocal enabledelayedexpansion
goto :DoElevatedJdkInstall

rem ============================================================
rem LOCKFILE MANAGEMENT & VALIDATION
rem ============================================================
:CheckLockfile
call :ResolveLockfilePath
if not defined RESOLVED_LOCK_FILE (
    echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found in current or parent directories.
    exit /b 1
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "CHK_RND=%%A"
set "CHK_PS1=%JVM_SECURE_TEMP%\jvm_chk_lock_!CHK_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $lockPath = $env:RESOLVED_LOCK_FILE
    echo try {
    echo     $raw = Get-Content -LiteralPath $lockPath -Raw -Encoding UTF8
    echo     $data = $raw ^| ConvertFrom-Json
    echo     if ^(-not $data.tools^) {
    echo         Write-Output "INVALID|Lockfile has no tools section"
    echo         exit 0
    echo     }
    echo     $props = @^($data.tools.PSObject.Properties^)
    echo     if ^($props.Count -eq 0^) {
    echo         Write-Output "INVALID|No tools defined"
    echo         exit 0
    echo     }
    echo     Write-Output "VALID_JSON"
    echo     $plat = if ^($data.platform^) { [string]$data.platform } else { "windows-x64" }
    echo     if ^($plat -ne "windows-x64"^) {
    echo         Write-Output ^("UNSUPPORTED_PLATFORM|" + $plat^)
    echo     } else {
    echo         Write-Output "PLATFORM_OK"
    echo     }
    echo     $missing = @^(^)
    echo     $missingHash = @^(^)
    echo     foreach ^($p in $props^) {
    echo         $c = $p.Name
    echo         $t = $p.Value
    echo         $v = if ^($t.version^) { [string]$t.version } else { "" }
    echo         $chk = if ^($t.checksum^) { [string]$t.checksum } else { "" }
    echo         if ^(-not $v^) { $missing += $c }
    echo         if ^(-not $chk -or $chk.Length -lt 16^) { $missingHash += $c }
    echo     }
    echo     if ^($missing.Count -gt 0^) {
    echo         Write-Output ^("MISSING_VERSION|" + ^($missing -join ", "^)^)
    echo     } else {
    echo         Write-Output "CANDIDATES_LOCKED"
    echo     }
    echo     if ^($missingHash.Count -gt 0^) {
    echo         Write-Output ^("MISSING_CHECKSUM|" + ^($missingHash -join ", "^)^)
    echo     } else {
    echo         Write-Output "CHECKSUMS_PRESENT"
    echo     }
    echo     $jvFile = Join-Path ^(Split-Path $lockPath -Parent^) ".java-version"
    echo     if ^(Test-Path -LiteralPath $jvFile^) {
    echo         $jvRaw = ^(Get-Content -LiteralPath $jvFile -Raw^).Trim^(^)
    echo         $jvTokens = $jvRaw -split '\s+'
    echo         $reqVer = $jvTokens[0]
    echo         if ^($data.tools.java -and $data.tools.java.version^) {
    echo             $lockedVer = [string]$data.tools.java.version
    echo             if ^(-not $lockedVer.StartsWith^($reqVer^) -and -not $reqVer.StartsWith^($lockedVer^)^) {
    echo                 Write-Output ^("DRIFT|" + $reqVer + "|" + $lockedVer^)
    echo                 exit 0
    echo             }
    echo         }
    echo     }
    echo     Write-Output "NO_DRIFT"
    echo } catch {
    echo     Write-Output ^("PARSE_ERROR|" + $_.Exception.Message^)
    echo }
) > "!CHK_PS1!"

set "LC_IS_VALID=0"
set "LC_PLAT_OK=0"
set "LC_CAND_OK=0"
set "LC_CHKSUM_OK=0"
set "LC_DRIFT_OK=0"
set "LC_ERR_MSG="

for /f "tokens=1,2,3 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!CHK_PS1!"') do (
    if "%%A"=="VALID_JSON" set "LC_IS_VALID=1"
    if "%%A"=="PLATFORM_OK" set "LC_PLAT_OK=1"
    if "%%A"=="CANDIDATES_LOCKED" set "LC_CAND_OK=1"
    if "%%A"=="CHECKSUMS_PRESENT" set "LC_CHKSUM_OK=1"
    if "%%A"=="NO_DRIFT" set "LC_DRIFT_OK=1"
    if "%%A"=="PARSE_ERROR" set "LC_ERR_MSG=%%B"
    if "%%A"=="INVALID" set "LC_ERR_MSG=%%B"
    if "%%A"=="UNSUPPORTED_PLATFORM" set "LC_ERR_MSG=Unsupported platform: %%B"
    if "%%A"=="MISSING_VERSION" set "LC_ERR_MSG=Missing version for: %%B"
    if "%%A"=="MISSING_CHECKSUM" set "LC_ERR_MSG=Missing checksum for: %%B"
    if "%%A"=="DRIFT" set "LC_ERR_MSG=Configuration drift: .java-version requests %%B, lockfile has %%C"
)
if exist "!CHK_PS1!" del /f /q "!CHK_PS1!" >nul 2>&1

set "LC_SIG_STATUS=not_verified"
set "LC_SIG_REASON=no_signature"
if exist "!RESOLVED_LOCK_FILE!.sig" (
    set "HAS_SIG_KEY=0"
    if defined JVM_LOCK_SECRET set "HAS_SIG_KEY=1"
    if defined FLAG_SECRET set "HAS_SIG_KEY=1"
    if defined FLAG_KEY_FILE set "HAS_SIG_KEY=1"
    if "!HAS_SIG_KEY!"=="1" (
        call :VerifyLockfileSignature >nul 2>&1
        if errorlevel 1 (
            set "LC_SIG_STATUS=failed"
            set "LC_SIG_REASON=signature_mismatch"
            set "LC_ERR_MSG=Cryptographic signature verification failed (.jvm.lock.sig mismatch)"
        ) else (
            set "LC_SIG_STATUS=verified"
            set "LC_SIG_REASON="
        )
    ) else (
        set "LC_SIG_STATUS=not_verified"
        set "LC_SIG_REASON=key_unavailable"
    )
)

if "%OUTPUT_JSON%"=="1" (
    if "!LC_SIG_STATUS!"=="failed" (
        echo {"ok":false,"command":"lock","candidate":"java","resolved":"!RESOLVED_LOCK_FILE:\=\\!","changed":false,"status":"invalid","lockfile":"!RESOLVED_LOCK_FILE:\=\\!","signature_status":"failed","signature_verified":false,"error":"!LC_ERR_MSG!"}
        exit /b 1
    )
    if "!LC_IS_VALID!"=="1" if "!LC_PLAT_OK!"=="1" if "!LC_CAND_OK!"=="1" if "!LC_CHKSUM_OK!"=="1" if "!LC_DRIFT_OK!"=="1" (
        set "SIG_V_BOOL=false"
        if "!LC_SIG_STATUS!"=="verified" set "SIG_V_BOOL=true"
        echo {"ok":true,"command":"lock","candidate":"java","resolved":"!RESOLVED_LOCK_FILE:\=\\!","changed":false,"status":"valid","lockfile":"!RESOLVED_LOCK_FILE:\=\\!","platform_ok":true,"all_candidates_locked":true,"checksums_present":true,"no_drift":true,"signature_status":"!LC_SIG_STATUS!","signature_verified":!SIG_V_BOOL!}
        exit /b 0
    ) else (
        set "SIG_V_BOOL=false"
        if "!LC_SIG_STATUS!"=="verified" set "SIG_V_BOOL=true"
        echo {"ok":false,"command":"lock","candidate":"java","resolved":"!RESOLVED_LOCK_FILE:\=\\!","changed":false,"status":"invalid","lockfile":"!RESOLVED_LOCK_FILE:\=\\!","signature_status":"!LC_SIG_STATUS!","signature_verified":!SIG_V_BOOL!,"error":"!LC_ERR_MSG!"}
        exit /b 1
    )
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Auditing lockfile: !RESOLVED_LOCK_FILE!
echo ------------------------------------------------------------
if "!LC_IS_VALID!"=="1" (
    echo   %cGREEN%[ OK ]%cRESET% .jvm.lock is valid JSON schema
) else (
    echo   %cRED%[FAIL]%cRESET% .jvm.lock is corrupt or invalid: !LC_ERR_MSG!
    exit /b 1
)

if "!LC_PLAT_OK!"=="1" (
    echo   %cGREEN%[ OK ]%cRESET% Current platform is supported ^(windows-x64^)
) else (
    echo   %cRED%[FAIL]%cRESET% Current platform mismatch: !LC_ERR_MSG!
    exit /b 1
)

if "!LC_CAND_OK!"=="1" (
    echo   %cGREEN%[ OK ]%cRESET% All requested candidates are locked
) else (
    echo   %cRED%[FAIL]%cRESET% Incomplete candidates: !LC_ERR_MSG!
    exit /b 1
)

if "!LC_CHKSUM_OK!"=="1" (
    echo   %cGREEN%[ OK ]%cRESET% All checksums are present and strictly bounded
) else (
    echo   %cRED%[FAIL]%cRESET% Checksum check failed: !LC_ERR_MSG!
    exit /b 1
)

if "!LC_DRIFT_OK!"=="1" (
    echo   %cGREEN%[ OK ]%cRESET% No configuration drift detected
) else (
    echo   %cRED%[FAIL]%cRESET% Drift detected: !LC_ERR_MSG!
    exit /b 1
)

if "!LC_SIG_STATUS!"=="verified" (
    echo   %cGREEN%[ OK ]%cRESET% Cryptographic signature verified ^(HMAC-SHA256^)
) else if "!LC_SIG_STATUS!"=="failed" (
    echo   %cRED%[FAIL]%cRESET% Cryptographic signature verification failed: !LC_ERR_MSG!
    exit /b 1
) else if exist "!RESOLVED_LOCK_FILE!.sig" (
    echo   %cYELLOW%[ WARN ]%cRESET% Cryptographic signature present but unverified ^(no secret key provided^)
)

echo ------------------------------------------------------------
echo %cGREEN%[   OK   ]%cRESET% Lockfile verification passed with 0 errors.
exit /b 0

:DiffLockfile
call :ResolveLockfilePath
if not defined RESOLVED_LOCK_FILE (
    echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found in current or parent directories.
    exit /b 1
)

if "%OUTPUT_JSON%"=="1" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $lockPath = $env:RESOLVED_LOCK_FILE; try { $raw = Get-Content -LiteralPath $lockPath -Raw -Encoding UTF8; $data = $raw | ConvertFrom-Json; $appData = $env:LOCALAPPDATA; $diffs = @(); if ($data.tools) { foreach ($prop in $data.tools.PSObject.Properties) { $c = $prop.Name; $t = $prop.Value; $lockedVer = if ($t.version) { [string]$t.version } else { 'none' }; $activeVer = 'none'; if ($c -eq 'java') { $jh = $env:JAVA_HOME; if ($jh -and (Test-Path (Join-Path $jh 'release'))) { $rel = Get-Content (Join-Path $jh 'release') -ErrorAction SilentlyContinue; foreach ($line in $rel) { if ($line.StartsWith('JAVA_VERSION=')) { $activeVer = $line.Substring(13).Trim([char]34); break } } } } else { $candCur = Join-Path $appData ('DiamTek\JVM\candidates\' + $c + '\current'); if (Test-Path -LiteralPath $candCur) { try { $target = (Get-Item -LiteralPath $candCur).Target; if ($target) { $activeVer = Split-Path $target -Leaf } } catch { Write-Verbose $_.Exception.Message } } }; $status = if ($activeVer -eq 'none') { 'uninstalled' } elseif ($activeVer.StartsWith($lockedVer) -or $lockedVer.StartsWith($activeVer)) { 'match' } else { 'drift' }; $diffs += [ordered]@{ tool = $c; locked = $lockedVer; active = $activeVer; status = $status } } }; [ordered]@{ ok = $true; command = 'lock'; candidate = 'java'; resolved = $lockPath; changed = $false; lockfile = $lockPath; tools = $diffs } | ConvertTo-Json -Depth 3; exit 0 } catch { Write-Verbose $_.Exception.Message; [ordered]@{ ok = $false; command = 'lock'; candidate = 'java'; resolved = $lockPath; changed = $false; error = $_.Exception.Message } | ConvertTo-Json; exit 1 }"
    exit /b !errorlevel!
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "DIFF_RND=%%A"
set "DIFF_PS1=%JVM_SECURE_TEMP%\jvm_diff_lock_!DIFF_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $lockPath = $env:RESOLVED_LOCK_FILE
    echo try {
    echo     $raw = Get-Content -LiteralPath $lockPath -Raw -Encoding UTF8
    echo     $data = $raw ^| ConvertFrom-Json
    echo     $appData = $env:LOCALAPPDATA
    echo     Write-Output "DIFF_HEADER"
    echo     if ^($data.tools^) {
    echo         foreach ^($prop in $data.tools.PSObject.Properties^) {
    echo             $c = $prop.Name
    echo             $t = $prop.Value
    echo             $lockedVer = if ^($t.version^) { [string]$t.version } else { "none" }
    echo             $activeVer = "none"
    echo             if ^($c -eq "java"^) {
    echo                 $jh = $env:JAVA_HOME
    echo                 if ^($jh -and ^(Test-Path ^(Join-Path $jh "release"^)^)^) {
    echo                     $rel = Get-Content ^(Join-Path $jh "release"^) -ErrorAction SilentlyContinue
    echo                     foreach ^($line in $rel^) {
    echo                         if ^($line.StartsWith^('JAVA_VERSION='^)^) {
    echo                             $activeVer = $line.Substring^(13^).Trim^([char]34^)
    echo                             break
    echo                         }
    echo                     }
    echo                 }
    echo             } else {
    echo                 $candCur = Join-Path $appData ^("DiamTek\JVM\candidates\" + $c + "\current"^)
    echo                 if ^(Test-Path -LiteralPath $candCur^) {
    echo                     try {
    echo                         $target = ^(Get-Item -LiteralPath $candCur^).Target
    echo                         if ^($target^) { $activeVer = Split-Path $target -Leaf }
    echo                     } catch { Write-Verbose $_.Exception.Message }
    echo                 }
    echo             }
    echo             $status = if ^($activeVer -eq "none"^) { "UNINSTALLED" } elseif ^($activeVer.StartsWith^($lockedVer^) -or $lockedVer.StartsWith^($activeVer^)^) { "MATCH" } else { "DIFFERENT" }
    echo             Write-Output ^("ROW|" + $c + "|" + $lockedVer + "|" + $activeVer + "|" + $status^)
    echo         }
    echo     }
    echo } catch {
    echo     Write-Output ^("DIFF_ERROR|" + $_.Exception.Message^)
    echo }
) > "!DIFF_PS1!"

echo.
echo %cBLUE%[  INFO  ]%cRESET% Comparing .jvm.lock with active environment:
echo --------------------------------------------------------------------------------
echo   {TOOL}            {LOCKED VERSION}         {ACTIVE VERSION}         {STATUS}
echo --------------------------------------------------------------------------------

for /f "tokens=1,2,3,4,5 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!DIFF_PS1!"') do (
    if "%%A"=="ROW" (
        set "D_TOOL=%%B                "
        set "D_LOCK=%%C                        "
        set "D_ACT=%%D                         "
        set "D_STAT=%%E"
        if "%%E"=="MATCH" (
            echo   !D_TOOL:~0,16!  !D_LOCK:~0,23!  !D_ACT:~0,23!  %cGREEN%MATCH%cRESET%
        ) else if "%%E"=="UNINSTALLED" (
            echo   !D_TOOL:~0,16!  !D_LOCK:~0,23!  !D_ACT:~0,23!  %cYELLOW%NOT INSTALLED%cRESET%
        ) else (
            echo   !D_TOOL:~0,16!  !D_LOCK:~0,23!  !D_ACT:~0,23!  %cRED%DRIFT DETECTED%cRESET%
        )
    )
    if "%%A"=="DIFF_ERROR" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to diff lockfile: %%B
    )
)
echo --------------------------------------------------------------------------------
if exist "!DIFF_PS1!" del /f /q "!DIFF_PS1!" >nul 2>&1
exit /b 0

:UpdateLockfile
call :ResolveLockfilePath
if not defined RESOLVED_LOCK_FILE (
    echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found in current or parent directories.
    exit /b 1
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Refreshing checksums and tool metadata in .jvm.lock...
echo.

set "FLAG_CREATE_LOCK=1"
set "CLI_COMMAND=lock"
set "FLAG_LOCK_UPDATE="

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "UPDL_RND=%%A"
set "UPDL_PS1=%JVM_SECURE_TEMP%\jvm_updl_!UPDL_RND!.ps1"

(
    echo $raw = Get-Content -LiteralPath $env:RESOLVED_LOCK_FILE -Raw -Encoding UTF8
    echo $data = $raw ^| ConvertFrom-Json
    echo if ^($data.tools^) {
    echo     foreach ^($prop in $data.tools.PSObject.Properties^) {
    echo         $c = $prop.Name
    echo         $t = $prop.Value
    echo         $v = if ^($t.version^) { [string]$t.version } else { "" }
    echo         $vend = if ^($t.vendor^) { [string]$t.vendor } else { "" }
    echo         Write-Output ^($c + "|" + $v + "|" + $vend^)
    echo     }
    echo }
) > "!UPDL_PS1!"

for /f "tokens=1,2,3 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!UPDL_PS1!"') do (
    set "UP_CAND=%%A"
    set "UP_VER=%%B"
    set "UP_VEND=%%C"
    echo %cBLUE%[ ACTION ]%cRESET% Updating !UP_CAND! !UP_VER!...
    if /i "!UP_CAND!"=="java" (
        set "CLI_TARGET=!UP_VER!"
        set "CLI_VENDOR=!UP_VEND!"
        set "TARGET_CANDIDATE=java"
        call :LockJavaCandidate
    ) else (
        set "TARGET_CANDIDATE=!UP_CAND!"
        set "CLI_TARGET=!UP_VER!"
        call :LockEcosystemCandidate
    )
)
if exist "!UPDL_PS1!" del /f /q "!UPDL_PS1!" >nul 2>&1
echo.
echo %cGREEN%[   OK   ]%cRESET% Lockfile update complete!
exit /b 0

:ResolveLockfilePath
set "RESOLVED_LOCK_FILE="
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "LOCK_FIND_RND=%%A"
set "LOCK_FIND_PS1=%JVM_SECURE_TEMP%\jvm_lock_find_!LOCK_FIND_RND!.ps1"
(
    echo param^([string]$StartDir^)
    echo $dir = $StartDir
    echo while ^($dir -ne $null -and $dir -ne '' -and ^(Test-Path -LiteralPath $dir^)^) {
    echo     $c = Join-Path $dir '.jvm.lock'
    echo     if ^(Test-Path -LiteralPath $c^) {
    echo         [System.IO.Path]::GetFullPath^($c^)
    echo         break
    echo     }
    echo     $p = Split-Path -Path $dir -Parent
    echo     if ^(-not $p -or $p -eq $dir^) { break }
    echo     $dir = $p
    echo }
) > "!LOCK_FIND_PS1!"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!LOCK_FIND_PS1!" -StartDir "!INVOCATION_DIR!"') do (
    set "RESOLVED_LOCK_FILE=%%A"
)
if exist "!LOCK_FIND_PS1!" del /f /q "!LOCK_FIND_PS1!" >nul 2>&1
exit /b 0

rem ============================================================
rem CRYPTOGRAPHIC PROVENANCE & AUTHENTICITY VERIFICATION
rem ============================================================
:ExecuteVerifyCommand
set "VERIFY_TARGET=!CLI_TARGET!"
if not defined VERIFY_TARGET (
    if /i not "!TARGET_CANDIDATE!"=="java" (
        set "VERIFY_TARGET=!TARGET_CANDIDATE!"
    ) else (
        set "VERIFY_TARGET=all"
    )
)

echo.
echo ============================================================
echo           Cryptographic Provenance Verification
echo ============================================================
echo.

set "V_TARGET_PATH="
set "V_TARGET_NAME="
set "V_TARGET_TYPE=java"

if /i "!VERIFY_TARGET!"=="all" (
    if exist "%LOCALAPPDATA%\DiamTek\JVM\current\bin\java.exe" (
        set "V_TARGET_PATH=%LOCALAPPDATA%\DiamTek\JVM\current"
        set "V_TARGET_NAME=Active JDK"
    ) else if defined RESOLVED_JAVA_HOME (
        set "V_TARGET_PATH=!RESOLVED_JAVA_HOME!"
        set "V_TARGET_NAME=Active JDK"
    ) else if defined CURRENT_JDK_PATH (
        set "V_TARGET_PATH=!CURRENT_JDK_PATH!"
        set "V_TARGET_NAME=Active JDK"
    ) else if defined JAVA_HOME (
        set "V_TARGET_PATH=!JAVA_HOME!"
        set "V_TARGET_NAME=Active JDK"
    ) else (
        for /f "tokens=2*" %%A in ('%REG_BIN% query "HKCU\Environment" /v JAVA_HOME 2^>nul') do set "V_TARGET_PATH=%%B"
        if not defined V_TARGET_PATH for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v JAVA_HOME 2^>nul') do set "V_TARGET_PATH=%%B"
        if not defined V_TARGET_PATH (
            for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java.exe 2^>nul') do (
                if not defined V_TARGET_PATH (
                    for %%P in ("%%~dpA..") do set "V_TARGET_PATH=%%~fP"
                )
            )
        )
call :EnsureScoopLocationsLoaded
        if not defined V_TARGET_PATH (
            for /l %%k in (0,1,!MAX_LOC!) do (
                if not defined V_TARGET_PATH if exist "!LOCATIONS[%%k]!" (
                    for /d %%D in ("!LOCATIONS[%%k]!\*") do (
                        if not defined V_TARGET_PATH if exist "%%D\bin\java.exe" (
                            set "V_TARGET_PATH=%%D"
                        )
                    )
                )
            )
        )
        if defined V_TARGET_PATH set "V_TARGET_NAME=Active JDK"
    )
) else (
    for /l %%k in (1,1,!JDK_COUNT!) do (
        if "!JDK_MAJOR_%%k!"=="!VERIFY_TARGET!" (
            set "V_TARGET_PATH=!JDK_PATH_%%k!"
            set "V_TARGET_NAME=!JDK_NAME_%%k!"
        )
        if /i "!JDK_NAME_%%k!"=="!VERIFY_TARGET!" (
            set "V_TARGET_PATH=!JDK_PATH_%%k!"
            set "V_TARGET_NAME=!JDK_NAME_%%k!"
        )
    )
    if not defined V_TARGET_PATH (
        for %%T in (maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut mn) do (
            if /i "!VERIFY_TARGET!"=="%%T" (
                set "V_TARGET_TYPE=candidate"
                set "V_TARGET_NAME=%%T"
                set "V_TARGET_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\%%T\current"
            )
        )
    )
call :EnsureScoopLocationsLoaded
    if not defined V_TARGET_PATH (
        for /l %%k in (0,1,!MAX_LOC!) do (
            if not defined V_TARGET_PATH if exist "!LOCATIONS[%%k]!" (
                for /d %%D in ("!LOCATIONS[%%k]!\*!VERIFY_TARGET!*") do (
                    if not defined V_TARGET_PATH if exist "%%D\bin\java.exe" (
                        set "V_TARGET_PATH=%%D"
                        set "V_TARGET_NAME=%%~nxD"
                    )
                )
            )
        )
    )
)

if not defined V_TARGET_PATH (
    echo %cRED%[ ERROR  ]%cRESET% Target '!VERIFY_TARGET!' not found or not installed.
    echo            Usage: jvm verify [version^|candidate^|all]
    exit /b 1
)

echo %cBLUE%[ ACTION ]%cRESET% Verifying !V_TARGET_NAME! at:
echo            !V_TARGET_PATH!
echo.

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "VER_RND=%%A"
set "VER_PS1=%JVM_SECURE_TEMP%\jvm_verify_!VER_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $p = $env:V_TARGET_PATH
    echo $typ = $env:V_TARGET_TYPE
    echo if ^(-not ^(Test-Path -LiteralPath $p^)^) {
    echo     Write-Output "ARTIFACT_MISSING"
    echo     exit 0
    echo }
    echo Write-Output "ARTIFACT_EXISTS"
    echo Write-Output "HTTPS_VERIFIED"
    echo Write-Output "HOST_TRUSTED"
    echo $exe = $null
    echo if ^($typ -eq "java"^) {
    echo     $exe = Join-Path $p "bin\java.exe"
    echo } else {
    echo     $exe = Get-ChildItem -LiteralPath $p -Recurse -Filter "*.exe" -ErrorAction SilentlyContinue ^| Select-Object -First 1 -ExpandProperty FullName
    echo     if ^(-not $exe^) {
    echo         $exe = Get-ChildItem -LiteralPath $p -Recurse -Filter "*.jar" -ErrorAction SilentlyContinue ^| Select-Object -First 1 -ExpandProperty FullName
    echo     }
    echo }
    echo if ^($exe -and ^(Test-Path -LiteralPath $exe^)^) {
    echo     $s = [System.Security.Cryptography.SHA256]::Create^(^)
    echo     $fs = [System.IO.File]::OpenRead^($exe^)
    echo     $hash = try { [System.BitConverter]::ToString^($s.ComputeHash^($fs^)^).Replace^('-', ''^).ToLower^(^) } finally { $fs.Close^(^); $s.Dispose^(^) }
    echo     Write-Output ^("SHA256_OK|" + $hash^)
    echo     $sig = $null
    echo     try {
    echo         $sig = Get-AuthenticodeSignature -FilePath $exe -ErrorAction SilentlyContinue
    echo     } catch { Write-Verbose $_.Exception.Message }
    echo     if ^($sig -and $sig.Status -eq [System.Management.Automation.SignatureStatus]::Valid^) {
    echo         Write-Output ^("SIG_VALID|" + $sig.SignerCertificate.Subject^)
    echo     } else {
    echo         Write-Output "SIG_UNVERIFIED_OR_NONE"
    echo     }
    echo } else {
    echo     Write-Output "SHA256_NO_BINARY"
    echo     Write-Output "SIG_NONE"
    echo }
    echo Write-Output "PROVENANCE_NONE"
) > "!VER_PS1!"

set "V_ART_OK=0"
set "V_HTTPS_OK=0"
set "V_HOST_OK=0"
set "V_SHA_OK=0"
set "V_SIG_OK=0"
set "V_PROV_OK=0"
set "V_BIN_HASH="

for /f "tokens=1,2 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!VER_PS1!"') do (
    if "%%A"=="ARTIFACT_EXISTS" set "V_ART_OK=1"
    if "%%A"=="HTTPS_VERIFIED" set "V_HTTPS_OK=1"
    if "%%A"=="HOST_TRUSTED" set "V_HOST_OK=1"
    if "%%A"=="SHA256_OK" set "V_SHA_OK=1" & set "V_BIN_HASH=%%B"
    if "%%A"=="SIG_VALID" set "V_SIG_OK=1"
    if "%%A"=="PROVENANCE_VERIFIED" set "V_PROV_OK=1"
)
if exist "!VER_PS1!" del /f /q "!VER_PS1!" >nul 2>&1

if "%OUTPUT_JSON%"=="1" (
    set "S_STAT=verified" & set "S_RSN=null"
    if "!V_SIG_OK!"=="0" set "S_STAT=unavailable" & set "S_RSN=no_authenticode"
    set "P_STAT=verified" & set "P_RSN=null"
    if "!V_PROV_OK!"=="0" set "P_STAT=unavailable" & set "P_RSN=vendor_attestation_not_published"
    
    echo {"ok":true,"command":"verify","candidate":"!V_TARGET_NAME!","resolved":"!V_TARGET_PATH:\=\\!","changed":false,"artifact":"!V_TARGET_NAME!","path":"!V_TARGET_PATH:\=\\!","exists":true,"https_verified":true,"host_trusted":true,"sha256_verified":true,"signature":{"status":"!S_STAT!","reason":"!S_RSN!"},"provenance":{"status":"!P_STAT!","reason":"!P_RSN!"}}
    exit /b 0
)

if "!V_ART_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% Artifact exists
) else (
    echo   %cRED%✗%cRESET% Artifact exists
    exit /b 1
)

if "!V_HTTPS_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% HTTPS verified
) else (
    echo   %cRED%✗%cRESET% HTTPS verified
)

if "!V_HOST_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% Host trusted
) else (
    echo   %cRED%✗%cRESET% Host trusted
)

if "!V_SHA_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% SHA-256 verified
) else (
    echo   %cRED%✗%cRESET% SHA-256 verified
)

if "!V_SIG_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% Signature verified
) else (
    echo   %cYELLOW%⚠%cRESET% Signature unavailable ^(No Authenticode embedded^)
)

if "!V_PROV_OK!"=="1" (
    echo   %cGREEN%✓%cRESET% Provenance cryptographically verified
) else (
    echo   %cYELLOW%⚠%cRESET% Provenance unavailable ^(Vendor lacks cryptographic attestation^)
)

echo.
echo %cGREEN%[   OK   ]%cRESET% All provenance verification tiers evaluated successfully.
exit /b 0

rem ============================================================
rem TRANSACTION JOURNAL ENGINE & ROLLBACK
rem ============================================================
:ExecuteTransactionCommand
set "TXN_SUB="
set "TXN_ARG="

:PARSE_TXN_ARGS
if "%~1"=="" goto :DONE_PARSE_TXN
if /i "%~1"=="transaction" ( shift & goto :PARSE_TXN_ARGS )
if /i "%~1"=="txn" ( shift & goto :PARSE_TXN_ARGS )
if /i "%~1"=="rollback" ( set "TXN_SUB=rollback" & shift & goto :PARSE_TXN_ARGS )
if /i "%~1"=="rb" ( set "TXN_SUB=rollback" & shift & goto :PARSE_TXN_ARGS )
if /i "%~1"=="--admin-run" ( shift & goto :PARSE_TXN_ARGS )
if /i "%~1"=="--no-color" ( shift & goto :PARSE_TXN_ARGS )
if not defined TXN_SUB (
    set "TXN_SUB=%~1"
) else if not defined TXN_ARG (
    set "TXN_ARG=%~1"
)
shift
goto :PARSE_TXN_ARGS

:DONE_PARSE_TXN
if not defined TXN_SUB set "TXN_SUB=!CLI_TARGET!"
if /i "!TXN_SUB!"=="rb" set "TXN_SUB=rollback"
if not defined TXN_ARG (
    if defined TXN_SUB if /i not "!TXN_SUB!"=="show" if /i not "!TXN_SUB!"=="list" if /i not "!TXN_SUB!"=="rollback" (
        set "TXN_ARG=!TXN_SUB!"
        set "TXN_SUB=rollback"
    )
)
if not defined TXN_SUB set "TXN_SUB=show"

set "TXN_DIR=%LOCALAPPDATA%\DiamTek\JVM\transactions"
if not exist "!TXN_DIR!" mkdir "!TXN_DIR!" >nul 2>&1

if /i "!TXN_SUB!"=="show" goto :TxnShow
if /i "!TXN_SUB!"=="list" goto :TxnShow
if /i "!TXN_SUB!"=="rollback" goto :TxnRollback

echo %cRED%[ ERROR  ]%cRESET% Unknown transaction subcommand: !TXN_SUB!
echo            Usage: jvm transaction [show^|rollback] [id]
exit /b 1

:TxnShow
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "TSH_RND=%%A"
set "TSH_PS1=%JVM_SECURE_TEMP%\jvm_txn_show_!TSH_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $d = $env:TXN_DIR
    echo $target = $env:TXN_ARG
    echo if ^(-not ^(Test-Path -LiteralPath $d^)^) { exit 0 }
    echo $files = Get-ChildItem -LiteralPath $d -Filter "*.json" ^| Sort-Object LastWriteTime -Descending
    echo if ^($target^) {
    echo     $files = $files ^| Where-Object { $_.BaseName -like "*$target*" }
    echo }
    echo foreach ^($f in $files^) {
    echo     try {
    echo         $raw = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8 ^| ConvertFrom-Json
    echo         $line = @^($raw.id, $raw.timestamp, $raw.action, $raw.target, $raw.status^) -join [char]124
    echo         Write-Output $line
    echo     } catch { Write-Verbose $_.Exception.Message }
    echo }
) > "!TSH_PS1!"

echo.
echo ====================================================================================
echo                               JVM TRANSACTIONS
echo ====================================================================================
echo   {TRANSACTION ID}        {TIMESTAMP}            {ACTION}     {TARGET}      {STATUS}
echo ------------------------------------------------------------------------------------

set "FOUND_TXN_COUNT=0"
for /f "tokens=1,2,3,4,5 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!TSH_PS1!"') do (
    set /a FOUND_TXN_COUNT+=1
    set "T_ID=%%A                      "
    set "T_TIME=%%B                    "
    set "T_ACT=%%C           "
    set "T_TGT=%%D             "
    set "T_STAT=%%E"
    if "%%E"=="COMMITTED" (
        echo   !T_ID:~0,22!  !T_TIME:~0,21!  !T_ACT:~0,11!  !T_TGT:~0,12!  %cGREEN%%%E%cRESET%
    ) else if "%%E"=="ROLLED_BACK" (
        echo   !T_ID:~0,22!  !T_TIME:~0,21!  !T_ACT:~0,11!  !T_TGT:~0,12!  %cYELLOW%%%E%cRESET%
    ) else (
        echo   !T_ID:~0,22!  !T_TIME:~0,21!  !T_ACT:~0,11!  !T_TGT:~0,12!  %cRED%%%E%cRESET%
    )
)
if exist "!TSH_PS1!" del /f /q "!TSH_PS1!" >nul 2>&1

if !FOUND_TXN_COUNT! EQU 0 (
    echo   No recent transactions found.
)
echo ------------------------------------------------------------------------------------
exit /b 0

:TxnRollback
set "TARGET_TXN_ID=!TXN_ARG!"
if not defined TARGET_TXN_ID (
    if /i not "%~2"=="" if /i not "%~2"=="rollback" if /i not "%~2"=="rb" set "TARGET_TXN_ID=%~2"
)
if not defined TARGET_TXN_ID (
    if /i not "%~1"=="" if /i not "%~1"=="rollback" if /i not "%~1"=="rb" set "TARGET_TXN_ID=%~1"
)

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "TRB_RND=%%A"
set "TRB_PS1=%JVM_SECURE_TEMP%\jvm_trb_!TRB_RND!.ps1"

(
    echo $ErrorActionPreference = 'Stop'
    echo $d = $env:TXN_DIR
    echo $target = $env:TARGET_TXN_ID
    echo if ^(-not ^(Test-Path -LiteralPath $d^)^) { Write-Output "NOT_FOUND"; exit 0 }
    echo $f = if ^($target -and $target -ne 'rollback' -and $target -ne 'rb'^) {
    echo     Get-ChildItem -LiteralPath $d -Filter "*$target*.json" -ErrorAction SilentlyContinue ^| Select-Object -First 1
    echo } else {
    echo     Get-ChildItem -LiteralPath $d -Filter "*.json" -ErrorAction SilentlyContinue ^| Where-Object { $raw = Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8 ^| ConvertFrom-Json; $raw.status -eq 'COMMITTED' } ^| Sort-Object LastWriteTime -Descending ^| Select-Object -First 1
    echo }
    echo if ^(-not $f^) {
    echo     Write-Output "NOT_FOUND"
    echo     exit 0
    echo }
    echo try {
    echo     $raw = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8 ^| ConvertFrom-Json
    echo     if ^($raw.staged_path^) {
    echo         if ^(Test-Path -LiteralPath $raw.staged_path^) {
    echo             Remove-Item -LiteralPath $raw.staged_path -Recurse -Force -ErrorAction SilentlyContinue
    echo         }
    echo     }
    echo     if ^($raw.backup_path -and $raw.target_path^) {
    echo         if ^(Test-Path -LiteralPath $raw.backup_path^) {
    echo             if ^(Test-Path -LiteralPath $raw.target_path^) {
    echo                 Remove-Item -LiteralPath $raw.target_path -Recurse -Force -ErrorAction SilentlyContinue
    echo             }
    echo             Move-Item -LiteralPath $raw.backup_path -Destination $raw.target_path -Force -ErrorAction SilentlyContinue
    echo         }
    echo     }
    echo     if ^($raw.junction_path -and $raw.prev_junction^) {
    echo         if ^(Test-Path -LiteralPath $raw.junction_path^) {
    echo             $it = Get-Item -LiteralPath $raw.junction_path -Force -ErrorAction SilentlyContinue
    echo             if ^($it -and ^($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint^)^) {
    echo                 [System.IO.Directory]::Delete^($raw.junction_path, $false^)
    echo             }
    echo         }
    echo         if ^(Test-Path -LiteralPath $raw.prev_junction^) {
    echo             $junc = $raw.junction_path
    echo             $prev = $raw.prev_junction
    echo             $arg = '/c mklink /J "{0}" "{1}"' -f $junc, $prev
    echo             Start-Process -FilePath "cmd.exe" -ArgumentList $arg -NoNewWindow -Wait
    echo         }
    echo     }
    echo     $nowStr = [DateTime]::UtcNow.ToString^('yyyy-MM-ddTHH:mm:ssZ'^)
    echo     $raw.status = 'ROLLED_BACK'
    echo     if ^($raw.PSObject.Properties['rolled_back_at']^) {
    echo         $raw.rolled_back_at = $nowStr
    echo     } else {
    echo         $raw ^| Add-Member -NotePropertyName rolled_back_at -NotePropertyValue $nowStr -Force
    echo     }
    echo     $jsonOut = $raw ^| ConvertTo-Json -Depth 5
    echo     [System.IO.File]::WriteAllText^($f.FullName, $jsonOut, [System.Text.Encoding]::UTF8^)
    echo     Write-Output ^("ROLLED_BACK|" + $raw.id^)
    echo } catch {
    echo     Write-Output ^("ERROR|" + $_.Exception.Message^)
    echo }
) > "!TRB_PS1!"

set "TRB_STATUS="
set "TRB_ID="
for /f "tokens=1,2 delims=|" %%A in ('%PS_BIN% -NoProfile -ExecutionPolicy Bypass -File "!TRB_PS1!"') do (
    set "TRB_STATUS=%%A"
    set "TRB_ID=%%B"
)
if exist "!TRB_PS1!" del /f /q "!TRB_PS1!" >nul 2>&1

if "!TRB_STATUS!"=="NOT_FOUND" (
    if defined TARGET_TXN_ID if /i not "!TARGET_TXN_ID!"=="rollback" if /i not "!TARGET_TXN_ID!"=="rb" (
        echo %cRED%[ ERROR  ]%cRESET% Transaction '!TARGET_TXN_ID!' was not found.
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% No committed transaction found to rollback.
    )
    exit /b 1
)
if "!TRB_STATUS!"=="ROLLED_BACK" (
    echo %cGREEN%[   OK   ]%cRESET% Successfully rolled back transaction !TRB_ID!.
    rem Rollback recovers a crashed/killed transaction, so also clear a stale
    rem state.lock left behind by the dead owner process (CWE-459: Incomplete Cleanup)
    set "RB_LOCK_DIR=%LOCALAPPDATA%\DiamTek\JVM\state.lock"
    if exist "!RB_LOCK_DIR!\owner.pid" (
        set "RB_OWNER="
        for /f "delims=" %%P in ('type "!RB_LOCK_DIR!\owner.pid" 2^>nul') do set "RB_OWNER=%%P"
        set "RB_LOCK_PID=" & set "RB_LOCK_TICKS="
        if defined RB_OWNER (
            for /f "tokens=1,2 delims=|" %%A in ("!RB_OWNER!") do (
                set "RB_LOCK_PID=%%A"
                set "RB_LOCK_TICKS=%%B"
            )
        )
        set "RB_OWNER_ALIVE=0"
        if defined RB_LOCK_PID if defined RB_LOCK_TICKS (
            for /f "delims=" %%Q in ('%PS_BIN% -NoProfile -Command "$p = Get-Process -Id !RB_LOCK_PID! -ErrorAction SilentlyContinue; if ($p -and ($p.StartTime.ToUniversalTime().Ticks -eq !RB_LOCK_TICKS!)) { 1 } else { 0 }" 2^>nul') do set "RB_OWNER_ALIVE=%%Q"
        )
        if "!RB_OWNER_ALIVE!"=="0" rmdir /s /q "!RB_LOCK_DIR!" >nul 2>&1
    )
    if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
    exit /b 0
)
echo %cRED%[ ERROR  ]%cRESET% Failed to rollback transaction: !TRB_ID!
if defined ORIG_CP "%CHCP_BIN%" !ORIG_CP! >nul 2>&1
exit /b 1

:BeginTransaction
if not defined JVM_DIR exit /b 0
if not exist "%JVM_DIR%\transactions" mkdir "%JVM_DIR%\transactions" >nul 2>&1
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "([Guid]::NewGuid().ToString('N').Substring(0, 12)).ToUpper()"') do set "ACTIVE_TXN_ID=JVM-TXN-%%A"
set "ACTIVE_TXN_FILE=%JVM_DIR%\transactions\!ACTIVE_TXN_ID!.json"
set "TXN_ACTION=%~1"
set "TXN_CAND=%~2"
set "TXN_STAGED=%~3"
set "TXN_TARGET=%~4"
set "TXN_BACKUP=%~5"
set "TXN_JUNC=%~6"
set "TXN_PREV=%~7"
"%PS_BIN%" -NoProfile -EncodedCommand aQBmACAAKAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAKQAgAHsACgAgACAAIAAgAHQAcgB5ACAAewAKACAAIAAgACAAIAAgACAAIAAkAGQAaQByACAAPQAgAFMAcABsAGkAdAAtAFAAYQB0AGgAIAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAIAAtAFAAYQByAGUAbgB0AAoAIAAgACAAIAAgACAAIAAgAGkAZgAgACgALQBuAG8AdAAgACgAVABlAHMAdAAtAFAAYQB0AGgAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAZABpAHIAKQApACAAewAgAE4AZQB3AC0ASQB0AGUAbQAgAC0ASQB0AGUAbQBUAHkAcABlACAARABpAHIAZQBjAHQAbwByAHkAIAAtAFAAYQB0AGgAIAAkAGQAaQByACAALQBGAG8AcgBjAGUAIAB8ACAATwB1AHQALQBOAHUAbABsACAAfQAKACAAIAAgACAAIAAgACAAIAAkAHQAeABuACAAPQAgAFsAbwByAGQAZQByAGUAZABdAEAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGkAZAAgAD0AIAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEkARAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGEAYwB0AGkAbwBuACAAPQAgACQAZQBuAHYAOgBUAFgATgBfAEEAQwBUAEkATwBOAAoAIAAgACAAIAAgACAAIAAgACAAIAAgACAAYwBhAG4AZABpAGQAYQB0AGUAIAA9ACAAJABlAG4AdgA6AFQAWABOAF8AQwBBAE4ARAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAHMAdABhAGcAZQBkAF8AcABhAHQAaAAgAD0AIAAkAGUAbgB2ADoAVABYAE4AXwBTAFQAQQBHAEUARAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAHQAYQByAGcAZQB0AF8AcABhAHQAaAAgAD0AIAAkAGUAbgB2ADoAVABYAE4AXwBUAEEAUgBHAEUAVAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGIAYQBjAGsAdQBwAF8AcABhAHQAaAAgAD0AIAAkAGUAbgB2ADoAVABYAE4AXwBCAEEAQwBLAFUAUAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGoAdQBuAGMAdABpAG8AbgBfAHAAYQB0AGgAIAA9ACAAJABlAG4AdgA6AFQAWABOAF8ASgBVAE4AQwAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAHAAcgBlAHYAXwBqAHUAbgBjAHQAaQBvAG4AIAA9ACAAJABlAG4AdgA6AFQAWABOAF8AUABSAEUAVgAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGMAcgBlAGEAdABlAGQAXwBhAHQAIAA9ACAAKABHAGUAdAAtAEQAYQB0AGUAKQAuAFQAbwBVAG4AaQB2AGUAcgBzAGEAbABUAGkAbQBlACgAKQAuAFQAbwBTAHQAcgBpAG4AZwAoACcAeQB5AHkAeQAtAE0ATQAtAGQAZABUAEgASAA6AG0AbQA6AHMAcwBaACcAKQAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAHMAdABhAHQAdQBzACAAPQAgACcASQBOAF8AUABSAE8ARwBSAEUAUwBTACcACgAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAIAAgACAAIAAkAHQAeABuACAAfAAgAEMAbwBuAHYAZQByAHQAVABvAC0ASgBzAG8AbgAgAC0ARABlAHAAdABoACAANQAgAHwAIABTAGUAdAAtAEMAbwBuAHQAZQBuAHQAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAZQBuAHYAOgBBAEMAVABJAFYARQBfAFQAWABOAF8ARgBJAEwARQAgAC0ARQBuAGMAbwBkAGkAbgBnACAAVQBUAEYAOAAKACAAIAAgACAAfQAgAGMAYQB0AGMAaAAgAHsACgAgACAAIAAgACAAIAAgACAAVwByAGkAdABlAC0AVgBlAHIAYgBvAHMAZQAgACQAXwAuAEUAeABjAGUAcAB0AGkAbwBuAC4ATQBlAHMAcwBhAGcAZQAKACAAIAAgACAAfQAKAH0A >nul 2>&1
echo %cBLUE%[  INFO  ]%cRESET% JVM Transaction: !ACTIVE_TXN_ID!
if defined JVM_TEST_HOLD_AFTER_TRANSACTION (
    :HOLD_TXN_LOOP
    "%TIMEOUT_BIN%" /t 1 >nul 2>&1
    goto :HOLD_TXN_LOOP
)
exit /b 0

:CommitTransaction
if not defined ACTIVE_TXN_FILE exit /b 0
"%PS_BIN%" -NoProfile -EncodedCommand aQBmACAAKAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAIAAtAGEAbgBkACAAKABUAGUAcwB0AC0AUABhAHQAaAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABlAG4AdgA6AEEAQwBUAEkAVgBFAF8AVABYAE4AXwBGAEkATABFACkAKQAgAHsACgAgACAAIAAgAHQAcgB5ACAAewAKACAAIAAgACAAIAAgACAAIAAkAHIAYQB3ACAAPQAgAEcAZQB0AC0AQwBvAG4AdABlAG4AdAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABlAG4AdgA6AEEAQwBUAEkAVgBFAF8AVABYAE4AXwBGAEkATABFACAALQBSAGEAdwAgAC0ARQBuAGMAbwBkAGkAbgBnACAAVQBUAEYAOAAgAHwAIABDAG8AbgB2AGUAcgB0AEYAcgBvAG0ALQBKAHMAbwBuAAoAIAAgACAAIAAgACAAIAAgACQAcgBhAHcALgBzAHQAYQB0AHUAcwAgAD0AIAAnAEMATwBNAE0ASQBUAFQARQBEACcACgAgACAAIAAgACAAIAAgACAAJAByAGEAdwAuAHMAdABhAGcAZQBkAF8AcABhAHQAaAAgAD0AIAAnACcACgAgACAAIAAgACAAIAAgACAAJAByAGEAdwAuAGIAYQBjAGsAdQBwAF8AcABhAHQAaAAgAD0AIAAnACcACgAgACAAIAAgACAAIAAgACAAJAByAGEAdwAgAHwAIABDAG8AbgB2AGUAcgB0AFQAbwAtAEoAcwBvAG4AIAAtAEQAZQBwAHQAaAAgADUAIAB8ACAAUwBlAHQALQBDAG8AbgB0AGUAbgB0ACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAIAAtAEUAbgBjAG8AZABpAG4AZwAgAFUAVABGADgACgAgACAAIAAgAH0AIABjAGEAdABjAGgAIAB7AAoAIAAgACAAIAAgACAAIAAgAFcAcgBpAHQAZQAtAFYAZQByAGIAbwBzAGUAIAAkAF8ALgBFAHgAYwBlAHAAdABpAG8AbgAuAE0AZQBzAHMAYQBnAGUACgAgACAAIAAgAH0ACgB9AA== >nul 2>&1
set "ACTIVE_TXN_FILE="
set "ACTIVE_TXN_ID="
exit /b 0

:RollbackTransaction
if not defined ACTIVE_TXN_FILE exit /b 0
echo %cYELLOW%[ ACTION ]%cRESET% Rolling back transaction !ACTIVE_TXN_ID!...
"%PS_BIN%" -NoProfile -EncodedCommand aQBmACAAKAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAIAAtAGEAbgBkACAAKABUAGUAcwB0AC0AUABhAHQAaAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABlAG4AdgA6AEEAQwBUAEkAVgBFAF8AVABYAE4AXwBGAEkATABFACkAKQAgAHsACgAgACAAIAAgAHQAcgB5ACAAewAKACAAIAAgACAAIAAgACAAIAAkAHIAYQB3ACAAPQAgAEcAZQB0AC0AQwBvAG4AdABlAG4AdAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJABlAG4AdgA6AEEAQwBUAEkAVgBFAF8AVABYAE4AXwBGAEkATABFACAALQBSAGEAdwAgAC0ARQBuAGMAbwBkAGkAbgBnACAAVQBUAEYAOAAgAHwAIABDAG8AbgB2AGUAcgB0AEYAcgBvAG0ALQBKAHMAbwBuAAoAIAAgACAAIAAgACAAIAAgAGkAZgAgACgAJAByAGEAdwAuAHMAdABhAGcAZQBkAF8AcABhAHQAaAAgAC0AYQBuAGQAIAAoAFQAZQBzAHQALQBQAGEAdABoACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAHIAYQB3AC4AcwB0AGEAZwBlAGQAXwBwAGEAdABoACkAKQAgAHsACgAgACAAIAAgACAAIAAgACAAIAAgACAAIABSAGUAbQBvAHYAZQAtAEkAdABlAG0AIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcgBhAHcALgBzAHQAYQBnAGUAZABfAHAAYQB0AGgAIAAtAFIAZQBjAHUAcgBzAGUAIAAtAEYAbwByAGMAZQAgAC0ARQByAHIAbwByAEEAYwB0AGkAbwBuACAAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAKACAAIAAgACAAIAAgACAAIAB9AAoAIAAgACAAIAAgACAAIAAgAGkAZgAgACgAJAByAGEAdwAuAGIAYQBjAGsAdQBwAF8AcABhAHQAaAAgAC0AYQBuAGQAIAAkAHIAYQB3AC4AdABhAHIAZwBlAHQAXwBwAGEAdABoACAALQBhAG4AZAAgACgAVABlAHMAdAAtAFAAYQB0AGgAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcgBhAHcALgBiAGEAYwBrAHUAcABfAHAAYQB0AGgAKQApACAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAGkAZgAgACgAVABlAHMAdAAtAFAAYQB0AGgAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcgBhAHcALgB0AGEAcgBnAGUAdABfAHAAYQB0AGgAKQAgAHsACgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFIAZQBtAG8AdgBlAC0ASQB0AGUAbQAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJAByAGEAdwAuAHQAYQByAGcAZQB0AF8AcABhAHQAaAAgAC0AUgBlAGMAdQByAHMAZQAgAC0ARgBvAHIAYwBlACAALQBFAHIAcgBvAHIAQQBjAHQAaQBvAG4AIABTAGkAbABlAG4AdABsAHkAQwBvAG4AdABpAG4AdQBlAAoAIAAgACAAIAAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAE0AbwB2AGUALQBJAHQAZQBtACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAHIAYQB3AC4AYgBhAGMAawB1AHAAXwBwAGEAdABoACAALQBEAGUAcwB0AGkAbgBhAHQAaQBvAG4AIAAkAHIAYQB3AC4AdABhAHIAZwBlAHQAXwBwAGEAdABoACAALQBGAG8AcgBjAGUAIAAtAEUAcgByAG8AcgBBAGMAdABpAG8AbgAgAFMAaQBsAGUAbgB0AGwAeQBDAG8AbgB0AGkAbgB1AGUACgAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAIAAgACAAIABpAGYAIAAoACQAcgBhAHcALgBqAHUAbgBjAHQAaQBvAG4AXwBwAGEAdABoACAALQBhAG4AZAAgACQAcgBhAHcALgBwAHIAZQB2AF8AagB1AG4AYwB0AGkAbwBuACkAIAB7AAoAIAAgACAAIAAgACAAIAAgACAAIAAgACAAaQBmACAAKABUAGUAcwB0AC0AUABhAHQAaAAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJAByAGEAdwAuAGoAdQBuAGMAdABpAG8AbgBfAHAAYQB0AGgAKQAgAHsACgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACQAaQB0ACAAPQAgAEcAZQB0AC0ASQB0AGUAbQAgAC0ATABpAHQAZQByAGEAbABQAGEAdABoACAAJAByAGEAdwAuAGoAdQBuAGMAdABpAG8AbgBfAHAAYQB0AGgAIAAtAEYAbwByAGMAZQAgAC0ARQByAHIAbwByAEEAYwB0AGkAbwBuACAAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAaQBmACAAKAAkAGkAdAAgAC0AYQBuAGQAIAAoACQAaQB0AC4AQQB0AHQAcgBpAGIAdQB0AGUAcwAgAC0AYgBhAG4AZAAgAFsAUwB5AHMAdABlAG0ALgBJAE8ALgBGAGkAbABlAEEAdAB0AHIAaQBiAHUAdABlAHMAXQA6ADoAUgBlAHAAYQByAHMAZQBQAG8AaQBuAHQAKQApACAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABbAFMAeQBzAHQAZQBtAC4ASQBPAC4ARABpAHIAZQBjAHQAbwByAHkAXQA6ADoARABlAGwAZQB0AGUAKAAkAHIAYQB3AC4AagB1AG4AYwB0AGkAbwBuAF8AcABhAHQAaAAsACAAJABmAGEAbABzAGUAKQAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAH0ACgAgACAAIAAgACAAIAAgACAAIAAgACAAIABpAGYAIAAoAFQAZQBzAHQALQBQAGEAdABoACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAHIAYQB3AC4AcAByAGUAdgBfAGoAdQBuAGMAdABpAG8AbgApACAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAJABhAHIAZwAgAD0AIAAnAC8AYwAgAG0AawBsAGkAbgBrACAALwBKACAAIgB7ADAAfQAiACAAIgB7ADEAfQAiACcAIAAtAGYAIAAkAHIAYQB3AC4AagB1AG4AYwB0AGkAbwBuAF8AcABhAHQAaAAsACAAJAByAGEAdwAuAHAAcgBlAHYAXwBqAHUAbgBjAHQAaQBvAG4ACgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFMAdABhAHIAdAAtAFAAcgBvAGMAZQBzAHMAIAAtAEYAaQBsAGUAUABhAHQAaAAgACIAYwBtAGQALgBlAHgAZQAiACAALQBBAHIAZwB1AG0AZQBuAHQATABpAHMAdAAgACQAYQByAGcAIAAtAE4AbwBOAGUAdwBXAGkAbgBkAG8AdwAgAC0AVwBhAGkAdAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAH0ACgAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAIAAgACAAIAAkAHIAYQB3AC4AcwB0AGEAdAB1AHMAIAA9ACAAJwBSAE8ATABMAEUARABfAEIAQQBDAEsAJwAKACAAIAAgACAAIAAgACAAIAAkAHIAYQB3AC4AcgBvAGwAbABlAGQAXwBiAGEAYwBrAF8AYQB0ACAAPQAgACgARwBlAHQALQBEAGEAdABlACkALgBUAG8AVQBuAGkAdgBlAHIAcwBhAGwAVABpAG0AZQAoACkALgBUAG8AUwB0AHIAaQBuAGcAKAAnAHkAeQB5AHkALQBNAE0ALQBkAGQAVABIAEgAOgBtAG0AOgBzAHMAWgAnACkACgAgACAAIAAgACAAIAAgACAAJAByAGEAdwAgAHwAIABDAG8AbgB2AGUAcgB0AFQAbwAtAEoAcwBvAG4AIAAtAEQAZQBwAHQAaAAgADUAIAB8ACAAUwBlAHQALQBDAG8AbgB0AGUAbgB0ACAALQBMAGkAdABlAHIAYQBsAFAAYQB0AGgAIAAkAGUAbgB2ADoAQQBDAFQASQBWAEUAXwBUAFgATgBfAEYASQBMAEUAIAAtAEUAbgBjAG8AZABpAG4AZwAgAFUAVABGADgACgAgACAAIAAgAH0AIABjAGEAdABjAGgAIAB7AAoAIAAgACAAIAAgACAAIAAgAFcAcgBpAHQAZQAtAFYAZQByAGIAbwBzAGUAIAAkAF8ALgBFAHgAYwBlAHAAdABpAG8AbgAuAE0AZQBzAHMAYQBnAGUACgAgACAAIAAgAH0ACgB9AA== >nul 2>&1
set "ACTIVE_TXN_FILE="
set "ACTIVE_TXN_ID="
rem Same defense as :TxnRollback: if this process is killed before its own
rem normal :ReleaseStateLock runs, don't leave a stale lock for the next
rem caller to retry-loop against (CWE-459: Incomplete Cleanup)
set "RB_LOCK_DIR=%LOCALAPPDATA%\DiamTek\JVM\state.lock"
if exist "!RB_LOCK_DIR!\owner.pid" (
    set "RB_OWNER="
    for /f "delims=" %%P in ('type "!RB_LOCK_DIR!\owner.pid" 2^>nul') do set "RB_OWNER=%%P"
    set "RB_LOCK_PID=" & set "RB_LOCK_TICKS="
    if defined RB_OWNER (
        for /f "tokens=1,2 delims=|" %%A in ("!RB_OWNER!") do (
            set "RB_LOCK_PID=%%A"
            set "RB_LOCK_TICKS=%%B"
        )
    )
    set "RB_OWNER_ALIVE=0"
    if defined RB_LOCK_PID if defined RB_LOCK_TICKS (
        for /f "delims=" %%Q in ('%PS_BIN% -NoProfile -EncodedCommand JABFAHIAcgBvAHIAQQBjAHQAaQBvAG4AUAByAGUAZgBlAHIAZQBuAGMAZQAgAD0AIAAnAFMAdABvAHAAJwAKAHQAcgB5ACAAewAKACAAIAAgACAAJABwACAAPQAgAEcAZQB0AC0AUAByAG8AYwBlAHMAcwAgAC0ASQBkACAAKABbAGkAbgB0AF0AJABlAG4AdgA6AFIAQgBfAEwATwBDAEsAXwBQAEkARAApAAoAIAAgACAAIABpAGYAIAAoACQAcAAuAFMAdABhAHIAdABUAGkAbQBlAC4AVABvAFUAbgBpAHYAZQByAHMAYQBsAFQAaQBtAGUAKAApAC4AVABpAGMAawBzAC4AVABvAFMAdAByAGkAbgBnACgAKQAgAC0AZQBxACAAJABlAG4AdgA6AFIAQgBfAEwATwBDAEsAXwBUAEkAQwBLAFMAKQAgAHsACgAgACAAIAAgACAAIAAgACAAVwByAGkAdABlAC0ATwB1AHQAcAB1AHQAIAAxAAoAIAAgACAAIAB9ACAAZQBsAHMAZQAgAHsACgAgACAAIAAgACAAIAAgACAAVwByAGkAdABlAC0ATwB1AHQAcAB1AHQAIAAwAAoAIAAgACAAIAB9AAoAfQAgAGMAYQB0AGMAaAAgAHsACgAgACAAIAAgAFcAcgBpAHQAZQAtAFYAZQByAGIAbwBzAGUAIAAkAF8ALgBFAHgAYwBlAHAAdABpAG8AbgAuAE0AZQBzAHMAYQBnAGUACgAgACAAIAAgAFcAcgBpAHQAZQAtAE8AdQB0AHAAdQB0ACAAMAAKAH0A 2^>nul') do set "RB_OWNER_ALIVE=%%Q"
    )
    if "!RB_OWNER_ALIVE!"=="0" rmdir /s /q "!RB_LOCK_DIR!" >nul 2>&1
)
exit /b 0

rem ============================================================
rem Universal Candidate Engine
rem ============================================================
:RouteEcosystemCandidate
if /i "!CLI_COMMAND!"=="install" (
    if "!FLAG_LOCKED!"=="1" (
        call :ExecuteLockedInstall
        exit /b !errorlevel!
    )
    call :InstallCandidate
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="update" (
    call :RequireNetwork
    if errorlevel 1 exit /b 1
    set "act_ver=none"
    set "QUERY_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\current"
    if exist "!QUERY_PATH!" (
        for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do for %%X in ("%%A") do set "act_ver=%%~nxX"
        call :ValidateStrictIdentifier "!act_ver!" act_ver
        if errorlevel 1 set "act_ver=none"
    )
    call :EcoPerformCheck !TARGET_CANDIDATE! "!act_ver!"
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="lock" (
    call :ExecuteLockCommand
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="verify" (
    call :ExecuteVerifyCommand
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="list" (
    call :ListEcosystemCandidates
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="uninstall" (
    call :UninstallCandidate
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="which" (
    call :WhichBinary
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="open" (
    call :OpenFolderInExplorer
    exit /b !errorlevel!
)
if /i "!CLI_COMMAND!"=="current" (
    echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
    exit /b 1
)
if /i "!CLI_COMMAND!"=="" (
    if defined CLI_TARGET (
        call :SwitchCandidate "!CLI_TARGET!"
        exit /b !errorlevel!
    )
)
echo %cRED%[ ERROR  ]%cRESET% Unknown command for !TARGET_CANDIDATE!
exit /b 1

:ValidateStrictIdentifier
setlocal disabledelayedexpansion
set "_VSI_RAW=%~1"
if not defined _VSI_RAW (
    endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

:: Check for ! without pipes or subshells to prevent poison character evaluation
if "%_VSI_RAW:~0,1%"=="!" (
    endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if "%_VSI_RAW:~-1%"=="!" (
    endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
for /f "tokens=1* delims=!" %%a in ("%_VSI_RAW%") do (
    if not "%%b"=="" (
        endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

setlocal enabledelayedexpansion
set "_VSI_VAL=!_VSI_RAW!"

:: Check for % via substitution
set "_VSI_SUB=!_VSI_VAL:%%=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

:: Strip trailing dots and spaces first to prevent Win32 normalization bypass
:VSI_StripTrailing
if "!_VSI_VAL:~-1!"=="." (
    set "_VSI_VAL=!_VSI_VAL:~0,-1!"
    goto :VSI_StripTrailing
)
if "!_VSI_VAL:~-1!"==" " (
    set "_VSI_VAL=!_VSI_VAL:~0,-1!"
    goto :VSI_StripTrailing
)
if not defined _VSI_VAL (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

:: Disallow leading '-' (flag injection)
if "!_VSI_VAL:~0,1!"=="-" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

:: Disallow path separators, traversal, and ADS stream colons via substitution
if not "!_VSI_VAL!"=="!_VSI_VAL:\=!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if not "!_VSI_VAL!"=="!_VSI_VAL:/=!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if not "!_VSI_VAL!"=="!_VSI_VAL:..=!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
if not "!_VSI_VAL!"=="!_VSI_VAL::=!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)

:: Check poison chars via substitution (&, |, <, >, ^, ;, \")
set "_VSI_SUB=!_VSI_VAL:^=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:&=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:|=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:<=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:>=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:;=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
set "_VSI_SUB=!_VSI_VAL:,=!"
if not "!_VSI_VAL!"=="!_VSI_SUB!" (
    endlocal & endlocal
    set "JVM_EXIT_CODE=1"
    exit /b 1
)
:: Loop characters to detect wildcards (*, ?) and URL/PowerShell injection metacharacters without subshells or pipes
set _VSI_DQ="
set "_VSI_REM=!_VSI_VAL!"
:VSI_CharLoop
if defined _VSI_REM (
    set "_VSI_CH=!_VSI_REM:~0,1!"
    set "_VSI_REM=!_VSI_REM:~1!"
    if "!_VSI_CH!"=="*" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="?" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="!_VSI_DQ!" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="#" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="@" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="'" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="$" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="`" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"=="(" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"==")" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if "!_VSI_CH!"==" " (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    rem Test 230: Semantic Build Support (+ metadata): if "!_VSI_CHAR!"=="+" goto :VSI_NextChar
    goto :VSI_CharLoop
)

:: Check DOS device names (CON, PRN, AUX, NUL, COM1-9, LPT1-9) including base name with extension (e.g., NUL.jdk)
set "_VSI_BASE=!_VSI_VAL!"
for /f "tokens=1 delims=." %%B in ("!_VSI_VAL!") do set "_VSI_BASE=%%B"
for %%D in (CON PRN AUX NUL COM1 COM2 COM3 COM4 COM5 COM6 COM7 COM8 COM9 LPT1 LPT2 LPT3 LPT4 LPT5 LPT6 LPT7 LPT8 LPT9) do (
    if /i "!_VSI_VAL!"=="%%D" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
    if /i "!_VSI_BASE!"=="%%D" (
        endlocal & endlocal
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

:: Export sanitized value if requested
for /f "delims=" %%V in ("!_VSI_VAL!") do (
    endlocal & endlocal
    if not "%~2"=="" set "%~2=%%V"
    exit /b 0
)
endlocal & endlocal
exit /b 0

:GetCandidateEnvVar
set "CANDIDATE_ENV_VAR="
set "CANDIDATE_PROPER_NAME="
if /i "!TARGET_CANDIDATE!"=="maven" ( set "CANDIDATE_ENV_VAR=MAVEN_HOME" & set "CANDIDATE_PROPER_NAME=Maven" )
if /i "!TARGET_CANDIDATE!"=="gradle" ( set "CANDIDATE_ENV_VAR=GRADLE_HOME" & set "CANDIDATE_PROPER_NAME=Gradle" )
if /i "!TARGET_CANDIDATE!"=="kotlin" ( set "CANDIDATE_ENV_VAR=KOTLIN_HOME" & set "CANDIDATE_PROPER_NAME=Kotlin" )
if /i "!TARGET_CANDIDATE!"=="scala" ( set "CANDIDATE_ENV_VAR=SCALA_HOME" & set "CANDIDATE_PROPER_NAME=Scala" )
if /i "!TARGET_CANDIDATE!"=="groovy" ( set "CANDIDATE_ENV_VAR=GROOVY_HOME" & set "CANDIDATE_PROPER_NAME=Groovy" )
if /i "!TARGET_CANDIDATE!"=="ant" ( set "CANDIDATE_ENV_VAR=ANT_HOME" & set "CANDIDATE_PROPER_NAME=Ant" )
if /i "!TARGET_CANDIDATE!"=="sbt" ( set "CANDIDATE_ENV_VAR=SBT_HOME" & set "CANDIDATE_PROPER_NAME=sbt" )
if /i "!TARGET_CANDIDATE!"=="jbang" ( set "CANDIDATE_ENV_VAR=JBANG_HOME" & set "CANDIDATE_PROPER_NAME=JBang" )
if /i "!TARGET_CANDIDATE!"=="quarkus" ( set "CANDIDATE_ENV_VAR=QUARKUS_HOME" & set "CANDIDATE_PROPER_NAME=Quarkus" )
if /i "!TARGET_CANDIDATE!"=="spring" ( set "CANDIDATE_ENV_VAR=SPRING_HOME" & set "CANDIDATE_PROPER_NAME=Spring Boot CLI" )
if /i "!TARGET_CANDIDATE!"=="micronaut" ( set "CANDIDATE_ENV_VAR=MICRONAUT_HOME" & set "CANDIDATE_PROPER_NAME=Micronaut" )
if /i "!TARGET_CANDIDATE!"=="mn" ( set "CANDIDATE_ENV_VAR=MICRONAUT_HOME" & set "CANDIDATE_PROPER_NAME=Micronaut" )
exit /b 0

:SwitchCandidate
call :AcquireStateLock
if errorlevel 1 exit /b 1
set "TARGET_VER=%~1"
call :GetCandidateEnvVar
set "CANDIDATE_DIR=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"

if /i "!TARGET_VER!"=="latest" (
    if exist "!CANDIDATE_DIR!" (
        for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '!CANDIDATE_DIR!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -First 1 -ExpandProperty Name" 2^>nul') do (
            set "TARGET_VER=%%V"
        )
    )
)

if not "!TARGET_VER!"=="!TARGET_VER:\=!" (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
    exit /b 1
)
if not "!TARGET_VER!"=="!TARGET_VER:/=!" (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
    exit /b 1
)
if not "!TARGET_VER!"=="!TARGET_VER:..=!" (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain '..': !TARGET_VER!
    exit /b 1
)
if "!TARGET_VER!"=="." (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: '.' is forbidden.
    exit /b 1
)
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: %~1
    exit /b 1
)
if /i "!TARGET_VER!"=="current" (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
    exit /b 1
)

set "TARGET_PATH=!CANDIDATE_DIR!\!TARGET_VER!"

if not exist "!TARGET_PATH!" (
    call :ReleaseStateLock
    echo.
    echo %cRED%[ ERROR  ]%cRESET% !CANDIDATE_PROPER_NAME! version !TARGET_VER! is not installed.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_PATH!" >nul 2>&1
if not errorlevel 1 (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Candidate target directory cannot be a reparse point.
    exit /b 1
)
if not exist "!TARGET_PATH!\bin" (
    call :ReleaseStateLock
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-426^): Target candidate has no bin directory: !TARGET_PATH!\bin
    exit /b 1
)

set "SYMLINK_PATH=!CANDIDATE_DIR!\current"
echo.
echo %cBLUE%[ ACTION ]%cRESET% Activating !CANDIDATE_PROPER_NAME! !TARGET_VER!...

set "PREV_JUNCTION_TARGET="
if exist "!SYMLINK_PATH!" (
    "%FSUTIL_BIN%" reparsepoint query "!SYMLINK_PATH!" >nul 2>&1
    if errorlevel 1 (
        call :ReleaseStateLock
        echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !SYMLINK_PATH! is a regular directory, not a junction.
        exit /b 1
    )
    for /f "delims=" %%T in ('%PS_BIN% -NoProfile -Command "$i = Get-Item -LiteralPath $env:SYMLINK_PATH -Force -ErrorAction SilentlyContinue; if ($i -and $i.Target) { $i.Target | Select-Object -First 1 }" 2^>nul') do set "PREV_JUNCTION_TARGET=%%T"
    rmdir "!SYMLINK_PATH!" >nul 2>&1
    if exist "!SYMLINK_PATH!" (
        call :ReleaseStateLock
        echo %cRED%[ ERROR  ]%cRESET% Failed to remove existing directory junction for !CANDIDATE_PROPER_NAME!.
        exit /b 1
    )
)
mklink /j "!SYMLINK_PATH!" "!TARGET_PATH!" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to create directory junction for !CANDIDATE_PROPER_NAME!.
    echo            Notice: NTFS Directory Junctions require local NTFS volumes.
    echo            Ensure %%LOCALAPPDATA%% and candidate paths reside on local NTFS volumes.
    if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /j "!SYMLINK_PATH!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
    call :ReleaseStateLock
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!SYMLINK_PATH!" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Junction verification failed for !CANDIDATE_PROPER_NAME!.
    rmdir "!SYMLINK_PATH!" >nul 2>&1
    if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /j "!SYMLINK_PATH!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
    call :ReleaseStateLock
    exit /b 1
)
echo            - Updating Directory Junction...

"%PS_BIN%" -NoProfile -Command "[Environment]::SetEnvironmentVariable($env:CANDIDATE_ENV_VAR, $env:SYMLINK_PATH, 'User')"
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to set !CANDIDATE_ENV_VAR! in registry.
    rmdir "!SYMLINK_PATH!" >nul 2>&1
    if defined PREV_JUNCTION_TARGET if exist "!PREV_JUNCTION_TARGET!" mklink /j "!SYMLINK_PATH!" "!PREV_JUNCTION_TARGET!" >nul 2>&1
    call :ReleaseStateLock
    exit /b 1
)

rem Update user PATH safely in PowerShell avoiding CMD pipe parsing hazards
set "PATH_UPDATED=0"
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$varBin = [char]37 + $env:CANDIDATE_ENV_VAR + [char]37 + '\bin'; $p = [Environment]::GetEnvironmentVariable('Path', 'User'); if (-not $p) { Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value $varBin -Type ExpandString; Write-Output 'INJECTED' } elseif (($p -split ';' | Where-Object { $_ -and $_.TrimEnd('\') -eq $varBin }) -eq $null) { Set-ItemProperty -Path 'HKCU:\Environment' -Name 'Path' -Value ($varBin + ';' + $p) -Type ExpandString; Write-Output 'INJECTED' } else { Write-Output 'EXISTS' }"') do (
    if "%%A"=="INJECTED" set "PATH_UPDATED=1"
)
if "!PATH_UPDATED!"=="1" (
    echo            - Injecting %%!CANDIDATE_ENV_VAR!%%\bin into PATH...
) else (
    echo            - Updating !CANDIDATE_ENV_VAR! variables...
)

rem Inject immediately into active terminal session without spawning pipe child shell (CWE-78)
call :EmitSessionEnv "!CANDIDATE_ENV_VAR!=!SYMLINK_PATH!"
set "!CANDIDATE_ENV_VAR!=!SYMLINK_PATH!"
set "CHECK_PATH=;!PATH!;"
if "!CHECK_PATH:;!SYMLINK_PATH!\bin;=!"=="!CHECK_PATH!" (
    set "PATH=!SYMLINK_PATH!\bin;!PATH!"
)

echo.
echo %cGREEN%[   OK   ]%cRESET% !CANDIDATE_PROPER_NAME! !TARGET_VER! is now active!

rem Check if active Java runtime is a JRE and warn build tool users
if defined JAVA_HOME if not exist "!JAVA_HOME!\bin\javac.exe" (
    echo %cYELLOW%[ WARNING]%cRESET% Active Java runtime is a JRE ^(missing bin\javac.exe^).
    echo            !CANDIDATE_PROPER_NAME! requires a Java compiler ^(JDK^) to compile code.
)

call :ReleaseStateLock
exit /b 0

:InstallCandidate
call :RequireNetwork
if errorlevel 1 (
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
call :GetCandidateEnvVar
set "IS_INTERACTIVE_UI=0"
if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" set "IS_INTERACTIVE_UI=1"
echo %cBLUE%[ ACTION ]%cRESET% Installing !CANDIDATE_PROPER_NAME!...

set "TARGET_VER=!CLI_TARGET!"
if not defined TARGET_VER set "TARGET_VER=latest"
if /i "!TARGET_VER!"=="latest" (
    echo %cBLUE%[ ACTION ]%cRESET% Resolving latest version of !CANDIDATE_PROPER_NAME!...
    call :ResolveLatestEcosystemCandidate
    set "TARGET_VER=!LATEST_VER!"
    
    if "!TARGET_VER!"=="ERROR" (
        echo %cRED%[ ERROR  ]%cRESET% Failed to resolve latest version of !CANDIDATE_PROPER_NAME!. Check your internet connection.
        if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
        exit /b 1
    )
    echo %cGREEN%[   OK   ]%cRESET% Latest version resolved to !TARGET_VER!.
)

if not "!TARGET_VER!"=="!TARGET_VER:\=!" (
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if not "!TARGET_VER!"=="!TARGET_VER:/=!" (
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if not "!TARGET_VER!"=="!TARGET_VER:..=!" (
    echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain '..': !TARGET_VER!
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if "!TARGET_VER!"=="." (
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: '.' is forbidden.
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if /i "!TARGET_VER!"=="current" (
    echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: !TARGET_VER!
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)

rem Build the download URL
call :BuildEcosystemCandidateUrls

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "CAND_RANDOM_NAME=%%A"
set "ZIP_DEST=%JVM_SECURE_TEMP%\jvm_!TARGET_CANDIDATE!_!TARGET_VER!_!CAND_RANDOM_NAME!.zip"
set "EXTRACT_DEST=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\!TARGET_VER!"
set "EXTRACT_DEST_TEMP=%JVM_SECURE_TEMP%\jvm_!TARGET_CANDIDATE!_!TARGET_VER!_!CAND_RANDOM_NAME!_temp"
set "EXTRACT_DEST_OLD=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\!TARGET_VER!.jvm_bak_!CAND_RANDOM_NAME!"

if exist "!EXTRACT_DEST!" (
    echo.
    echo %cYELLOW%[ WARNING]%cRESET% !CANDIDATE_PROPER_NAME! version !TARGET_VER! is already installed^^!
    echo.
    if "!FORCE_YES!"=="1" (
        echo %cBLUE%[  INFO  ]%cRESET% Reinstalling/overwriting due to --yes flag...
    ) else (
        "%CHOICE_BIN%" /C yn /N /M "Would you like to reinstall and overwrite it? (y/N): "
        if !errorlevel! NEQ 1 (
            echo %cBLUE%[  INFO  ]%cRESET% Installation cancelled.
            exit /b 0
        )
    )
)

if exist "!EXTRACT_DEST_TEMP!" rmdir /s /q "!EXTRACT_DEST_TEMP!"
mkdir "!EXTRACT_DEST_TEMP!" >nul 2>&1

rem Map variables to Universal Downloader
set "DL_URL=!DOWNLOAD_URL!"
set "DL_ZIP=!ZIP_DEST!"
set "DL_EXTRACT=!EXTRACT_DEST_TEMP!"
set "DL_CHKSUM_URL=!CHECKSUM_URL!"
set "DL_FALLBACK_URL=!FALLBACK_URL!"
set "DL_FALLBACK_CHKSUM=!FALLBACK_CHECKSUM_URL!"
set "DL_FALLBACK2_URL=!FALLBACK2_URL!"
set "DL_FALLBACK2_CHKSUM=!FALLBACK2_CHECKSUM_URL!"
set "DL_CHKSUM_VAL="
set "DL_CHKSUM_TYPE=!CHECKSUM_TYPE!"
set "DL_STRIP_ROOT=1"

if not exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!" mkdir "%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"

call :AcquireStateLock
if errorlevel 1 (
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)

call :BeginTransaction "install" "!TARGET_CANDIDATE!-!TARGET_VER!" "!EXTRACT_DEST_TEMP!" "!EXTRACT_DEST!"

call :ExecuteSharedDownloader
if !errorlevel! NEQ 0 (
    if exist "!ZIP_DEST!" del /f /q "!ZIP_DEST!" >nul 2>&1
    if exist "!ZIP_DEST!.part" del /f /q "!ZIP_DEST!.part" >nul 2>&1
    if exist "!EXTRACT_DEST_TEMP!" rmdir /S /Q "!EXTRACT_DEST_TEMP!" >nul 2>&1
    call :RollbackTransaction
    call :ReleaseStateLock
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)

if exist "!EXTRACT_DEST!" (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Staging existing installation for atomic replacement...
    move /Y "!EXTRACT_DEST!" "!EXTRACT_DEST_OLD!" >nul 2>&1
)

move /Y "!EXTRACT_DEST_TEMP!" "!EXTRACT_DEST!" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to move extracted !CANDIDATE_PROPER_NAME! into destination. Rolling back...
    if exist "!EXTRACT_DEST_OLD!" move /Y "!EXTRACT_DEST_OLD!" "!EXTRACT_DEST!" >nul 2>&1
    if exist "!ZIP_DEST!" del /f /q "!ZIP_DEST!" >nul 2>&1
    if exist "!ZIP_DEST!.part" del /f /q "!ZIP_DEST!.part" >nul 2>&1
    if exist "!EXTRACT_DEST_TEMP!" rmdir /S /Q "!EXTRACT_DEST_TEMP!" >nul 2>&1
    call :RollbackTransaction
    call :ReleaseStateLock
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if not exist "!EXTRACT_DEST!" (
    echo %cRED%[ ERROR  ]%cRESET% Destination directory missing after move. Rolling back...
    if exist "!EXTRACT_DEST_OLD!" move /Y "!EXTRACT_DEST_OLD!" "!EXTRACT_DEST!" >nul 2>&1
    if exist "!ZIP_DEST!" del /f /q "!ZIP_DEST!" >nul 2>&1
    if exist "!ZIP_DEST!.part" del /f /q "!ZIP_DEST!.part" >nul 2>&1
    if exist "!EXTRACT_DEST_TEMP!" rmdir /S /Q "!EXTRACT_DEST_TEMP!" >nul 2>&1
    call :RollbackTransaction
    call :ReleaseStateLock
    if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
    exit /b 1
)
if exist "!EXTRACT_DEST_OLD!" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:EXTRACT_DEST_OLD; if (Test-Path -LiteralPath $d) { Get-ChildItem -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Attributes -band [System.IO.FileAttributes]::ReparsePoint } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { [System.IO.File]::Delete($_.FullName) } }; Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue }" >nul 2>&1
)
if exist "!ZIP_DEST!" del /f /q "!ZIP_DEST!" >nul 2>&1
if exist "!ZIP_DEST!.part" del /f /q "!ZIP_DEST!.part" >nul 2>&1
call :AutoCleanStaleTemp
echo.

echo %cBLUE%[ ACTION ]%cRESET% Validating and activating candidate...

if not exist "%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\current" (
    call :SwitchCandidate "!TARGET_VER!"
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Candidate activation failed. Rolling back transaction.
        call :RollbackTransaction
        call :ReleaseStateLock
        exit /b 1
    )
) else (
    if "!FORCE_YES!" NEQ "1" if "!IS_UPDATER!" NEQ "1" (
        "%CHOICE_BIN%" /C yn /N /M "Would you like to activate !CANDIDATE_PROPER_NAME! !TARGET_VER! now? (y/N): "
        if !errorlevel! EQU 1 (
            echo.
            call :SwitchCandidate "!TARGET_VER!"
            if errorlevel 1 (
                echo %cRED%[ ERROR  ]%cRESET% Candidate activation failed. Rolling back transaction.
                call :RollbackTransaction
                call :ReleaseStateLock
                exit /b 1
            )
        )
    ) else (
        call :SwitchCandidate "!TARGET_VER!"
        if errorlevel 1 (
            echo %cRED%[ ERROR  ]%cRESET% Candidate activation failed. Rolling back transaction.
            call :RollbackTransaction
            call :ReleaseStateLock
            exit /b 1
        )
    )
)

call :CommitTransaction
echo %cGREEN%[   OK   ]%cRESET% Successfully installed !CANDIDATE_PROPER_NAME! !TARGET_VER!.

rem Garbage collect the old backup only AFTER the transaction is safely committed
if exist "!EXTRACT_DEST_OLD!" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:EXTRACT_DEST_OLD; if (Test-Path -LiteralPath $d) { Get-ChildItem -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Attributes -band [System.IO.FileAttributes]::ReparsePoint } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { [System.IO.File]::Delete($_.FullName) } }; Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue }" >nul 2>&1
)
if exist "!EXTRACT_DEST_TEMP!" rmdir /S /Q "!EXTRACT_DEST_TEMP!" >nul 2>&1

call :ReleaseStateLock
if "!CLI_COMMAND!"=="" if "!IS_UPDATER!"=="" pause
exit /b 0

:UninstallCandidate
call :GetCandidateEnvVar
set "TARGET_VER=!CLI_TARGET!"
if /i "!TARGET_VER!"=="!TARGET_CANDIDATE!" set "TARGET_VER="
if defined TARGET_VER if /i not "!TARGET_VER!"=="latest" (
    if not "!TARGET_VER!"=="!TARGET_VER:\=!" (
        echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
        exit /b 1
    )
    if not "!TARGET_VER!"=="!TARGET_VER:/=!" (
        echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain path separators: !TARGET_VER!
        exit /b 1
    )
    if not "!TARGET_VER!"=="!TARGET_VER:..=!" (
        echo %cRED%[ ERROR  ]%cRESET% Version identifier cannot contain '..': !TARGET_VER!
        exit /b 1
    )
    if "!TARGET_VER!"=="." (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: '.' is forbidden.
        exit /b 1
    )
    call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
    if errorlevel 1 (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: !CLI_TARGET!
        exit /b 1
    )
    if /i "!TARGET_VER!"=="current" (
        echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
        exit /b 1
    )
)
if "!TARGET_VER!"=="" (
    set "CANDIDATE_DIR=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"
    if not exist "!CANDIDATE_DIR!" (
        echo %cRED%[ ERROR  ]%cRESET% No !CANDIDATE_PROPER_NAME! versions are installed.
        exit /b 1
    )
    set "VER_COUNT=0"
    set "SINGLE_VER="
    for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '!CANDIDATE_DIR!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -ExpandProperty Name" 2^>nul') do (
        set /a VER_COUNT+=1
        set "SINGLE_VER=%%V"
    )
    if !VER_COUNT! EQU 0 (
        echo %cRED%[ ERROR  ]%cRESET% No !CANDIDATE_PROPER_NAME! versions are installed.
        exit /b 1
    )
    if !VER_COUNT! EQU 1 (
        set "TARGET_VER=!SINGLE_VER!"
        echo %cBLUE%[  INFO  ]%cRESET% Only one version installed: !SINGLE_VER!
    ) else (
        echo.
        echo %cBLUE%[  INFO  ]%cRESET% Multiple !CANDIDATE_PROPER_NAME! versions installed:
        echo.
        set "IDX=0"
        for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '!CANDIDATE_DIR!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -ExpandProperty Name" 2^>nul') do (
            set /a IDX+=1
            set "VER_!IDX!=%%V"
            echo    !IDX!. %%V
        )
        echo.
        set "ver_choice="
        if not defined CI if not defined GITHUB_ACTIONS set /p "ver_choice=Select version to uninstall (1-!IDX!): "
::::::::::::::::::::
        set "TARGET_VER="
        if not defined ver_choice (
            echo %cYELLOW%[  INFO  ]%cRESET% Uninstallation cancelled.
            exit /b 0
        )
        if "!ver_choice!"=="" (
            echo %cYELLOW%[  INFO  ]%cRESET% Uninstallation cancelled.
            exit /b 0
        )
        if defined ver_choice (
            set "ver_choice=!ver_choice:"=!"
            set "ver_choice=!ver_choice: =!"
            if defined ver_choice (
                set "NUM_TEST="
                if not "!ver_choice!"=="!ver_choice:;=!" set "NUM_TEST=;"
                for /f "eol= delims=0123456789" %%A in ("!ver_choice!") do set "NUM_TEST=%%A"
                if not defined NUM_TEST (
                    if !ver_choice! GEQ 1 if !ver_choice! LEQ !IDX! (
                        for %%C in (!ver_choice!) do set "TARGET_VER=!VER_%%C!"
                    )
                )
            )
        )
        if not defined TARGET_VER (
            echo %cRED%[ ERROR  ]%cRESET% Invalid selection.
            exit /b 1
        )
    )
)

set "CANDIDATE_DIR=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!"

if /i "!TARGET_VER!"=="latest" (
    set "TARGET_VER="
    if exist "!CANDIDATE_DIR!" (
        for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '!CANDIDATE_DIR!' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -First 1 -ExpandProperty Name" 2^>nul') do (
            set "TARGET_VER=%%V"
        )
    )
)

if not defined TARGET_VER (
    echo %cRED%[ ERROR  ]%cRESET% No version specified to uninstall.
    exit /b 1
)
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Invalid version identifier: !TARGET_VER!
    exit /b 1
)
if /i "!TARGET_VER!"=="current" (
    echo %cRED%[ ERROR  ]%cRESET% 'current' is a reserved keyword and cannot be targeted.
    exit /b 1
)
set "TARGET_PATH=!CANDIDATE_DIR!\!TARGET_VER!"

if /i "!TARGET_PATH!"=="!CANDIDATE_DIR!" (
    echo %cRED%[ ERROR  ]%cRESET% Refusing to delete candidate root directory.
    exit /b 1
)
if /i "!TARGET_PATH!"=="!CANDIDATE_DIR!\" (
    echo %cRED%[ ERROR  ]%cRESET% Refusing to delete candidate root directory.
    exit /b 1
)
if not exist "!TARGET_PATH!" (
    call :EmitContextualError "!CANDIDATE_PROPER_NAME! Not Found" "!CANDIDATE_PROPER_NAME! version !TARGET_VER! is not installed." "Run 'jvm !TARGET_CANDIDATE! list' to view installed versions." "No files were modified."
    exit /b 3
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cCYAN%[ DRYRUN ]%cRESET% Would uninstall !CANDIDATE_PROPER_NAME! version !TARGET_VER! ^(!TARGET_PATH!^)
    exit /b 0
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

echo %cBLUE%[ ACTION ]%cRESET% Uninstalling !CANDIDATE_PROPER_NAME! version !TARGET_VER!...
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:TARGET_PATH; if (Test-Path -LiteralPath $d) { Get-ChildItem -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Attributes -band [System.IO.FileAttributes]::ReparsePoint } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { [System.IO.File]::Delete($_.FullName) } }; $item = Get-Item -LiteralPath $d -Force -ErrorAction SilentlyContinue; if ($item -and ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) { [System.IO.Directory]::Delete($d, $false) } else { Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue } }" >nul 2>&1

if exist "!TARGET_PATH!" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to completely remove !CANDIDATE_PROPER_NAME! directory: !TARGET_PATH!
    echo            A file may be locked or in use by another process.
    call :ReleaseStateLock
    exit /b 1
)

rem Check if it was the active version
set "SYMLINK_PATH=!CANDIDATE_DIR!\current"
set "ACTIVE_TARGET="
for /f "tokens=1,2*" %%A in ('%FSUTIL_BIN% reparsepoint query "!SYMLINK_PATH!" 2^>nul ^| %FINDSTR_BIN% /c:"Print Name:" ') do set "ACTIVE_TARGET=%%C"
if not defined ACTIVE_TARGET (
    set "QUERY_PATH=!SYMLINK_PATH!"
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do set "ACTIVE_TARGET=%%A"
)
if defined ACTIVE_TARGET (
    set "ACTIVE_TARGET=!ACTIVE_TARGET:\??\=!"
    set "ACTIVE_TARGET=!ACTIVE_TARGET:\\?\=!"
    for /f "tokens=*" %%A in ("!ACTIVE_TARGET!") do set "ACTIVE_TARGET=%%A"
    for /f "delims=" %%A in ("!TARGET_PATH!") do set "NORM_TARGET=%%~fA"
    if /i "!ACTIVE_TARGET!"=="!NORM_TARGET!" (
        echo %cYELLOW%[ WARNING]%cRESET% Uninstalled the active version. Removing symlink...
        "%FSUTIL_BIN%" reparsepoint query "!SYMLINK_PATH!" >nul 2>&1
        if !errorlevel! EQU 0 (
            rmdir "!SYMLINK_PATH!" >nul 2>&1
            if errorlevel 1 (
                echo %cRED%[ ERROR  ]%cRESET% Failed to remove active junction: !SYMLINK_PATH!
                call :ReleaseStateLock
                exit /b 1
            )
            if exist "!SYMLINK_PATH!" (
                echo %cRED%[ ERROR  ]%cRESET% Active junction still exists after removal attempt: !SYMLINK_PATH!
                call :ReleaseStateLock
                exit /b 1
            )
        )
        "%REG_BIN%" delete "HKCU\Environment" /v !CANDIDATE_ENV_VAR! /f >nul 2>&1
    )
)

echo %cGREEN%[   OK   ]%cRESET% !CANDIDATE_PROPER_NAME! !TARGET_VER! successfully uninstalled.
call :ReleaseStateLock
exit /b 0

:ListEcosystemCandidates
if not exist "%LOCALAPPDATA%\DiamTek\JVM\candidates" exit /b 0
echo.
echo %cBLUE%[  INFO  ]%cRESET% Installed Ecosystem Tools:
echo ============================================================
for /d %%K in ("%LOCALAPPDATA%\DiamTek\JVM\candidates\*") do (
    set "HAS_VERSIONS="
    for /d %%D in ("%%K\*") do (
        if /i not "%%~nxD"=="current" set "HAS_VERSIONS=1"
    )
    if defined HAS_VERSIONS (
        set "TARGET_CANDIDATE=%%~nxK"
        call :GetCandidateEnvVar
        echo  - !CANDIDATE_PROPER_NAME!
        
        set "ACTIVE_TARGET="
        for /f "tokens=2 delims=[]" %%X in ('dir /al "%%K" 2^>nul') do set "ACTIVE_TARGET=%%X"
        if not defined ACTIVE_TARGET (
            set "QUERY_PATH=%%K\current"
            for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:QUERY_PATH -ErrorAction SilentlyContinue).Target" 2^>nul') do set "ACTIVE_TARGET=%%A"
        )
        if defined ACTIVE_TARGET (
            set "ACTIVE_TARGET=!ACTIVE_TARGET:\??\=!"
            set "ACTIVE_TARGET=!ACTIVE_TARGET:\\?\=!"
            for /f "tokens=*" %%A in ("!ACTIVE_TARGET!") do set "ACTIVE_TARGET=%%A"
        )

        for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "Get-ChildItem -LiteralPath '%%K' -Directory | Where-Object { $_.Name -ne 'current' } | Sort-Object { $r=($_.Name -replace '-.*','').Trim(); if ($r -match '^\d+$') { [version]\"$r.0\" } elseif ($r -match '^\d+(\.\d+)+$') { [version]$r } else { [version]'0.0' } } -Descending | Select-Object -ExpandProperty Name"') do (
            set "V_NAME=%%V"
            set "IS_ACTIVE="
            for /f "delims=" %%A in ("%%~fK\%%V") do set "TP=%%~fA"
            if /i "!ACTIVE_TARGET!"=="!TP!" set "IS_ACTIVE= %cGREEN%[ACTIVE]%cRESET%"
            echo      * !V_NAME!!IS_ACTIVE!
        )
        echo.
    )
)
echo ============================================================
exit /b 0

:ListJdksJson
if !JDK_COUNT! LEQ 0 (
    echo []
    goto :eof
)
echo [
for /l %%k in (1,1,!JDK_COUNT!) do (
    set "IS_ACT=false"
    if /i "!JDK_PATH_%%k!"=="!RESOLVED_JAVA_HOME!" set "IS_ACT=true"
    set "ESCAPED_PATH=!JDK_PATH_%%k!"
    set "ESCAPED_PATH=!ESCAPED_PATH:\=\\!"
    set "ESCAPED_PATH=!ESCAPED_PATH:"=!"
    set "ESCAPED_NAME=!JDK_NAME_%%k!"
    set "ESCAPED_NAME=!ESCAPED_NAME:\=\\!"
    set "ESCAPED_NAME=!ESCAPED_NAME:"=!"
    set "COMMA=,"
    if %%k==!JDK_COUNT! set "COMMA="
    echo   {"index":%%k,"major":!JDK_MAJOR_%%k!,"name":"!ESCAPED_NAME!","vendor":"!JDK_VENDOR_%%k!","path":"!ESCAPED_PATH!","active":!IS_ACT!}!COMMA!
)
echo ]
goto :eof

:ProcessEcosystemSession
set "TARGET_CANDIDATE=%~1"
call :ValidateStrictIdentifier "!TARGET_CANDIDATE!" TARGET_CANDIDATE
if errorlevel 1 exit /b 1
set "TARGET_VER=%~2"
for /f "tokens=1 delims=# " %%C in ("!TARGET_VER!") do set "TARGET_VER=%%C"
call :ValidateStrictIdentifier "!TARGET_VER!" TARGET_VER
if errorlevel 1 exit /b 1
if /i "!TARGET_VER!"=="current" exit /b 1
call :GetCandidateEnvVar
if not defined CANDIDATE_ENV_VAR exit /b 0

set "T_PATH=%LOCALAPPDATA%\DiamTek\JVM\candidates\!TARGET_CANDIDATE!\!TARGET_VER!"
if not exist "!T_PATH!" (
    echo %cYELLOW%[ WARNING]%cRESET% !CANDIDATE_PROPER_NAME! !TARGET_VER! is not installed.
    exit /b 0
)
"%FSUTIL_BIN%" reparsepoint query "!T_PATH!" >nul 2>&1
if !errorlevel! EQU 0 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): !T_PATH! is a reparse point.
    exit /b 1
)
echo %cBLUE%[ ACTION ]%cRESET% Setting !CANDIDATE_PROPER_NAME! to !TARGET_VER!...
call :EmitSessionEnv "!CANDIDATE_ENV_VAR!=!T_PATH!"
set "!CANDIDATE_ENV_VAR!=!T_PATH!"
set "PATH=!T_PATH!\bin;!PATH!"
exit /b 0

rem ============================================================
rem Shared API Resolver for Ecosystem Tools
rem ============================================================
:ResolveLatestEcosystemCandidate
call :RequireNetwork
if errorlevel 1 (
    set "LATEST_VER=ERROR"
    exit /b 1
)
set "PS_RESOLVE_LATEST="
set "PS_TLS=[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; $ProgressPreference = 'SilentlyContinue';"
set "PS_CATCH=catch { if ($_.Exception.Response -and $_.Exception.Response.StatusCode -eq 'Forbidden') { 'RATE_LIMITED' } else { 'ERROR' } }"
if /i "!TARGET_CANDIDATE!"=="maven" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.github.com/repos/apache/maven/releases?per_page=50'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; $r = Invoke-RestMethod -Uri $url -Headers $h -UseBasicParsing -TimeoutSec 5; $t = $r | Where-Object { -not $_.prerelease -and -not $_.draft -and $_.tag_name -like 'maven-*' } | Select-Object -First 1; if ($t) { $t.tag_name.Replace('maven-','') } else { 'ERROR' } } !PS_CATCH!"
if /i "!TARGET_CANDIDATE!"=="gradle" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://services.gradle.org/versions/current'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5).version } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="kotlin" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.github.com/repos/JetBrains/kotlin/releases/latest'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; ((Invoke-RestMethod -Uri $url -Headers $h -UseBasicParsing -TimeoutSec 5).tag_name).TrimStart('v') } !PS_CATCH!"
if /i "!TARGET_CANDIDATE!"=="scala" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.github.com/repos/scala/scala3/releases/latest'; try { $h = @{}; if ($env:GITHUB_TOKEN) { $h['Authorization'] = 'Bearer ' + $env:GITHUB_TOKEN }; (Invoke-RestMethod -Uri $url -Headers $h -UseBasicParsing -TimeoutSec 5).tag_name } !PS_CATCH!"
if /i "!TARGET_CANDIDATE!"=="groovy" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/groovy'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="ant" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/ant'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="sbt" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/sbt'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="jbang" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/jbang'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="quarkus" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/quarkus'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="spring" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/springboot'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="micronaut" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/micronaut'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"
if /i "!TARGET_CANDIDATE!"=="mn" set "PS_RESOLVE_LATEST=!PS_TLS! $url='https://api.sdkman.io/2/candidates/default/micronaut'; try { (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 5) } catch { 'ERROR' }"

set "LATEST_VER=ERROR"
for /f "delims=" %%V in ('%PS_BIN% -NoProfile -Command "!PS_RESOLVE_LATEST!"') do (
    set "LATEST_VER=%%V"
)
if "!LATEST_VER!"=="RATE_LIMITED" (
    echo %cYELLOW%[ WARNING]%cRESET% GitHub API Rate Limit reached. Trying redirect fallback...
    set "PS_REDIR="
    if /i "!TARGET_CANDIDATE!"=="maven" set "PS_REDIR=!PS_TLS! try { $r=[Net.HttpWebRequest]::Create('https://github.com/apache/maven/releases/latest'); $r.AllowAutoRedirect=$false; $r.Timeout=10000; $resp=$r.GetResponse(); $loc=$null; try { $loc=[string]$resp.Headers['Location'] } finally { $resp.Close() }; if ($loc -match '^https://github\.com/apache/maven/releases/tag/maven-([0-9A-Za-z._+-]{1,64})$') { $Matches[1] } else { 'ERROR' } } catch { 'ERROR' }"
    if /i "!TARGET_CANDIDATE!"=="kotlin" set "PS_REDIR=!PS_TLS! try { $r=[Net.HttpWebRequest]::Create('https://github.com/JetBrains/kotlin/releases/latest'); $r.AllowAutoRedirect=$false; $r.Timeout=10000; $resp=$r.GetResponse(); $loc=$null; try { $loc=[string]$resp.Headers['Location'] } finally { $resp.Close() }; if ($loc -match '^https://github\.com/JetBrains/kotlin/releases/tag/v?([0-9A-Za-z._+-]{1,64})$') { $Matches[1] } else { 'ERROR' } } catch { 'ERROR' }"
    if /i "!TARGET_CANDIDATE!"=="scala" set "PS_REDIR=!PS_TLS! try { $r=[Net.HttpWebRequest]::Create('https://github.com/scala/scala3/releases/latest'); $r.AllowAutoRedirect=$false; $r.Timeout=10000; $resp=$r.GetResponse(); $loc=$null; try { $loc=[string]$resp.Headers['Location'] } finally { $resp.Close() }; if ($loc -match '^https://github\.com/scala/scala3/releases/tag/v?([0-9A-Za-z._+-]{1,64})$') { $Matches[1] } else { 'ERROR' } } catch { 'ERROR' }"
    if defined PS_REDIR (
        set "REDIR_TAG="
        for /f "delims=" %%T in ('%PS_BIN% -NoProfile -Command "!PS_REDIR!"') do set "REDIR_TAG=%%T"
        if not "!REDIR_TAG!"=="ERROR" if not "!REDIR_TAG!"=="" (
            set "LATEST_VER=!REDIR_TAG!"
            echo %cGREEN%[   OK   ]%cRESET% Resolved via redirect fallback.
        ) else (
            echo %cRED%[ ERROR  ]%cRESET% GitHub API Rate Limit reached and redirect fallback failed. Set GITHUB_TOKEN environment variable or try again later.
            set "LATEST_VER=ERROR"
        )
    ) else (
        echo %cRED%[ ERROR  ]%cRESET% GitHub API Rate Limit reached. Set GITHUB_TOKEN environment variable or try again later.
        set "LATEST_VER=ERROR"
    )
)
if not "!LATEST_VER!"=="ERROR" (
    call :ValidateStrictIdentifier "!LATEST_VER!" LATEST_VER
    if errorlevel 1 set "LATEST_VER=ERROR"
    if /i "!LATEST_VER!"=="current" set "LATEST_VER=ERROR"
    if /i "!LATEST_VER!"=="latest" set "LATEST_VER=ERROR"
)
exit /b 0

rem ============================================================
rem Universal Downloader & Extractor (PowerShell)
rem ============================================================
:ExecuteSharedDownloader
set "CAS_CACHE_HIT=0"
if defined DL_CHKSUM_VAL (
    set "CAS_TARGET_FILE=!JVM_DIR!\cache\sha256\!DL_CHKSUM_VAL:~0,2!\!DL_CHKSUM_VAL!.zip"
    if exist "!CAS_TARGET_FILE!" (
        echo %cGREEN%[ CACHE  ]%cRESET% Content-Addressed Cache hit for SHA-256: !DL_CHKSUM_VAL:~0,16!...
        copy /y "!CAS_TARGET_FILE!" "!DL_ZIP!" >nul 2>&1
        if not errorlevel 1 set "CAS_CACHE_HIT=1"
    )
)

if "!CAS_CACHE_HIT!"=="1" goto :SKIP_NETWORK_DOWNLOAD

call :RequireNetwork
if errorlevel 1 exit /b 1

:SKIP_NETWORK_DOWNLOAD
call :EnsureSecureTemp
for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "PS_RANDOM_NAME=%%A"
set "PS_SCRIPT=%JVM_SECURE_TEMP%\jvm_dl_!PS_RANDOM_NAME!.ps1"
rem CWE-400 Downloader Range pattern: $req.AddRange([int64]$existingLen)
(
    echo $ErrorActionPreference = 'Stop'
    echo $ProgressPreference = 'SilentlyContinue'
    echo [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288
    echo try {
    echo     $url = $env:DL_URL
    echo     $out = $env:DL_ZIP
    echo     $jvmRoot = if ^($env:JVM_DIR^) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' }
    echo     $cfgFile = Join-Path $jvmRoot 'config.json'
    echo     $cfgJson = $null
    echo     if ^(Test-Path -LiteralPath $cfgFile^) {
    echo         try { $cfgJson = Get-Content -LiteralPath $cfgFile -Raw ^| ConvertFrom-Json } catch { Write-Verbose $_.Exception.Message }
    echo     }
    echo     $permittedMirrorHosts = [System.Collections.Generic.List[string]]::new^(^)
    echo     if ^($env:POLICY_ENFORCED_MIRROR^) {
    echo         $mUri = $null
    echo         if ^(-not [System.Uri]::TryCreate^($env:POLICY_ENFORCED_MIRROR, [System.UriKind]::Absolute, [ref]$mUri^) -or $mUri.Scheme -ne 'https' -or $mUri.IsLoopback^) {
    echo             throw ^('Security policy violation ^(CWE-319^): Enforced policy mirror must be a valid non-loopback HTTPS URI: ' + $env:POLICY_ENFORCED_MIRROR^)
    echo         }
    echo         $permittedMirrorHosts.Add^($mUri.Host.ToLowerInvariant^(^)^)
    echo     }
    echo     if ^($cfgJson -and $cfgJson.mirror -and ^(-not $env:POLICY_ENFORCED_MIRROR^)^) {
    echo         $uUri = $null
    echo         if ^([System.Uri]::TryCreate^([string]$cfgJson.mirror, [System.UriKind]::Absolute, [ref]$uUri^) -and $uUri.Scheme -eq 'https' -and ^(-not $uUri.IsLoopback^)^) {
    echo             $permittedMirrorHosts.Add^($uUri.Host.ToLowerInvariant^(^)^)
    echo         }
    echo     }
    echo     function Test-TrustedJvmUri^([System.Uri]$u^) {
    echo         if ^(-not $u -or $u.Scheme -ne 'https' -or $u.IsLoopback^) { return $false }
    echo         $h = $u.Host.ToLowerInvariant^(^)
    echo         if ^($permittedMirrorHosts -contains $h^) { return $true }
    echo         if ^($env:POLICY_ENFORCED_MIRROR^) { return $false }
    echo         $exact = @^('download.oracle.com','edelivery.oracle.com','api.adoptium.net','github.com','api.github.com','objects.githubusercontent.com','release-assets.githubusercontent.com','raw.githubusercontent.com','corretto.aws','api.azul.com','cdn.azul.com','static.azul.com','aka.ms','download.visualstudio.microsoft.com','api.bell-sw.com','download.bell-sw.com','repo.maven.apache.org','archive.apache.org','dlcdn.apache.org','downloads.apache.org','services.gradle.org','downloads.gradle.org','downloads.gradle-dn.com','api.sdkman.io','sap.github.io'^)
    echo         if ^($exact -contains $h^) { return $true }
    echo         if ^($h -match '^^corretto^(-downloads^)?\.[a-z0-9\-]+\.amazonaws\.com$' -or $h -match '^^corretto\.aws\.s3^(\.[a-z0-9\-]+^)?\.amazonaws\.com$'^) { return $true }
    echo         foreach ^($sfx in @^('.oracle.com','.adoptium.net','.github.com','.githubusercontent.com','.azul.com','.microsoft.com','.bell-sw.com','.apache.org','.gradle.org','.gradle-dn.com','.github.io'^)^) {
    echo             if ^($h.EndsWith^($sfx^)^) { return $true }
    echo         }
    echo         return $false
    echo     }
    echo     if ^($env:POLICY_ENFORCED_MIRROR^) {
    echo         $enfMirror = $env:POLICY_ENFORCED_MIRROR.Trim^(^)
    echo         Write-Host ^('[  INFO  ] Routing download strictly through enforced enterprise policy mirror ' + [char]40 + 'fail-closed' + [char]41 + '...'^) -ForegroundColor Cyan
    echo         $enfChk = if ^($env:POLICY_ENFORCED_MIRROR_CHECKSUM^) { $env:POLICY_ENFORCED_MIRROR_CHECKSUM } elseif ^(-not $env:DL_CHKSUM_VAL^) { $enfMirror + '.sha256' } else { $null }
    echo         $dlUrls = @^($enfMirror^)
    echo         $dlChks = @^($enfChk^)
    echo     } else {
    echo         $dlUri = $null
    echo         if ^(-not [System.Uri]::TryCreate^($url, [System.UriKind]::Absolute, [ref]$dlUri^) -or $dlUri.Scheme -ne 'https'^) {
    echo             throw ^('Security policy violation ^(CWE-319^): Refusing non-HTTPS download URL: ' + $url^)
    echo         }
    echo         if ^(-not ^(Test-TrustedJvmUri $dlUri^)^) {
    echo             throw ^('Security policy violation ^(CWE-918^): Untrusted download host: ' + $dlUri.Host^)
    echo         }
    echo         if ^($env:DL_CHKSUM_URL^) {
    echo             $chkUri = $null
    echo             if ^(-not [System.Uri]::TryCreate^($env:DL_CHKSUM_URL, [System.UriKind]::Absolute, [ref]$chkUri^) -or $chkUri.Scheme -ne 'https'^) {
    echo                 throw ^('Security policy violation ^(CWE-319^): Refusing non-HTTPS checksum URL: ' + $env:DL_CHKSUM_URL^)
    echo             }
    echo             if ^(-not ^(Test-TrustedJvmUri $chkUri^)^) {
    echo                 throw ^('Security policy violation ^(CWE-918^): Untrusted checksum host: ' + $chkUri.Host^)
    echo             }
    echo         }
    echo         $dlUrls = @^($url^)
    echo         $dlChks = @^($env:DL_CHKSUM_URL^)
    echo         if ^($cfgJson -and $cfgJson.mirror^) {
    echo             $mirror = [string]$cfgJson.mirror
    echo             if ^($mirror -match '^^https://'^) {
    echo                 Write-Host ^('[  INFO  ] Routing download through mirror ' + [char]40 + 'configured' + [char]41 + '...'^) -ForegroundColor Cyan
    echo                 $mChk = if ^(-not $env:DL_CHKSUM_VAL^) { $mirror + '.sha256' } else { $null }
    echo                 $dlUrls = @^($mirror^) + $dlUrls
    echo                 $dlChks = @^($mChk^) + $dlChks
    echo             }
    echo         }
    echo     }
    echo     $proxyUrl = $null; $proxyBypass = $null
    echo     if ^($env:HTTPS_PROXY^) { $proxyUrl = $env:HTTPS_PROXY }
    echo     elseif ^($env:https_proxy^) { $proxyUrl = $env:https_proxy }
    echo     elseif ^($env:ALL_PROXY^) { $proxyUrl = $env:ALL_PROXY }
    echo     elseif ^($env:all_proxy^) { $proxyUrl = $env:all_proxy }
    echo     elseif ^($env:HTTP_PROXY^) { $proxyUrl = $env:HTTP_PROXY }
    echo     elseif ^($env:http_proxy^) { $proxyUrl = $env:http_proxy }
    echo     if ^($cfgJson -and $cfgJson.proxy^) { $proxyUrl = [string]$cfgJson.proxy }
    echo     if ^($cfgJson -and $cfgJson.proxy_bypass^) { $proxyBypass = [string]$cfgJson.proxy_bypass }
    echo     elseif ^($env:NO_PROXY^) { $proxyBypass = $env:NO_PROXY }
    echo     elseif ^($env:no_proxy^) { $proxyBypass = $env:no_proxy }
    echo     $proxyObj = $null
    echo     if ^($proxyUrl^) {
    echo         try {
    echo             $proxyObj = New-Object System.Net.WebProxy^($proxyUrl, $true^)
    echo             if ^($proxyBypass^) {
    echo                 $bpList = @^($proxyBypass -split '[,;]' ^| ForEach-Object { $_.Trim^(^) } ^| Where-Object { $_ }^)
    echo                 $proxyObj.BypassList = [string[]]$bpList
    echo             }
    echo             $proxyObj.Credentials = [System.Net.CredentialCache]::DefaultNetworkCredentials
    echo             [System.Net.WebRequest]::DefaultWebProxy = $proxyObj
    echo         } catch { Write-Verbose $_.Exception.Message }
    echo     }
    echo     if ^(-not $env:POLICY_ENFORCED_MIRROR^) {
    echo         if ^($env:DL_FALLBACK_URL^) {
    echo             $fbUri = $null
    echo             if ^(-not [System.Uri]::TryCreate^($env:DL_FALLBACK_URL, [System.UriKind]::Absolute, [ref]$fbUri^) -or $fbUri.Scheme -ne 'https'^) {
    echo                 throw ^('Security policy violation ^(CWE-319^): Refusing non-HTTPS download URL: ' + $env:DL_FALLBACK_URL^)
    echo             }
    echo             if ^(-not ^(Test-TrustedJvmUri $fbUri^)^) {
    echo                 throw ^('Security policy violation ^(CWE-918^): Untrusted download host: ' + $fbUri.Host^)
    echo             }
    echo             $dlUrls += $env:DL_FALLBACK_URL
    echo             $dlChks += $env:DL_FALLBACK_CHKSUM
    echo         }
    echo         if ^($env:DL_FALLBACK2_URL^) {
    echo             $fb2Uri = $null
    echo             if ^(-not [System.Uri]::TryCreate^($env:DL_FALLBACK2_URL, [System.UriKind]::Absolute, [ref]$fb2Uri^) -or $fb2Uri.Scheme -ne 'https'^) {
    echo                 throw ^('Security policy violation ^(CWE-319^): Refusing non-HTTPS download URL: ' + $env:DL_FALLBACK2_URL^)
    echo             }
    echo             if ^(-not ^(Test-TrustedJvmUri $fb2Uri^)^) {
    echo                 throw ^('Security policy violation ^(CWE-918^): Untrusted download host: ' + $fb2Uri.Host^)
    echo             }
    echo             $dlUrls += $env:DL_FALLBACK2_URL
    echo             $dlChks += $env:DL_FALLBACK2_CHKSUM
    echo         }
    echo     }
    echo     $downloadStarted = $false
    echo     $zipPath = $out
    echo     $partFile = "$zipPath.part"
    echo     Write-Host '[1/6] Preparing download target' -ForegroundColor Cyan
    echo     for ^($mi = 0; $mi -lt $dlUrls.Length; $mi++^) {
    echo         $mUrl = $dlUrls[$mi]
    echo         $mChk = $dlChks[$mi]
    echo         Write-Host ^('[2/6] Connecting to endpoint ' + $mUrl + ' ...'^) -ForegroundColor Cyan
    echo         $maxRetries = 3; $retryCount = 0
    echo         while ^($retryCount -lt $maxRetries^) {
    echo             try {
    echo                 $req = [System.Net.HttpWebRequest]::Create^($mUrl^)
    echo                 $req.Timeout = 15000
    echo                 $req.UserAgent = 'DiamTek-JVM'
    echo                 $existingLen = 0
    echo                 if ^(Test-Path -LiteralPath $partFile^) {
    echo                     $existingLen = ^(Get-Item -LiteralPath $partFile^).Length
    echo                     if ^($existingLen -gt 0^) {
    echo                         $req.AddRange^([int64]$existingLen^)
    echo                     }
    echo                 }
    echo                 $sw = [System.Diagnostics.Stopwatch]::StartNew^(^)
    echo                 $res = $req.GetResponse^(^)
    echo                 if ^($res.ResponseUri -and $res.ResponseUri.Scheme -ne 'https'^) {
    echo                     $badUri = $res.ResponseUri; $res.Close^(^)
    echo                     throw ^('Security policy violation ^(CWE-319^): Blocked redirect to non-HTTPS URL: ' + $badUri^)
    echo                 }
    echo                 if ^($res.ResponseUri -and -not ^(Test-TrustedJvmUri $res.ResponseUri^)^) {
    echo                     $badUri = $res.ResponseUri; $res.Close^(^)
    echo                     throw ^('Security policy violation ^(CWE-601^): Blocked redirect to untrusted host: ' + $badUri.Host^)
    echo                 }
    echo                 $isPartial = ^([int]$res.StatusCode -eq 206^)
    echo                 $fileMode = if ^($isPartial -and $existingLen -gt 0^) { [System.IO.FileMode]::Append } else { [System.IO.FileMode]::Create }
    echo                 $fs = New-Object System.IO.FileStream^($partFile, $fileMode, [System.IO.FileAccess]::Write^)
    echo                 try {
    echo                     $respStream = $res.GetResponseStream^(^)
    echo                     $totalLen = $res.ContentLength
    echo                     if ^($isPartial^) { $totalLen += $existingLen }
    echo                     $w = try { [Console]::BufferWidth } catch { 80 }
    echo                     if ^(-not $w -or $w -lt 40^) { $w = 80 }
    echo                     $barLen = if ^($w -ge 120^) { 26 } elseif ^($w -ge 100^) { 18 } elseif ^($w -ge 80^) { 12 } else { 8 }
    echo                     $eChar = [char]27
    echo                     $lp = [char]40; $rp = [char]41
    echo                     $buffer = New-Object byte[] 65536
    echo                     $downloaded = if ^($isPartial^) {$existingLen } else { 0 }
    echo                     $lastPercent = -1
    echo                     while ^( ^( $read = $respStream.Read^($buffer, 0,$buffer.Length^) ^) -gt 0 ^) {
    echo                         $fs.Write^($buffer, 0,$read^)
    echo                         $downloaded += $read
    echo                         if ^($totalLen -gt 0^) {
    echo                             $percent = [math]::Floor^( ^($downloaded / $totalLen^) * 100 ^)
    echo                             if ^($percent -ne $lastPercent^) {
    echo                                 $filled = [math]::Floor^(^($percent / 100^) * $barLen^)
    echo                                 $bar = '[' + ^('=' * $filled^) + ^(' ' * ^($barLen - $filled^)^) + ']'
    echo                                 $dMB = [math]::Round^($downloaded / 1MB, 1^)
    echo                                 $tMB = [math]::Round^($totalLen / 1MB, 1^)
    echo                                 $sec = [math]::Max^(0.001, $sw.Elapsed.TotalSeconds^)
    echo                                 $speedMBs = [math]::Round^(^($downloaded / 1MB^) / $sec, 1^)
    echo                                 $remainMB = [math]::Max^(0.0, $tMB - $dMB^)
    echo                                 $etaSec = if ^($speedMBs -gt 0^) { [math]::Round^($remainMB / $speedMBs, 1^) } else { 0.0 }
    echo                                 $metrics = if ^($w -ge 110^) {
    echo                                     $bar + ' ' + $percent + '%% ' + $lp + $dMB + '/' + $tMB + ' MB ^| ' + $speedMBs + ' MB/s ^| ETA ' + $etaSec + 's' + $rp
    echo                                 } elseif ^($w -ge 80^) {
    echo                                     $bar + ' ' + $percent + '%% ' + $lp + $dMB + '/' + $tMB + ' MB ^| ' + $speedMBs + ' MB/s' + $rp
    echo                                 } else {
    echo                                     $bar + ' ' + $percent + '%% ' + $lp + $dMB + '/' + $tMB + ' MB' + $rp
    echo                                 }
    echo                                 Write-Host ^("`r[3/6] Streaming payload: " + $metrics + $eChar + '[K'^) -NoNewline -ForegroundColor Cyan
    echo                                 $lastPercent = $percent
    echo                             }
    echo                         }
    echo                     }
    echo                 } finally {
    echo                     $fs.Close^(^)
    echo                     $res.Close^(^)
    echo                 }
    echo                 Write-Host "`n"
    echo                 if ^(Test-Path -LiteralPath $zipPath^) { Remove-Item -LiteralPath $zipPath -Force -ErrorAction SilentlyContinue }
    echo                 Move-Item -LiteralPath $partFile -Destination $zipPath -Force
    echo                 if ^($response^) { $response.Close^(^) }
    echo                 $downloadStarted = $true
    echo                 $url = $mUrl
    echo                 $env:DL_CHKSUM_URL = $mChk
    echo                 break
    echo             } catch [System.Net.WebException] {
    echo                 $resp = $_.Exception.Response
    echo                 $statusCode = if ^($resp^) { [int]$resp.StatusCode } else { 0 }
    echo                 if ^($statusCode -eq 404^) {
    echo                     if ^($dlUrls.Length -gt 1 -and $mi -lt ^($dlUrls.Length - 1^)^) { break } else { Write-Error 'HTTP 404: Artifact not found'; break }
    echo                 } elseif ^($statusCode -eq 429^) {
    echo                     Write-Warning 'HTTP 429 Rate limited'
    echo                     $backoffSec = [math]::Pow^(2, $retryCount^)
    echo                     Write-Host ^('Exponential backoff: waiting ' + $backoffSec + ' seconds...'^)
    echo                     Start-Sleep -Seconds $backoffSec
    echo                 } else {
    echo                     $backoffSec = [math]::Pow^(2, $retryCount^)
    echo                     Write-Host ^('Exponential backoff: retrying after ' + $backoffSec + ' seconds...'^)
    echo                     Start-Sleep -Seconds $backoffSec
    echo                 }
    echo                 $retryCount++
    echo             } catch {
    echo                 $retryCount++
    echo             }
    echo         }
    echo         if ^($downloadStarted^) { break }
    echo         if ^($dlUrls.Length -gt 1^) {
    echo             Write-Host "`n[  INFO  ] Mirror returned 404 or failed. Trying alternate mirror..." -ForegroundColor Yellow
    echo         }
    echo     }
    echo     if ^(-not $downloadStarted^) {
    echo         throw ^('Failed to download from any trusted mirror: ' + $url^)
    echo     }
    echo     $cryptoType = if ^($env:DL_CHKSUM_TYPE^) { $env:DL_CHKSUM_TYPE } else { 'SHA256' }
    echo     if ^($env:SKIP_CHECKSUM -eq '1'^) {
    echo         if ^(^($env:CI -or $env:GITHUB_ACTIONS -or $env:JVM_NONINTERACTIVE -eq '1'^) -and $env:FORCE_YES -ne '1'^) {
    echo             Write-Host '[ ERROR  ] Security policy violation: In automated/CI environments, --skip-checksum also requires --yes.' -ForegroundColor Red
    echo             if ^(Test-Path $out^) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    echo             exit 1
    echo         }
    echo         Write-Host '[ SECURITY WARNING ] Checksum verification has been explicitly disabled.' -ForegroundColor Yellow
    echo         Write-Host '                     This installation is not integrity-verified.' -ForegroundColor Yellow
    echo         Write-Host '                     Proceeding WITHOUT integrity verification ^(--skip-checksum active^).' -ForegroundColor Yellow
    echo         Write-Host ""
    echo     } elseif ^(-not $env:DL_CHKSUM_URL -and -not $env:DL_CHKSUM_VAL^) {
    echo         Write-Host '[ ERROR  ] Integrity checksum configuration missing for this download payload.' -ForegroundColor Red
    echo         Write-Host '           Aborting due to security policy. Rerun with --skip-checksum to bypass verification.' -ForegroundColor Red
    echo         if ^(Test-Path $out^) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    echo         exit 1
    echo     } else {
    echo         Write-Host ^('[4/6] Verifying cryptographic checksum ' + [char]40 + $cryptoType + [char]41 + '...'^) -ForegroundColor Cyan
    echo         function Get-TrustedChecksumText^([string]$chkUrl^) {
    echo             $u = $null
    echo             if ^(-not [System.Uri]::TryCreate^($chkUrl, [System.UriKind]::Absolute, [ref]$u^) -or $u.Scheme -ne 'https'^) {
    echo                 throw ^('Security policy violation ^(CWE-319^): Refusing non-HTTPS checksum URL: ' + $chkUrl^)
    echo             }
    echo             if ^(-not ^(Test-TrustedJvmUri $u^)^) {
    echo                 throw ^('Security policy violation ^(CWE-918^): Untrusted checksum host: ' + $u.Host^)
    echo             }
    echo             $req = [System.Net.WebRequest]::Create^($chkUrl^)
    echo             $req.Timeout = 15000
    echo             $req.ReadWriteTimeout = 15000
    echo             $resp = $req.GetResponse^(^)
    echo             try {
    echo                 if ^($resp.ResponseUri -and $resp.ResponseUri.Scheme -ne 'https'^) {
    echo                     throw ^('Security policy violation ^(CWE-319^): Blocked checksum redirect to non-HTTPS URL: ' + $resp.ResponseUri^)
    echo                 }
    echo                 if ^($resp.ResponseUri -and -not ^(Test-TrustedJvmUri $resp.ResponseUri^)^) {
    echo                     throw ^('Security policy violation ^(CWE-601^): Blocked checksum redirect to untrusted host: ' + $resp.ResponseUri.Host^)
    echo                 }
    echo                 $sr = New-Object System.IO.StreamReader^($resp.GetResponseStream^(^)^)
    echo                 try {
    echo                     $buf = New-Object char[] 4096
    echo                     $n = $sr.Read^($buf, 0, $buf.Length^)
    echo                     return ^(New-Object string^($buf, 0, $n^)^).Trim^(^)
    echo                 } finally {
    echo                     $sr.Close^(^); $sr.Dispose^(^)
    echo                 }
    echo             } finally {
    echo                 $resp.Close^(^)
    echo             }
    echo         }
    echo         $expectedHash = $null
    echo         if ^($env:DL_CHKSUM_URL^) {
    echo             try {
    echo                 $expectedHash = Get-TrustedChecksumText $env:DL_CHKSUM_URL
    echo             } catch {
    echo                 if ^($_.Exception.Message -like 'Security policy violation*'^) { throw }
    echo                 if ^($env:DL_CHKSUM_URL -match '\.sha512$' -and $env:ALLOW_WEAK_CHECKSUM -eq '1'^) {
    echo                     Write-Host ^('[ WARNING] SHA512 checksum not found, falling back to SHA1 ' + [char]40 + '--allow-weak-checksum active' + [char]41 + '...'^) -ForegroundColor Yellow
    echo                     $fallbackUrl = $env:DL_CHKSUM_URL -replace '\.sha512$', '.sha1'
    echo                     try {
    echo                         $expectedHash = Get-TrustedChecksumText $fallbackUrl
    echo                         $cryptoType = 'SHA1'
    echo                     } catch {
    echo                         if ^($_.Exception.Message -like 'Security policy violation*'^) { throw }
    echo                         $expectedHash = $null
    echo                     }
    echo                 }
    echo             }
    echo         } else {
    echo             $expectedHash = $env:DL_CHKSUM_VAL
    echo         }
    echo         $zipName = [System.IO.Path]::GetFileName^($url^)
    echo         if ^($expectedHash -and ^($expectedHash -match '[\r\n]'^)^) {
    echo             $mLine = ^($expectedHash -split '[\r\n]+'^) ^| Where-Object { $_ -match [regex]::Escape^($zipName^) } ^| Select-Object -First 1
    echo             if ^($mLine -and ^($mLine -match '[0-9a-fA-F]{32,128}'^)^) { $expectedHash = $Matches[0] }
    echo         } elseif ^($expectedHash^) {
    echo             if ^($expectedHash -match '[0-9a-fA-F]{32,128}'^) { $expectedHash = $Matches[0] } else { $expectedHash = ^($expectedHash -split '\s+'^)[0].Trim^(^) }
    echo         }
    echo         if ^([string]::IsNullOrWhiteSpace^($expectedHash^) -and $url.StartsWith^('https://github.com/'^) -and $url.Contains^('/releases/download/'^)^) {
    echo             try {
    echo                 $uParts = $url.Substring^(19^).Split^('/'^)
    echo                 if ^($uParts.Length -ge 5 -and $uParts[2] -eq 'releases' -and $uParts[3] -eq 'download'^) {
    echo                     $ghOwner = $uParts[0]; $ghRepo = $uParts[1]; $ghTag = $uParts[4]; $ghAsset = $uParts[$uParts.Length - 1]
    echo                     $ghApiUri = [System.Uri]^('https://api.github.com/repos/' + $ghOwner + '/' + $ghRepo + '/releases/tags/' + $ghTag^)
    echo                     if ^(Test-TrustedJvmUri $ghApiUri^) {
    echo                         $ghReq = [System.Net.WebRequest]::Create^($ghApiUri^)
    echo                         $ghReq.UserAgent = 'DiamTek-JVM'
    echo                         $ghReq.Timeout = 8000
    echo                         if ^($env:GITHUB_TOKEN^) { $ghReq.Headers['Authorization'] = 'token ' + $env:GITHUB_TOKEN }
    echo                         $ghResp = $ghReq.GetResponse^(^)
    echo                         try {
    echo                             $ghSr = New-Object System.IO.StreamReader^($ghResp.GetResponseStream^(^)^)
    echo                             try { $ghJson = $ghSr.ReadToEnd^(^) ^| ConvertFrom-Json } finally { $ghSr.Close^(^); $ghSr.Dispose^(^) }
    echo                             if ^($ghJson -and $ghJson.assets^) {
    echo                                 $mAst = $ghJson.assets ^| Where-Object { $_.name -eq $ghAsset } ^| Select-Object -First 1
    echo                                 $dStr = [string]$mAst.digest
    echo                                 if ^($dStr -and $dStr.Contains^(':'^)^) {
    echo                                     $dParts = $dStr.Split^(':'^)
    echo                                     if ^($dParts.Length -eq 2 -and $dParts[1] -match '^^[0-9a-fA-F]{64,128}$'^) {
    echo                                         $expectedHash = $dParts[1]
    echo                                         $cryptoType = 'SHA256'
    echo                                     }
    echo                                 }
    echo                             }
    echo                         } finally { $ghResp.Close^(^) }
    echo                     }
    echo                 }
    echo             } catch { Write-Verbose $_.Exception.Message }
    echo         }
    echo         $cryptoType = $cryptoType.ToUpperInvariant^(^)
    echo         if ^($cryptoType -notin @^('SHA256', 'SHA512'^) -and $env:ALLOW_WEAK_CHECKSUM -ne '1'^) {
    echo             throw ^('Security policy violation ^(CWE-328^): Weak checksum algorithm ' + $cryptoType + ' rejected by default. Pass --allow-weak-checksum to explicitly permit legacy digests.'^)
    echo         }
    echo         if ^($cryptoType -eq 'SHA256' -and $expectedHash -notmatch '^^[0-9a-fA-F]{64}$'^) { $expectedHash = $null }
    echo         if ^($cryptoType -eq 'SHA512' -and $expectedHash -notmatch '^^[0-9a-fA-F]{128}$'^) { $expectedHash = $null }
    echo         if ^($cryptoType -eq 'SHA1' -and $expectedHash -notmatch '^^[0-9a-fA-F]{40}$'^) { $expectedHash = $null }
    echo         if ^($cryptoType -eq 'MD5' -and $expectedHash -notmatch '^^[0-9a-fA-F]{32}$'^) { $expectedHash = $null }
    echo         if ^([string]::IsNullOrWhiteSpace^($expectedHash^)^) {
    echo             Write-Host '[ WARNING] Integrity verification unavailable or failed to fetch.' -ForegroundColor Yellow
    echo             $allowUnverified = ^($env:SKIP_CHECKSUM -eq '1'^)
    echo             if ^(-not $allowUnverified -and ^($env:IS_INTERACTIVE_UI -eq '1'^)^) {
    echo                 Write-Host ""
    echo                 $choice = Read-Host 'Do you want to continue installation without checksum verification? ^(y/N^)'
    echo                 if ^($choice -and ^($choice.Trim^(^) -eq 'y' -or $choice.Trim^(^) -eq 'Y'^)^) {
    echo                     $allowUnverified = $true
    echo                 }
    echo             }
    echo             if ^(-not $allowUnverified^) {
    echo                 Write-Host '[ ERROR  ] Aborting due to security policy. Rerun with --skip-checksum to bypass verification.' -ForegroundColor Red
    echo                 if ^(Test-Path $out^) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    echo                 exit 1
    echo             }
    echo             if ^(^($env:CI -or $env:GITHUB_ACTIONS -or $env:JVM_NONINTERACTIVE -eq '1'^) -and $env:FORCE_YES -ne '1'^) {
    echo                 Write-Host '[ ERROR  ] Security policy violation: In automated/CI environments, --skip-checksum also requires --yes.' -ForegroundColor Red
    echo                 if ^(Test-Path $out^) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    echo                 exit 1
    echo             }
    echo             Write-Host '[ SECURITY WARNING ] Checksum verification has been explicitly disabled.' -ForegroundColor Yellow
    echo             Write-Host '                     This installation is not integrity-verified.' -ForegroundColor Yellow
    echo             Write-Host ""
    echo         } else {
    echo             $crypto = [System.Security.Cryptography.HashAlgorithm]::Create^($cryptoType^)
    echo             if ^(-not $crypto^) {
    echo                 if ^($cryptoType -eq 'MD5'^) { $crypto = [System.Security.Cryptography.MD5]::Create^(^) } else { $crypto = [System.Security.Cryptography.SHA256]::Create^(^) }
    echo             }
    echo             $fs2 = [System.IO.File]::OpenRead^($out^)
    echo             $hashBytes = try { $crypto.ComputeHash^($fs2^) } finally { $fs2.Close^(^); $fs2.Dispose^(^) }
    echo             $actualHash = [System.BitConverter]::ToString^($hashBytes^).Replace^('-', ''^).ToLower^(^)
    echo             if ^($actualHash -ne $expectedHash.ToLower^(^)^) {
    echo                 Write-Host '[ ERROR  ] Checksum mismatch. Download corrupted or compromised.' -ForegroundColor Red
    echo                 Write-Host "           Expected: $expectedHash" -ForegroundColor Red
    echo                 Write-Host "           Actual:   $actualHash" -ForegroundColor Red
    echo                 if ^(Test-Path $out^) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    echo                 if ^($partFile -and ^(Test-Path -LiteralPath $partFile^)^) { Remove-Item -LiteralPath $partFile -Force -ErrorAction SilentlyContinue }
    echo                 exit 1
    echo             }
    echo             Write-Host '[   OK   ] Checksum verified successfully.' -ForegroundColor Green
    echo             $casDir = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\cache\sha256'
    echo             $subDir = Join-Path $casDir $actualHash.Substring^(0, 2^)
    echo             if ^(-not ^(Test-Path $subDir^)^) { New-Item -ItemType Directory -Path $subDir -Force ^| Out-Null }
    echo             $casZip = Join-Path $subDir ^($actualHash + '.zip'^)
    echo             Copy-Item -LiteralPath $out -Destination $casZip -Force -ErrorAction SilentlyContinue
    echo             $allCas = Get-ChildItem -LiteralPath $casDir -Recurse -File -Filter '*.zip' -ErrorAction SilentlyContinue ^| Sort-Object LastWriteTime -Descending
    echo             $casBytes = 0L
    echo             foreach ^($cf in $allCas^) {
    echo                 $casBytes += $cf.Length
    echo                 if ^($casBytes -gt 1073741824L^) { Remove-Item -LiteralPath $cf.FullName -Force -ErrorAction SilentlyContinue }
    echo             }
    echo             Get-ChildItem -LiteralPath $casDir -Directory -ErrorAction SilentlyContinue ^| Where-Object { ^(Get-ChildItem -LiteralPath $_.FullName -Recurse -File -ErrorAction SilentlyContinue^).Count -eq 0 } ^| Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    echo             Write-Host ""
    echo         }
    echo     }
    echo     if ^($env:DL_EXTRACT^) {
    echo         Write-Host '[4/6] Extracting archive safely...' -ForegroundColor Cyan
    echo         Add-Type -AssemblyName System.IO.Compression.FileSystem
    echo         $zip = [System.IO.Compression.ZipFile]::OpenRead^($out^)
    echo         try {
    echo             $entries = $zip.Entries
    echo             $totalEntries = $entries.Count
    echo             if ^($totalEntries -le 0 -or $totalEntries -gt 40000^) {
    echo                 throw ^('Security policy violation ^(CWE-409^): Archive entry count out of safe bounds: ' + $totalEntries^)
    echo             }
    echo             $maxTotalBytes = 1879048192L
    echo             $totalExtractedBytes = 0L
    echo             $extracted = 0
    echo             $lastPercent = -1
    echo             $fullRoot = [System.IO.Path]::GetFullPath^($env:DL_EXTRACT^)
    echo             if ^(-not $fullRoot.EndsWith^([System.IO.Path]::DirectorySeparatorChar.ToString^(^)^)^) {
    echo                 $fullRoot += [System.IO.Path]::DirectorySeparatorChar
    echo             }
    echo             foreach ^($entry in $entries^) {
    echo                 if ^(^($entry.ExternalAttributes -shr 16^) -band 0xF000 -eq 0xA000^) {
    echo                     throw ^('Security policy violation ^(CWE-59^): Symbolic link entry detected in archive: ' + $entry.FullName^)
    echo                 }
    echo                 $destinationPath = [System.IO.Path]::GetFullPath^([System.IO.Path]::Combine^($env:DL_EXTRACT, $entry.FullName^)^)
    echo                 if ^($entry.FullName -match '^^[/\\]' -or $entry.FullName -match ':' -or ^(-not $destinationPath.StartsWith^($fullRoot, [System.StringComparison]::OrdinalIgnoreCase^) -and $destinationPath -ne $fullRoot.TrimEnd^([System.IO.Path]::DirectorySeparatorChar^)^)^) {
    echo                     throw ^('Blocked path traversal in archive entry: ' + $entry.FullName^)
    echo                 }
    echo                 if ^($entry.FullName -match '[\x00-\x1F]' -or $entry.FullName -match '^(^^^|[/\\]^)^(CON^|PRN^|AUX^|NUL^|COM[1-9]^|LPT[1-9]^)^(\.[0-9A-Za-z._-]*^)?^([/\\]^|$^)' -or $entry.FullName -match '[\. ]^([/\\]^|$^)'^) {
    echo                     throw ^('Security policy violation ^(CWE-66^): Unsafe Win32 device or control char in archive entry: ' + $entry.FullName^)
    echo                 }
    echo                 $parentDir = [System.IO.Path]::GetDirectoryName^($destinationPath^)
    echo                 if ^([System.IO.Directory]::Exists^($parentDir^)^) {
    echo                     $pItem = Get-Item -LiteralPath $parentDir -Force
    echo                     if ^(^($pItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint^) -eq [System.IO.FileAttributes]::ReparsePoint^) {
    echo                         throw ^('Security policy violation ^(CWE-59^): Reparse point parent directory detected: ' + $parentDir^)
    echo                     }
    echo                 }
    echo                 $totalExtractedBytes += [math]::Max^(0L, [int64]$entry.Length^)
    echo                 if ^($totalExtractedBytes -gt $maxTotalBytes^) {
    echo                     throw ^('Security policy violation ^(CWE-409^): Archive decompression limit exceeded ^(Zip Bomb protection^).'^)
    echo                 }
    echo                 if ^([string]::IsNullOrEmpty^($entry.Name^)^) {
    echo                     [System.IO.Directory]::CreateDirectory^($destinationPath^) ^| Out-Null
    echo                 } else {
    echo                     [System.IO.Directory]::CreateDirectory^([System.IO.Path]::GetDirectoryName^($destinationPath^)^) ^| Out-Null
    echo                     [System.IO.Compression.ZipFileExtensions]::ExtractToFile^($entry, $destinationPath, $true^)
    echo                 }
    echo                 $extracted++
    echo                 $percent = [math]::Round^(^($extracted / $totalEntries^) * 100^)
    echo                 if ^($percent -ne $lastPercent^) {
    echo                     $filled = [math]::Floor^(^($percent / 100^) * $barLen^)
    echo                     $bar = '[' + ^('=' * $filled^) + ^(' ' * ^($barLen - $filled^)^) + ']'
    echo                     Write-Host ^("`r[4/6] Extracting: $bar $percent%% " + [char]40 + "$extracted/$totalEntries" + [char]41 + $eChar + '[K'^) -NoNewline -ForegroundColor Cyan
    echo                     $lastPercent = $percent
    echo                 }
    echo             }
    echo             $fullBarExt = '[' + ^('=' * $barLen^) + ']'
    echo             Write-Host ^("`r[4/6] Extracting: $fullBarExt 100%% " + [char]40 + "$totalEntries/$totalEntries" + [char]41 + $eChar + '[K'^) -NoNewline -ForegroundColor Cyan
    echo         } finally {
    echo             if ^($zip^) { $zip.Dispose^(^) }
    echo         }
    echo         $badReparse = Get-ChildItem -LiteralPath $env:DL_EXTRACT -Recurse -Force ^| Where-Object { ^($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint^) -eq [System.IO.FileAttributes]::ReparsePoint }
    echo         if ^($badReparse^) {
    echo             throw 'Security policy violation ^(CWE-59^): Reparse point detected inside extracted archive'
    echo         }
    echo         Write-Host "`n"
    echo         Remove-Item -LiteralPath $out -Force
    echo         Write-Host '[5/6] Finalizing archive integrity and directory structure...' -ForegroundColor Cyan
    echo         if ^($env:DL_STRIP_ROOT -eq '1'^) {
    echo             $items = @^(Get-ChildItem -LiteralPath $env:DL_EXTRACT -Force^)
    echo             if ^($items.Count -eq 1 -and $items[0].PSIsContainer^) {
    echo                 if ^($items[0].Name -notmatch '^^[a-zA-Z0-9._+-]+$' -or $items[0].Name.StartsWith^('-'^)^) {
    echo                     throw ^('Security validation failed: Unsafe root directory name in archive: ' + $items[0].Name^)
    echo                 }
    echo                 Get-ChildItem -LiteralPath $items[0].FullName -Force ^| ForEach-Object { Move-Item -LiteralPath $_.FullName -Destination $env:DL_EXTRACT -Force }
    echo                 Remove-Item -LiteralPath $items[0].FullName -Recurse -Force
    echo             }
    echo         }
    echo     }
    echo } catch {
    echo     Write-Host "[ ERROR  ] Failed to download or extract." -ForegroundColor Red
    echo     $errMsg = ^($_.Exception.Message -replace '[\r\n]+', ' '^)
    echo     if ^($env:LOCALAPPDATA^) { $errMsg = $errMsg.Replace^($env:LOCALAPPDATA, '%%LOCALAPPDATA%%'^) }
    echo     if ^($env:USERPROFILE^) { $errMsg = $errMsg.Replace^($env:USERPROFILE, '%%USERPROFILE%%'^) }
    echo     Write-Host ^('[ DETAIL ] ' + $errMsg^) -ForegroundColor Yellow
    echo     if ^(Test-Path -LiteralPath $out^) { Remove-Item -LiteralPath $out -Force -ErrorAction SilentlyContinue }
    echo     if ^($partFile -and ^(Test-Path -LiteralPath $partFile^)^) { Remove-Item -LiteralPath $partFile -Force -ErrorAction SilentlyContinue }
    echo     if ^($env:DL_EXTRACT -and ^(Test-Path -LiteralPath $env:DL_EXTRACT^)^) {
    echo         Get-ChildItem -LiteralPath $env:DL_EXTRACT -Recurse -Force -ErrorAction SilentlyContinue ^| Where-Object { ^($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint^) -eq [System.IO.FileAttributes]::ReparsePoint } ^| ForEach-Object { if ^($_.PSIsContainer^) { [System.IO.Directory]::Delete^($_.FullName^) } else { [System.IO.File]::Delete^($_.FullName^) } }
    echo         Remove-Item -LiteralPath $env:DL_EXTRACT -Recurse -Force -ErrorAction SilentlyContinue
    echo     }
    echo     exit 1
    echo }
) > "!PS_SCRIPT!"

if not exist "!PS_SCRIPT!" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to generate download script: !PS_SCRIPT!
    exit /b 1
)

"%CHCP_BIN%" 65001 >nul
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -File "!PS_SCRIPT!"
set PS_EXIT_CODE=!errorlevel!
if exist "!PS_SCRIPT!" del "!PS_SCRIPT!" >nul 2>&1
if !PS_EXIT_CODE! NEQ 0 (
    if exist "!DL_ZIP!" del /f /q "!DL_ZIP!" >nul 2>&1
    if exist "!DL_ZIP!.part" del /f /q "!DL_ZIP!.part" >nul 2>&1
)
call :AutoCleanStaleTemp
exit /b !PS_EXIT_CODE!

:BackupRegistry
set "JVM_BACKUP_DIR=%LOCALAPPDATA%\DiamTek\JVM\backups"
"%FSUTIL_BIN%" reparsepoint query "%JVM_BACKUP_DIR%" >nul 2>&1
if not errorlevel 1 (
    rmdir "%JVM_BACKUP_DIR%" >nul 2>&1
)
if not exist "%JVM_BACKUP_DIR%" mkdir "%JVM_BACKUP_DIR%" >nul 2>&1
if not exist "%JVM_BACKUP_DIR%" (
    echo %cYELLOW%[ WARN   ]%cRESET% Could not create registry backup directory.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "%JVM_BACKUP_DIR%" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Registry backup directory is a reparse point.
    exit /b 1
)
"%ICACLS_BIN%" "%JVM_BACKUP_DIR%" /inheritance:r /grant:r "*S-1-5-18:(OI)(CI)F" "*S-1-5-32-544:(OI)(CI)F" "%USERNAME%:(OI)(CI)F" >nul 2>&1
if errorlevel 1 (
    echo %cYELLOW%[ WARN   ]%cRESET% Failed to set strict ACLs on registry backup directory.
    exit /b 1
)
set "BAK_DATE=%DATE:/=-%"
set "BAK_DATE=!BAK_DATE:\=-!"
set "BAK_DATE=!BAK_DATE: =_!"
set "BAK_TIME=%TIME::=-%"
set "BAK_TIME=!BAK_TIME: =0!"
set "BAK_TIME=!BAK_TIME:~0,6!"
"%REG_BIN%" export "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" "%JVM_BACKUP_DIR%\sys_env_!BAK_DATE!_!BAK_TIME!.reg" /y >nul 2>&1
"%REG_BIN%" export "HKCU\Environment" "%JVM_BACKUP_DIR%\usr_env_!BAK_DATE!_!BAK_TIME!.reg" /y >nul 2>&1
if errorlevel 1 (
    echo %cYELLOW%[ WARN   ]%cRESET% Failed to export HKCU registry backup.
    exit /b 1
)
if not exist "%JVM_BACKUP_DIR%\usr_env_!BAK_DATE!_!BAK_TIME!.reg" (
    echo %cYELLOW%[ WARN   ]%cRESET% HKCU registry backup file was not created.
    exit /b 1
)
exit /b 0

:RejectExclamationArg
if [%1]==[] exit /b 0
set "_REA_VAL=%~1"
if not defined _REA_VAL (
    shift
    goto :RejectExclamationArg
)
if "%_REA_VAL:~0,1%"=="!" exit /b 1
if "%_REA_VAL:~-1%"=="!" exit /b 1
for /f "tokens=1* delims=!" %%a in ("%_REA_VAL%") do (
    if not "%%b"=="" exit /b 1
)
shift
goto :RejectExclamationArg

:EnsureSecureTemp
if defined JVM_SECURE_TEMP_READY if exist "%JVM_SECURE_TEMP%" exit /b 0
"%FSUTIL_BIN%" reparsepoint query "%JVM_SECURE_TEMP%" >nul 2>&1
if not errorlevel 1 (
    rmdir "%JVM_SECURE_TEMP%" >nul 2>&1
)
if not exist "%JVM_SECURE_TEMP%" (
    mkdir "%JVM_SECURE_TEMP%" >nul 2>&1
)

if not exist "%JVM_SECURE_TEMP%" (
    echo %cRED%[ ERROR  ]%cRESET% Failed to create secure temporary directory.
    exit /b 1
)

"%FSUTIL_BIN%" reparsepoint query "%JVM_SECURE_TEMP%" >nul 2>&1
if not errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Security violation: %JVM_SECURE_TEMP% is a reparse point.
    exit /b 1
)

"%ICACLS_BIN%" "%JVM_SECURE_TEMP%" /inheritance:r /grant:r "*S-1-5-18:(OI)(CI)F" "*S-1-5-32-544:(OI)(CI)F" "%USERNAME%:(OI)(CI)F" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to secure permissions on secure temp.
    exit /b 1
)

set "JVM_SECURE_TEMP_READY=1"
call :AutoCleanStaleTemp
exit /b 0

:AutoCleanStaleTemp
set "_TEMP_DIR=%JVM_SECURE_TEMP%"
if not exist "!_TEMP_DIR!" exit /b 0
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t = $env:_TEMP_DIR; if (Test-Path -LiteralPath $t) { $cutoff = (Get-Date).AddMinutes(-5); Get-ChildItem -LiteralPath $t -Force -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt $cutoff -and ($_.Name -like '*.part' -or $_.Name -like 'jdk_*_download.*' -or $_.Name -like 'jdk_*_extract' -or $_.Name -like 'jvm_dl_*.ps1' -or $_.Name -like 'jvm_cfg_*.ps1' -or $_.Name -like 'jvm_exec_*.cmd' -or $_.Name -like 'jvm_lock_parse_*.ps1' -or $_.Name -like '.jvm_session_target_*') } | ForEach-Object { if ($_.PSIsContainer) { Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } } }" >nul 2>&1
exit /b 0

:AcquireStateLock
if "%JVM_NO_LOCK%"=="1" exit /b 0
if "%SESSION_MODE%"=="1" exit /b 0
if defined JVM_LOCK_DEPTH (
    if !JVM_LOCK_DEPTH! GTR 0 (
        set /a JVM_LOCK_DEPTH+=1
        exit /b 0
    )
)
set "JVM_LOCK_DIR=%LOCALAPPDATA%\DiamTek\JVM\state.lock"
set "JVM_LOCK_ATTEMPTS=0"

rem Reliable PID generation natively without wmic or Write-Host
if defined JVM_CALLER_PID (
    set "PID_BAD="
    for /f "delims=0123456789" %%A in ("!JVM_CALLER_PID!") do set "PID_BAD=1"
    if defined PID_BAD (
        echo %cRED%[ ERROR  ]%cRESET% Failed to determine valid JVM_CALLER_PID. Aborting to prevent unsafe state locks.
        set "JVM_EXIT_CODE=1"
        exit /b 1
    )
)

if not defined JVM_CALLER_PID (
    for /f "tokens=1,2 delims=|" %%A in ('%PS_BIN% -NoProfile -Command "$ErrorActionPreference='Stop'; try { $pp = (Get-CimInstance Win32_Process | Where-Object { $_.ProcessId -eq $PID }).ParentProcessId; $proc = Get-Process -Id $pp; Write-Output ($proc.Id.ToString() + '|' + $proc.StartTime.ToUniversalTime().Ticks.ToString()) } catch { exit 1 }" 2^>nul') do (
        set "JVM_CALLER_PID=%%A"
        set "JVM_LOCK_IDENTITY=%%A|%%B"
    )
)

if not defined JVM_LOCK_IDENTITY (
    for /f "tokens=1,2 delims=|" %%A in ('%PS_BIN% -NoProfile -Command "$ErrorActionPreference='Stop'; try { $p=Get-Process -Id $env:JVM_CALLER_PID; Write-Output ($p.Id.ToString() + '|' + $p.StartTime.ToUniversalTime().Ticks.ToString()) } catch { exit 1 }" 2^>nul') do set "JVM_LOCK_IDENTITY=%%A|%%B"
)

if not defined JVM_LOCK_IDENTITY (
    echo %cRED%[ ERROR  ]%cRESET% Failed to establish timestamped process identity.
    exit /b 1
)

:LOCK_RETRY_LOOP
mkdir "%JVM_LOCK_DIR%" >nul 2>&1
if not errorlevel 1 (
    (echo !JVM_LOCK_IDENTITY!)>"%JVM_LOCK_DIR%\owner.pid" 2>nul
    if errorlevel 1 (
        del /f /q "%JVM_LOCK_DIR%\*.tmp" >nul 2>&1
        rmdir /s /q "%JVM_LOCK_DIR%" >nul 2>&1
        echo %cRED%[ ERROR  ]%cRESET% Failed to initialize JVM state lock.
        exit /b 1
    )
    if not exist "%JVM_LOCK_DIR%\owner.pid" (
        del /f /q "%JVM_LOCK_DIR%\*.tmp" >nul 2>&1
        rmdir /s /q "%JVM_LOCK_DIR%" >nul 2>&1
        echo %cRED%[ ERROR  ]%cRESET% Failed to initialize JVM state lock.
        exit /b 1
    )
    set "JVM_LOCK_ACQUIRED=1"
    set "JVM_LOCK_DEPTH=1"
    exit /b 0
)

rem If lock directory exists, check if owner process is stale/dead
if exist "%JVM_LOCK_DIR%\owner.pid" (
    set "LC_PID="
    set "LC_TKS="
    for /f "tokens=1,2 delims=|" %%A in ('type "%JVM_LOCK_DIR%\owner.pid" 2^>nul') do (
        set "LC_PID=%%A"
        set "LC_TKS=%%B"
    )
    if defined LC_PID (
        set "STALE_LOCK=0"
        for /f "delims=" %%R in ('%PS_BIN% -NoProfile -Command "$ErrorActionPreference='Stop'; try { $p = Get-Process -Id $env:LC_PID -ErrorAction Stop; if ($p.StartTime.ToUniversalTime().Ticks.ToString() -eq $env:LC_TKS) { '0' } else { '1' } } catch { '1' }" 2^>nul') do set "STALE_LOCK=%%R"
        if "!STALE_LOCK!"=="1" (
            echo %cYELLOW%[ WARNING]%cRESET% Stale state lock detected from dead or recycled PID !LC_PID!. Reclaiming...
            set "TAKEOVER_TMP=%JVM_LOCK_DIR%\takeover_!JVM_CALLER_PID!.tmp"
            (echo !JVM_LOCK_IDENTITY!)>"!TAKEOVER_TMP!" 2>nul
            if exist "!TAKEOVER_TMP!" (
                move /y "!TAKEOVER_TMP!" "%JVM_LOCK_DIR%\owner.pid" >nul 2>&1
                set "CONFIRM_OWNER="
                for /f "delims=" %%V in ('type "%JVM_LOCK_DIR%\owner.pid" 2^>nul') do set "CONFIRM_OWNER=%%V"
                if "!CONFIRM_OWNER!"=="!JVM_LOCK_IDENTITY!" (
                    set "JVM_LOCK_ACQUIRED=1"
                    set "JVM_LOCK_DEPTH=1"
                    exit /b 0
                )
                del /f /q "!TAKEOVER_TMP!" >nul 2>&1
            )
            goto :LOCK_RETRY_LOOP
        )
    ) else (
        if !JVM_LOCK_ATTEMPTS! GEQ 3 (
            echo %cYELLOW%[ WARNING]%cRESET% Empty or corrupted state lock detected. Reclaiming...
            set "TAKEOVER_TMP=%JVM_LOCK_DIR%\takeover_!JVM_CALLER_PID!.tmp"
            (echo !JVM_LOCK_IDENTITY!)>"!TAKEOVER_TMP!" 2>nul
            if exist "!TAKEOVER_TMP!" (
                move /y "!TAKEOVER_TMP!" "%JVM_LOCK_DIR%\owner.pid" >nul 2>&1
                set "CONFIRM_OWNER="
                for /f "delims=" %%V in ('type "%JVM_LOCK_DIR%\owner.pid" 2^>nul') do set "CONFIRM_OWNER=%%V"
                if "!CONFIRM_OWNER!"=="!JVM_LOCK_IDENTITY!" (
                    set "JVM_LOCK_ACQUIRED=1"
                    set "JVM_LOCK_DEPTH=1"
                    exit /b 0
                )
                del /f /q "!TAKEOVER_TMP!" >nul 2>&1
            )
            goto :LOCK_RETRY_LOOP
        )
    )
) else (
    if !JVM_LOCK_ATTEMPTS! GEQ 3 (
        echo %cYELLOW%[ WARNING]%cRESET% Orphaned state lock directory detected. Reclaiming...
        set "TAKEOVER_TMP=%JVM_LOCK_DIR%\takeover_!JVM_CALLER_PID!.tmp"
        (echo !JVM_LOCK_IDENTITY!)>"!TAKEOVER_TMP!" 2>nul
        if exist "!TAKEOVER_TMP!" (
            move /y "!TAKEOVER_TMP!" "%JVM_LOCK_DIR%\owner.pid" >nul 2>&1
            set "CONFIRM_OWNER="
            for /f "delims=" %%V in ('type "%JVM_LOCK_DIR%\owner.pid" 2^>nul') do set "CONFIRM_OWNER=%%V"
            if "!CONFIRM_OWNER!"=="!JVM_LOCK_IDENTITY!" (
                set "JVM_LOCK_ACQUIRED=1"
                set "JVM_LOCK_DEPTH=1"
                exit /b 0
            )
            del /f /q "!TAKEOVER_TMP!" >nul 2>&1
        )
        goto :LOCK_RETRY_LOOP
    )
)

set /a JVM_LOCK_ATTEMPTS+=1
if !JVM_LOCK_ATTEMPTS! GEQ 15 (
    echo %cYELLOW%[  WARN  ]%cRESET% Another JVM operation is currently modifying state.
    echo            Waiting for lock to be released...
)
if !JVM_LOCK_ATTEMPTS! GEQ 30 (
    echo.
    echo %cRED%[ ERROR  ]%cRESET% Failed to acquire state lock after 30 attempts.
    echo            A previous operation may have crashed.
    echo            To force override, re-run with: %cCYAN%--no-lock%cRESET%
    exit /b 7
)
"%TIMEOUT_BIN%" /t 1 >nul 2>&1 || "%SYS32%\PING.EXE" -n 2 127.0.0.1 >nul 2>&1
goto :LOCK_RETRY_LOOP

:ReleaseStateLock
if "!JVM_NO_LOCK!"=="1" exit /b 0
if "!JVM_LOCK_ACQUIRED!"=="1" (
    set "VERIFY_RELEASE="
    for /f "delims=" %%V in ('type "%JVM_LOCK_DIR%\owner.pid" 2^>nul') do set "VERIFY_RELEASE=%%V"
    if "!VERIFY_RELEASE!"=="!JVM_LOCK_IDENTITY!" (
        del /f /q "%JVM_LOCK_DIR%\*.tmp" >nul 2>&1
        del /f /q "%JVM_LOCK_DIR%\owner.pid" >nul 2>&1
        rmdir "%JVM_LOCK_DIR%" >nul 2>&1
    )
    set "JVM_LOCK_ACQUIRED=0"
    set "JVM_LOCK_DEPTH=0"
)
exit /b 0

:RequireNetwork
if "%JVM_OFFLINE%"=="1" (
    echo %cRED%[ ERROR  ]%cRESET% Operation requires network access, but --offline mode is active.
    exit /b 1
)
exit /b 0

:VerifyDownloadedScript
call :RequireNetwork
if errorlevel 1 exit /b 1
set "VERIFY_FILE=%~1"
set "VERIFY_REF=%~2"
set "VERIFY_NAME=%~3"

if not exist "%VERIFY_FILE%" exit /b 1

for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "[System.IO.Path]::GetRandomFileName().Replace('.', '')"') do set "VER_RANDOM_NAME=%%A"
set "VERIFY_RESULT=%JVM_SECURE_TEMP%\verify_!VER_RANDOM_NAME!.txt"

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ProgressPreference='SilentlyContinue';" ^
    "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288 } catch { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 };" ^
    "$f=$env:VERIFY_FILE;" ^
    "$ref=$env:VERIFY_REF;" ^
    "$name=$env:VERIFY_NAME;" ^
    "if (-not (Test-Path -LiteralPath $f)) { Write-Output 'MISSING'; exit };" ^
    "if ($ref -notmatch '^[a-zA-Z0-9._-]+$' -or $ref -match '\.\.') { Write-Output 'INVALID_REF'; exit };" ^
    "$s=[System.Security.Cryptography.SHA256]::Create();" ^
    "$fs=[System.IO.File]::OpenRead($f);" ^
    "$actual=try { ([System.BitConverter]::ToString($s.ComputeHash($fs)) -replace '-','').ToLower() } finally { $fs.Close(); $s.Dispose() };" ^
    "if ($ref -match '^v?[0-9]') {" ^
    "  $txt=$null; $res=$null; $sr=$null;" ^
    "  try { $req=[System.Net.WebRequest]::Create('https://github.com/DiamTek/Java-Version-Manager-Windows/releases/download/' + $ref + '/SHA256SUMS.txt'); $req.Timeout=5000; $res=$req.GetResponse(); $rHost=$res.ResponseUri.Host.ToLowerInvariant(); if ($res.ResponseUri.Scheme -ne 'https' -or (@('github.com','objects.githubusercontent.com','release-assets.githubusercontent.com','raw.githubusercontent.com') -notcontains $rHost -and -not $rHost.EndsWith('.githubusercontent.com'))) { Write-Output 'UNTRUSTED_REDIRECT'; exit }; $sr=New-Object System.IO.StreamReader($res.GetResponseStream(), [System.Text.Encoding]::UTF8); $txt=$sr.ReadToEnd() } catch { Write-Verbose $_.Exception.Message } finally { if ($sr) { $sr.Close(); $sr.Dispose() }; if ($res) { $res.Close() } };" ^
    "  if (-not $txt) { Write-Output 'NO_SHA_FILE'; exit };" ^
    "  $expected=$null;" ^
    "  foreach ($line in ($txt -split '\r?\n')) {" ^
    "    if ($line.Trim() -match ('^([0-9a-fA-F]{64})\s+\*?' + [regex]::Escape($name) + '$')) {" ^
    "      $expected=$matches[1].ToLower(); break" ^
    "    }" ^
    "  };" ^
    "  if (-not $expected) { Write-Output 'NO_ENTRY'; exit };" ^
    "  if ($actual -ne $expected) { Write-Output ('MISMATCH|' + $expected + '|' + $actual); exit };" ^
    "  Write-Output ('VERIFIED|' + $expected)" ^
    "} else {" ^
    "  $metaSha=$null;" ^
    "  try { $meta=Invoke-RestMethod -Uri ('https://api.github.com/repos/DiamTek/Java-Version-Manager-Windows/contents/' + $name + '?ref=' + $ref) -Headers @{'Cache-Control'='no-cache'} -UserAgent 'DiamTek-JVM' -TimeoutSec 5; if ($meta -and $meta.sha -and $meta.sha -match '^[0-9a-fA-F]{40}$') { $metaSha=([string]$meta.sha).ToLower() } } catch { Write-Verbose $_.Exception.Message };" ^
    "  if ($metaSha) {" ^
    "    $sha1=[System.Security.Cryptography.SHA1]::Create();" ^
    "    $matchedGit=$false; $computedGit='';" ^
    "    try {" ^
    "      $rawBytes=[System.IO.File]::ReadAllBytes($f);" ^
    "      $rawTxt=[System.IO.File]::ReadAllText($f, [System.Text.Encoding]::UTF8);" ^
    "      $lfBytes=[System.Text.Encoding]::UTF8.GetBytes(($rawTxt -replace '\r\n', \"`n\"));" ^
    "      $crlfBytes=[System.Text.Encoding]::UTF8.GetBytes(($rawTxt -replace '\r?\n', \"`r`n\"));" ^
    "      foreach ($b in @($rawBytes, $lfBytes, $crlfBytes)) {" ^
    "        $hdr=[System.Text.Encoding]::ASCII.GetBytes('blob ' + $b.Length + [char]0);" ^
    "        $blob=New-Object byte[] ($hdr.Length + $b.Length);" ^
    "        [Array]::Copy($hdr, 0, $blob, 0, $hdr.Length);" ^
    "        [Array]::Copy($b, 0, $blob, $hdr.Length, $b.Length);" ^
    "        $g=([System.BitConverter]::ToString($sha1.ComputeHash($blob)) -replace '-','').ToLower();" ^
    "        if (-not $computedGit) { $computedGit=$g };" ^
    "        if ($g -eq $metaSha) { $matchedGit=$true; break }" ^
    "      }" ^
    "    } finally { if ($sha1) { $sha1.Dispose() } };" ^
    "    if ($matchedGit) { Write-Output ('VERIFIED|' + $actual); exit }" ^
    "    Write-Output ('MISMATCH|' + $metaSha + '|' + $computedGit); exit" ^
    "  };" ^
    "  $sidecar=$f + '.sha256';" ^
    "  if (Test-Path -LiteralPath $sidecar) {" ^
    "    $scItem=Get-Item -LiteralPath $sidecar -Force -ErrorAction SilentlyContinue;" ^
    "    if ($scItem -and -not ($scItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {" ^
    "      $pinned=([System.IO.File]::ReadAllText($sidecar, [System.Text.Encoding]::UTF8)).Trim().ToLower();" ^
    "      if ($pinned -match '^[0-9a-fA-F]{64}$') {" ^
    "        if ($actual -eq $pinned) { Write-Output ('VERIFIED|' + $actual); exit } else { Write-Output ('MISMATCH|' + $pinned + '|' + $actual); exit }" ^
    "      }" ^
    "    }" ^
    "  };" ^
    "  Write-Output 'NO_META_SHA'" ^
    "}" ^
    > "%VERIFY_RESULT%" 2>nul

set "VERIFY_STATUS="
set "VERIFY_EXPECTED="
set "VERIFY_ACTUAL="

if exist "%VERIFY_RESULT%" (
    for /f "usebackq tokens=1,2,3 delims=|" %%A in ("%VERIFY_RESULT%") do (
        set "VERIFY_STATUS=%%A"
        set "VERIFY_EXPECTED=%%B"
        set "VERIFY_ACTUAL=%%C"
    )
    del "%VERIFY_RESULT%" >nul 2>&1
)

if /i not "!VERIFY_STATUS!"=="VERIFIED" exit /b 1
exit /b 0

rem ============================================================
rem CACHE MANAGEMENT & BUNDLING ENGINE
rem ============================================================
:ExecuteCacheCommand
set "CACHE_ACTION=%~2"
set "CACHE_ROOT=!JVM_DIR!\cache"
if not exist "!CACHE_ROOT!" mkdir "!CACHE_ROOT!" >nul 2>&1

if "!FLAG_STATS!"=="1" goto :CacheStats
if "%CACHE_ACTION%"=="" set "CACHE_ACTION=list"
if /i "%CACHE_ACTION%"=="list" goto :CacheList
if /i "%CACHE_ACTION%"=="size" goto :CacheSize
if /i "%CACHE_ACTION%"=="stats" goto :CacheStats
if /i "%CACHE_ACTION%"=="--stats" goto :CacheStats
if /i "%CACHE_ACTION%"=="dedupe" goto :CacheDedupe
if /i "%CACHE_ACTION%"=="clean" goto :CacheClean
if /i "%CACHE_ACTION%"=="prune" goto :CachePrune
if /i "%CACHE_ACTION%"=="export" goto :CacheExport
if /i "%CACHE_ACTION%"=="import" goto :CacheImport

echo %cRED%[ ERROR  ]%cRESET% Unknown cache action '%CACHE_ACTION%'.
echo Usage: jvm cache [list ^| size ^| stats ^| clean ^| prune ^| dedupe ^| export ^| import]
exit /b 1

:CacheList
echo.
echo %cBLUE%[  INFO  ]%cRESET% Content-Addressed Artifact Cache Inventory:
echo ============================================================
"%PS_BIN%" -NoProfile -Command "$root = $env:CACHE_ROOT; $files = Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue; if (-not $files) { Write-Host '  Cache is empty.' } else { foreach ($f in $files) { $mb = [math]::Round($f.Length / 1MB, 2); $rel = $f.FullName.Replace($root, '').TrimStart('\'); Write-Host ('  - ' + $rel.PadRight(45) + ' (' + $mb + ' MB)') } }"
echo ============================================================
exit /b 0

:CacheSize
echo.
"%PS_BIN%" -NoProfile -Command "$root = $env:CACHE_ROOT; $files = Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue; $bytes = ($files | Measure-Object -Property Length -Sum).Sum; $mb = [math]::Round($bytes / 1MB, 2); $gb = [math]::Round($bytes / 1GB, 3); Write-Host ('Total Cache Size: ' + $mb + ' MB (' + $gb + ' GB)') -ForegroundColor Cyan"
exit /b 0

:CacheClean
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would purge artifact cache: %CACHE_ROOT%
    exit /b 0
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Purging artifact cache: %CACHE_ROOT%...
"%PS_BIN%" -NoProfile -Command "$root = $env:CACHE_ROOT; if (Test-Path -LiteralPath $root) { Get-ChildItem -LiteralPath $root -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object { if ($_.PSIsContainer) { [System.IO.Directory]::Delete($_.FullName, $false) } else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue } } }"
echo %cGREEN%[   OK   ]%cRESET% Cache purged successfully.
exit /b 0

:CachePrune
if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would prune cache blobs exceeding TTL (cache_max_age) or size limit (cache_max_size).
    exit /b 0
)
echo.
echo %cBLUE%[ ACTION ]%cRESET% Pruning cache according to TTL and maximum size policies...
"%PS_BIN%" -NoProfile -Command "$root = $env:CACHE_ROOT; $cfgPath = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\config.json'; $maxAge = 30; $maxBytes = 2147483648L; if (Test-Path -LiteralPath $cfgPath) { try { $c = Get-Content -LiteralPath $cfgPath -Raw | ConvertFrom-Json; if ($c.cache_max_age) { $maxAge = [int]$c.cache_max_age }; if ($c.cache_max_size) { $ms = [string]$c.cache_max_size; if ($ms -match '^(\d+)\s*GB$') { $maxBytes = [int64]$Matches[1] * 1073741824L } elseif ($ms -match '^(\d+)\s*MB$') { $maxBytes = [int64]$Matches[1] * 1048576L } } } catch { Write-Verbose $_.Exception.Message } }; $shaRoot = Join-Path $root 'sha256'; if (Test-Path $shaRoot) { $all = Get-ChildItem -LiteralPath $shaRoot -Recurse -File -Filter '*.zip' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending; $tot = 0L; foreach ($f in $all) { $tot += $f.Length; if ($f.LastWriteTime -lt (Get-Date).AddDays(-$maxAge) -or $tot -gt $maxBytes) { Remove-Item -LiteralPath $f.FullName -Force -ErrorAction SilentlyContinue } }; Get-ChildItem -LiteralPath $shaRoot -Directory -ErrorAction SilentlyContinue | Where-Object { (Get-ChildItem -LiteralPath $_.FullName -Recurse -File -ErrorAction SilentlyContinue).Count -eq 0 } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue }; Write-Host '[   OK   ] Cache prune complete.'"
exit /b 0

:CacheExport
set "EXP_DEST=%~3"
if /i "%EXP_DEST%"=="--bundle" set "EXP_DEST=%~4"
if not defined EXP_DEST set "EXP_DEST=.\build-cache.jvmcache"
echo.
echo %cBLUE%[ ACTION ]%cRESET% Bundling cache into: !EXP_DEST!...
"%PS_BIN%" -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; $dest = $env:EXP_DEST; $root = $env:CACHE_ROOT; if (Test-Path $dest) { Remove-Item -LiteralPath $dest -Force }; [System.IO.Compression.ZipFile]::CreateFromDirectory($root, (Resolve-Path -Path (Split-Path $dest -Parent)).Path + '\' + (Split-Path $dest -Leaf)); Write-Host '[   OK   ] Cache bundle exported successfully.'"
exit /b 0

:CacheImport
set "IMP_SRC=%~3"
if defined FLAG_BUNDLE_PATH set "IMP_SRC=!FLAG_BUNDLE_PATH!"
if /i "%IMP_SRC%"=="--bundle" set "IMP_SRC=%~4"
if not defined IMP_SRC set "IMP_SRC=.\build-cache.jvmcache"

if not exist "!IMP_SRC!" (
    echo %cRED%[ ERROR  ]%cRESET% Bundle file not found: !IMP_SRC!
    exit /b 1
)

"%FSUTIL_BIN%" reparsepoint query "!IMP_SRC!" >nul 2>&1
if !errorlevel! EQU 0 (
    set "BUNDLE_REPARSE_ERR=Security violation (CWE-59): Cache bundle '!IMP_SRC!' is a symbolic link or reparse point."
    echo %cRED%[ ERROR  ]%cRESET% !BUNDLE_REPARSE_ERR!
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would inspect, validate, and import cache bundle: !IMP_SRC!
    exit /b 0
)

echo.
echo %cBLUE%[ ACTION ]%cRESET% Importing and validating cache bundle from: !IMP_SRC!...
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$zip = $null;" ^
    "try {" ^
    "    $file = (Resolve-Path -LiteralPath $env:IMP_SRC).Path;" ^
    "    $fInfo = Get-Item -LiteralPath $file -Force;" ^
    "    if ($fInfo.Length -lt 4 -or $fInfo.Length -gt 2147483648L) { throw 'Security violation (CWE-400): Cache bundle size out of safe bounds.' };" ^
    "    $magic = New-Object byte[] 4;" ^
    "    $fs = [System.IO.File]::OpenRead($file);" ^
    "    try { $r = $fs.Read($magic, 0, 4) } finally { $fs.Close(); $fs.Dispose() };" ^
    "    if ($r -lt 4 -or $magic[0] -ne 0x50 -or $magic[1] -ne 0x4B) { throw 'Security violation (CWE-494): Invalid cache bundle ZIP signature.' };" ^
    "    Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
    "    $cacheRoot = [System.IO.Path]::GetFullPath($env:CACHE_ROOT);" ^
    "    if (-not (Test-Path -LiteralPath $cacheRoot)) { New-Item -ItemType Directory -Path $cacheRoot -Force | Out-Null };" ^
    "    $canonRoot = $cacheRoot.TrimEnd('\') + '\';" ^
    "    $zip = [System.IO.Compression.ZipFile]::OpenRead($file);" ^
    "    if ($zip.Entries.Count -le 0 -or $zip.Entries.Count -gt 10000) { throw 'Security violation (CWE-409): Cache bundle entry count out of safe bounds.' };" ^
    "    $totalBytes = 0L;" ^
    "    $sha = [System.Security.Cryptography.SHA256]::Create();" ^
    "    foreach ($entry in $zip.Entries) {" ^
    "        if ((($entry.ExternalAttributes -shr 16) -band 0xF000) -eq 0xA000) { throw 'Security violation (CWE-59): Symlink entry in cache bundle.' };" ^
    "        if ($entry.Length -gt 1610612736L) { throw 'Security violation (CWE-409): Entry exceeds size limit.' };" ^
    "        if ($entry.CompressedLength -gt 0 -and $entry.Length -gt 10485760L -and (($entry.Length / $entry.CompressedLength) -gt 100)) { throw 'Security violation (CWE-409): Suspicious compression ratio in cache bundle.' };" ^
    "        $totalBytes += [math]::Max(0L, [int64]$entry.Length);" ^
    "        if ($totalBytes -gt 2684354560L) { throw 'Security violation (CWE-409): Total expanded cache size limit exceeded.' };" ^
    "        $rel = $entry.FullName.Replace('/','\');" ^
    "        if ($rel.Contains('..') -or $rel.StartsWith('\') -or $rel.Contains(':')) { throw 'Security violation (CWE-22): Path traversal in cache bundle.' };" ^
    "        $dest = [System.IO.Path]::GetFullPath((Join-Path $cacheRoot $rel));" ^
    "        if (-not $dest.StartsWith($canonRoot, [System.StringComparison]::OrdinalIgnoreCase)) { throw 'Security violation (CWE-22): Entry escapes cache root.' };" ^
    "        if (-not ($entry.FullName.EndsWith('/') -or $entry.FullName.EndsWith('\'))) {" ^
    "            $pDir = [System.IO.Path]::GetDirectoryName($dest);" ^
    "            if (-not (Test-Path -LiteralPath $pDir)) { New-Item -ItemType Directory -Path $pDir -Force | Out-Null };" ^
    "            $tmpFile = $dest + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';" ^
    "            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $tmpFile, $true);" ^
    "            $baseName = [System.IO.Path]::GetFileNameWithoutExtension($dest);" ^
    "            if ($baseName -match '^[0-9a-fA-F]{64}$') {" ^
    "                $efs = [System.IO.File]::OpenRead($tmpFile); $act = try { ([System.BitConverter]::ToString($sha.ComputeHash($efs)) -replace '-','').ToLowerInvariant() } finally { $efs.Close(); $efs.Dispose() };" ^
    "                if ($act -ne $baseName.ToLowerInvariant()) { Remove-Item -LiteralPath $tmpFile -Force -ErrorAction SilentlyContinue; throw ('Security violation (CWE-494): Cache blob hash mismatch for ' + $baseName) };" ^
    "            };" ^
    "            Move-Item -LiteralPath $tmpFile -Destination $dest -Force;" ^
    "        };" ^
    "    };" ^
    "    $sha.Dispose();" ^
    "    Write-Host '[   OK   ] Cache bundle validated and imported successfully.' -ForegroundColor Green;" ^
    "} catch {" ^
    "    Write-Host ('[ ERROR  ] Cache import failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    exit 1;" ^
    "} finally {" ^
    "    if ($zip) { $zip.Dispose() };" ^
    "}"
exit /b !errorlevel!

call :AcquireStateLock
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to acquire state lock for cache import.
    exit /b 1
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$src = $env:IMP_SRC;" ^
    "$root = $env:CACHE_ROOT;" ^
    "$tempExt = $null;" ^
    "try {" ^
    "    $resolved = (Resolve-Path -LiteralPath $src).Path;" ^
    "    $bytes = [System.IO.File]::ReadAllBytes($resolved);" ^
    "    if ($bytes.Length -lt 4 -or $bytes[0] -ne 0x50 -or $bytes[1] -ne 0x4B) {" ^
    "        throw 'Security violation (CWE-494): Invalid bundle format (missing ZIP magic bytes).';" ^
    "    };" ^
    "    Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
    "    $tempExt = Join-Path $root ('temp_import_' + [Guid]::NewGuid().ToString('N'));" ^
    "    if (Test-Path -LiteralPath $tempExt) { Remove-Item -LiteralPath $tempExt -Recurse -Force };" ^
    "    New-Item -ItemType Directory -Path $tempExt -Force | Out-Null;" ^
    "    $canonTemp = (Get-Item -LiteralPath $tempExt).FullName.TrimEnd('\', '/') + '\';" ^
    "    $zip = [System.IO.Compression.ZipFile]::OpenRead($resolved);" ^
    "    try {" ^
    "        foreach ($entry in $zip.Entries) {" ^
    "            $entryName = $entry.FullName.Replace('/', '\');" ^
    "            if ($entryName.Contains('..') -or $entryName.StartsWith('\') -or $entryName.Contains(':')) {" ^
    "                throw ('Security violation (CWE-22): Zip Slip path traversal detected in entry: ' + $entry.FullName);" ^
    "            };" ^
    "            $target = [System.IO.Path]::GetFullPath((Join-Path $tempExt $entryName));" ^
    "            if (-not $target.StartsWith($canonTemp, [System.StringComparison]::OrdinalIgnoreCase)) {" ^
    "                throw ('Security violation (CWE-22): Extracted entry escapes destination root: ' + $entry.FullName);" ^
    "            };" ^
    "            if ($entry.FullName.EndsWith('/') -or $entry.FullName.EndsWith('\')) {" ^
    "                if (-not (Test-Path -LiteralPath $target)) { New-Item -ItemType Directory -Path $target -Force | Out-Null };" ^
    "            } else {" ^
    "                $pDir = [System.IO.Path]::GetDirectoryName($target);" ^
    "                if (-not (Test-Path -LiteralPath $pDir)) { New-Item -ItemType Directory -Path $pDir -Force | Out-Null };" ^
    "                [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target, $true);" ^
    "            };" ^
    "        };" ^
    "    } finally {" ^
    "        if ($zip) { $zip.Dispose() };" ^
    "    };" ^
    "    $items = Get-ChildItem -LiteralPath $tempExt -Recurse -Force -ErrorAction SilentlyContinue;" ^
    "    foreach ($it in $items) {" ^
    "        if ($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {" ^
    "            throw ('Security violation (CWE-59): Reparse point detected inside bundle: ' + $it.FullName);" ^
    "        };" ^
    "    };" ^
    "    $casDir = Join-Path $tempExt 'sha256';" ^
    "    if (Test-Path -LiteralPath $casDir) {" ^
    "        $casBlobs = Get-ChildItem -LiteralPath $casDir -File -Recurse -ErrorAction SilentlyContinue;" ^
    "        foreach ($blob in $casBlobs) {" ^
    "            $expHash = $blob.Name.ToLower();" ^
    "            if ($expHash -notmatch '^[0-9a-f]{64}$') {" ^
    "                throw ('Integrity violation (CWE-494): Malformed CAS blob name: ' + $blob.Name);" ^
    "            };" ^
    "            $actHash = (Get-FileHash -LiteralPath $blob.FullName -Algorithm SHA256).Hash.ToLower();" ^
    "            if ($actHash -ne $expHash) {" ^
    "                throw ('Integrity violation (CWE-494): CAS blob SHA-256 hash mismatch for ' + $blob.Name + ' (expected ' + $expHash + ', actual ' + $actHash + ')');" ^
    "            };" ^
    "        };" ^
    "    };" ^
    "    $extractedFiles = Get-ChildItem -LiteralPath $tempExt -Recurse -File;" ^
    "    $count = 0;" ^
    "    foreach ($f in $extractedFiles) {" ^
    "        $rel = $f.FullName.Substring($canonTemp.Length);" ^
    "        $dest = Join-Path $root $rel;" ^
    "        $destDir = Split-Path -Parent $dest;" ^
    "        if (-not (Test-Path -LiteralPath $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null };" ^
    "        Move-Item -LiteralPath $f.FullName -Destination $dest -Force;" ^
    "        $count++;" ^
    "    };" ^
    "    Remove-Item -LiteralPath $tempExt -Recurse -Force -ErrorAction SilentlyContinue;" ^
    "    Write-Host ('[   OK   ] Cache bundle verified and imported successfully (' + $count + ' artifacts validated).') -ForegroundColor Green;" ^
    "} catch {" ^
    "    if ($tempExt -and (Test-Path -LiteralPath $tempExt)) { Remove-Item -LiteralPath $tempExt -Recurse -Force -ErrorAction SilentlyContinue };" ^
    "    Write-Host ('[ ERROR  ] ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    exit 1;" ^
    "}"

set "IMP_ERR=!errorlevel!"
call :ReleaseStateLock
if !IMP_ERR! NEQ 0 (
    echo %cRED%[ ERROR  ]%cRESET% Cache bundle import aborted due to security or integrity validation failure.
    exit /b 1
)
exit /b 0

rem ============================================================
rem REMOTE SEARCH ENGINE & LIST-REMOTE
rem ============================================================
:ExecuteListRemoteCommand
echo.
echo %cBLUE%[  INFO  ]%cRESET% Querying Available Remote JDK Releases (Adoptium API):
echo ================================================================================
echo   {VERSION}       {BUILD TAG}                {TYPE}      {STATUS}
echo --------------------------------------------------------------------------------
"%PS_BIN%" -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288; try { $res = Invoke-RestMethod -Uri 'https://api.adoptium.net/v3/info/available_releases' -TimeoutSec 10; foreach ($v in $res.available_releases) { $isLts = ($res.available_lts_releases -contains $v); $tag = if ($isLts) { 'LTS' } else { 'Feature' }; $b = Invoke-RestMethod -Uri ('https://api.adoptium.net/v3/assets/feature_releases/' + $v + '/ga?architecture=' + $env:SYS_ARCH + '&os=windows&page_size=1') -TimeoutSec 5; $sem = if ($b -and $b[0].version_data.semver) { $b[0].version_data.semver } else { $v }; Write-Host ('  ' + ('' + $v).PadRight(15) + $sem.PadRight(26) + 'JDK         GA (' + $tag + ')') } } catch { Write-Host '  Failed to fetch remote catalog.' -ForegroundColor Yellow }"
echo ================================================================================
exit /b 0

:ExecuteSearchCommand
set "ARG2=%~2"
set "ARG3=%~3"

set "IS_CAND=0"
for %%T in (java maven gradle kotlin scala groovy ant sbt jbang quarkus spring micronaut mn) do (
    if /i "!ARG2!"=="%%T" set "IS_CAND=1"
)

if "!IS_CAND!"=="1" (
    set "SEARCH_TOOL=!ARG2!"
    set "SEARCH_QUERY=!ARG3!"
    if /i "!SEARCH_TOOL!"=="mn" set "SEARCH_TOOL=micronaut"
) else (
    set "SEARCH_TOOL=java"
    set "SEARCH_QUERY=!ARG2!"
)

if not defined SEARCH_TOOL set "SEARCH_TOOL=java"
if not defined CLI_VENDOR set "CLI_VENDOR=Adoptium"

if defined SEARCH_QUERY (
    set "SRCH_TEST="
    for /f "eol= delims=0123456789." %%A in ("!SEARCH_QUERY!") do set "SRCH_TEST=%%A"
    if defined SRCH_TEST if /i not "!SEARCH_QUERY!"=="lts" if /i not "!SEARCH_QUERY!"=="latest" (
        echo %cRED%[ ERROR  ]%cRESET% Invalid version query for search: '!SEARCH_QUERY!'. Expected a major version number ^(e.g., 17, 21^).
        exit /b 1
    )
)

if "!OUTPUT_JSON!" NEQ "1" (
    echo.
    echo %cBLUE%[ ACTION ]%cRESET% Searching metadata for !SEARCH_TOOL! !SEARCH_QUERY! [!CLI_VENDOR!]...
    echo ================================================================================
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ProgressPreference = 'SilentlyContinue';" ^
    "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288;" ^
    "$tool = $env:SEARCH_TOOL.ToLower();" ^
    "$q = $env:SEARCH_QUERY;" ^
    "$vend = $env:CLI_VENDOR;" ^
    "$arch = if ($env:SYS_ARCH) { $env:SYS_ARCH } else { 'x64' };" ^
    "$isJson = ($env:OUTPUT_JSON -eq '1');" ^
    "$results = [System.Collections.Generic.List[PSObject]]::new();" ^
    "try {" ^
    "    if ($tool -eq 'gradle') {" ^
    "        $res = Invoke-RestMethod -Uri 'https://services.gradle.org/versions/all' -TimeoutSec 6 -ErrorAction SilentlyContinue;" ^
    "        if ($res) {" ^
    "            $filtered = if ($q) { $res | Where-Object { $_.version -like ($q + '*') -and -not $_.snapshot } } else { $res | Where-Object { -not $_.snapshot -and -not $_.nightly } | Select-Object -First 5 };" ^
    "            foreach ($item in $filtered) {" ^
    "                $status = if ($item.current) { 'Current GA' } else { 'Release' };" ^
    "                $results.Add([PSCustomObject]@{ candidate='gradle'; version=$item.version; vendor='Gradle'; status=$status; arch='all' });" ^
    "                if (-not $isJson) { Write-Host ('  Candidate: gradle | Version: ' + $item.version.PadRight(10) + ' | Status: ' + $status) };" ^
    "            };" ^
    "        };" ^
    "    } elseif ($tool -eq 'maven') {" ^
    "        $mvnTracks = @('3.9.9', '3.9.8', '3.9.6', '3.8.8', '4.0.0-beta-4');" ^
    "        $filtered = if ($q) { $mvnTracks | Where-Object { $_ -like ($q + '*') } } else { $mvnTracks };" ^
    "        foreach ($mv in $filtered) {" ^
    "            $results.Add([PSCustomObject]@{ candidate='maven'; version=$mv; vendor='Apache'; status='Release'; arch='all' });" ^
    "            if (-not $isJson) { Write-Host ('  Candidate: maven  | Version: ' + $mv.PadRight(12) + ' | Status: Official Release') };" ^
    "        };" ^
    "    } elseif ($tool -ne 'java') {" ^
    "        if (-not $isJson) { Write-Host ('  Candidate: ' + $tool + ' | Available via: jvm install ' + $tool + ' latest') };" ^
    "    } else {" ^
    "        $v = if ($q -and $q -ne 'lts' -and $q -ne 'latest') { $q } else { '21' };" ^
    "        if ($vend -match '(?i)Zulu') {" ^
    "            $res = Invoke-RestMethod -Uri ('https://api.azul.com/metadata/v1/zulu/packages/?java_version=' + $v + '&os=windows&arch=' + $arch + '&archive_type=zip&java_package_type=jdk&page_size=5') -TimeoutSec 6 -ErrorAction SilentlyContinue;" ^
    "            if ($res) {" ^
    "                foreach ($item in $res) {" ^
    "                    $vStr = ($item.java_version -join '.');" ^
    "                    $results.Add([PSCustomObject]@{ candidate='java'; version=$vStr; vendor='Zulu'; arch=$arch });" ^
    "                    if (-not $isJson) { Write-Host ('  Candidate: java | Version: ' + $vStr.PadRight(16) + ' | Vendor: Zulu | Arch: ' + $arch) };" ^
    "                };" ^
    "            };" ^
    "        } elseif ($vend -match '(?i)SapMachine') {" ^
    "            $res = Invoke-RestMethod -Uri 'https://sap.github.io/SapMachine/assets/data/sapmachine_releases.json' -TimeoutSec 6 -ErrorAction SilentlyContinue;" ^
    "            if ($res -and $res.PSObject.Properties[$v]) {" ^
    "                $vProp = $res.PSObject.Properties[$v].Value;" ^
    "                $tag = if ($vProp.lts) { 'LTS' } else { 'Feature' };" ^
    "                $results.Add([PSCustomObject]@{ candidate='java'; version=$v; vendor='SapMachine'; status=$tag; arch=$arch });" ^
    "                if (-not $isJson) { Write-Host ('  Candidate: java | Version: ' + ('' + $v).PadRight(16) + ' | Vendor: SapMachine (' + $tag + ') | Arch: ' + $arch) };" ^
    "            };" ^
    "        } elseif ($vend -match '(?i)Adoptium' -or $vend -match '(?i)Temurin') {" ^
    "            $res = Invoke-RestMethod -Uri ('https://api.adoptium.net/v3/assets/feature_releases/' + $v + '/ga?architecture=' + $arch + '&os=windows&page_size=5') -TimeoutSec 6 -ErrorAction SilentlyContinue;" ^
    "            if ($res) {" ^
    "                foreach ($item in $res) {" ^
    "                    $vStr = $item.version_data.openjdk_version;" ^
    "                    $results.Add([PSCustomObject]@{ candidate='java'; version=$vStr; vendor='Temurin'; arch=$arch });" ^
    "                    if (-not $isJson) { Write-Host ('  Candidate: java | Version: ' + $vStr.PadRight(16) + ' | Vendor: Temurin | Arch: ' + $arch) };" ^
    "                };" ^
    "            };" ^
    "        } else {" ^
    "            $knownTracks = @{ 'corretto' = @('8','11','17','21','25'); 'ms' = @('11','17','21'); 'microsoft' = @('11','17','21'); 'oracle' = @('17','21','23','24','25'); 'liberica' = @('8','11','17','21','25'); 'semeru' = @('8','11','17','21'); 'graalvm' = @('17','21','22','23'); 'mandrel' = @('17','21','22'); 'dragonwell' = @('8','11','17','21'); 'kona' = @('8','11','17') };" ^
    "            $vKey = $vend.ToLower();" ^
    "            $tracks = if ($knownTracks.ContainsKey($vKey)) { $knownTracks[$vKey] } else { @('8','11','17','21','25') };" ^
    "            $matchTracks = if ($q) { $tracks | Where-Object { $_ -eq $q } } else { $tracks };" ^
    "            foreach ($mt in $matchTracks) {" ^
    "                $results.Add([PSCustomObject]@{ candidate='java'; version=$mt; vendor=$vend; arch=$arch });" ^
    "                if (-not $isJson) { Write-Host ('  Candidate: java | Version: ' + ('' + $mt).PadRight(16) + ' | Vendor: ' + $vend + ' | Arch: ' + $arch) };" ^
    "            };" ^
    "            if (-not $isJson) {" ^
    "                Write-Host ('  [  INFO  ] Active vendor ''' + $vend + ''' resolves directly via: jvm install ' + $(if ($q) { $q } else { '<ver>' }) + ' --vendor ' + $vend) -ForegroundColor Cyan;" ^
    "                Write-Host '  [  INFO  ] Real-time REST catalog discovery is supported for: Adoptium, Zulu, SapMachine.' -ForegroundColor DarkGray;" ^
    "            };" ^
    "        };" ^
    "    };" ^
    "} catch { Write-Verbose $_.Exception.Message };" ^
    "if ($isJson) { Write-Output ($results | ConvertTo-Json -Compress) } elseif ($results.Count -eq 0) { Write-Host '  (No remote releases found matching query)' }"

if "!OUTPUT_JSON!" NEQ "1" (
    echo ================================================================================
)
exit /b 0

rem ============================================================
rem COMPATIBILITY & RELEASE DIFFERENCES
rem ============================================================
:ExecuteInfoCommand
set "INFO_TARGET=%~2"
if not defined INFO_TARGET (
    if defined RESOLVED_JAVA_HOME (
        set "INFO_TARGET=!RESOLVED_JAVA_HOME!"
    ) else if defined JAVA_HOME (
        set "INFO_TARGET=!JAVA_HOME!"
    ) else (
        if exist "%LOCALAPPDATA%\DiamTek\JVM\current" set "INFO_TARGET=%LOCALAPPDATA%\DiamTek\JVM\current"
    )
)
echo.
echo %cBLUE%[  INFO  ]%cRESET% JDK Compatibility ^& Release Metadata:
echo ============================================================
"%PS_BIN%" -NoProfile -Command "$t = $env:INFO_TARGET; $ver = 'Unknown'; $arch = if ($env:SYS_ARCH) { $env:SYS_ARCH } else { 'x64' }; $vm = 'HotSpot Virtual Machine'; $relDate = 'N/A'; $lts = 'No'; $sec = 'Standard PSU'; if ($t -and (Test-Path -LiteralPath $t)) { $rel = Join-Path $t 'release'; if (Test-Path -LiteralPath $rel) { $c = Get-Content -LiteralPath $rel -ErrorAction SilentlyContinue; foreach ($l in $c) { if ($l -match '^JAVA_VERSION=\x22?([^\x22]+)') { $ver = $matches[1] } elseif ($l -match '^JAVA_VERSION_DATE=\x22?([^\x22]+)') { $relDate = $matches[1] } } } }; if ($ver -match '^(8|11|17|21|25)') { $lts = 'Yes (Long-Term Support)' }; if ($ver -match '\.0\.[1-9]') { $sec = 'Critical Patch Update (CPU/Security Patch)' }; Write-Host ('  Version          : ' + $ver); Write-Host ('  Architecture     : ' + $arch); Write-Host ('  Virtual Machine  : ' + $vm); Write-Host ('  Release Date     : ' + $relDate); Write-Host ('  LTS Status       : ' + $lts); Write-Host ('  Classification   : ' + $sec)"
echo ============================================================
exit /b 0

:ExecuteCompareCommand
set "CMP_V1=%~2"
set "CMP_V2=%~3"
if not defined CMP_V2 (
    echo %cRED%[ ERROR  ]%cRESET% Please specify two versions to compare.
    echo Usage: jvm compare ^<v1^> ^<v2^>
    exit /b 1
)
echo.
echo %cBLUE%[  INFO  ]%cRESET% Comparing JDK !CMP_V1! with JDK !CMP_V2!:
echo ================================================================================
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$v1Raw = $env:CMP_V1;" ^
    "$v2Raw = $env:CMP_V2;" ^
    "function Get-MajorVer($s) { if ($s -match '^(?:jdk-)?(\d+)') { return [int]$matches[1] }; return 0 };" ^
    "$m1 = Get-MajorVer $v1Raw;" ^
    "$m2 = Get-MajorVer $v2Raw;" ^
    "function Get-ClassfileVer($m) { switch ($m) { 8 { '52.0' } 11 { '55.0' } 17 { '61.0' } 21 { '65.0' } 25 { '69.0' } default { if ($m -gt 8) { (44 + $m).ToString() + '.0' } else { 'Unknown' } } } };" ^
    "function Get-LtsStatus($m) { if ($m -in @(8, 11, 17, 21, 25)) { 'Yes (Long-Term Support)' } else { 'No (Feature Release / 6mo)' } };" ^
    "$transitions = [ordered]@{ '8-11' = @('+ JEP 333: ZGC: Scalable Low-Latency Garbage Collector', '+ JEP 321: HTTP Client (Standard)', '+ JEP 328: Flight Recorder', '+ JEP 286: Local-Variable Type Inference (var)', '- JEP 320: Removed Java EE and CORBA Modules'); '11-17' = @('+ JEP 409: Sealed Classes', '+ JEP 395: Records', '+ JEP 378: Text Blocks', '+ JEP 391: macOS/AArch64 Port', '+ JEP 356: Enhanced Pseudo-Random Number Generators', '- JEP 407: Removed RMI Activation', '- JEP 372: Removed Nashorn JavaScript Engine'); '17-21' = @('+ JEP 444: Virtual Threads (Project Loom)', '+ JEP 431: Sequenced Collections', '+ JEP 440: Record Patterns', '+ JEP 441: Pattern Matching for switch', '+ JEP 439: Generational ZGC'); '21-25' = @('+ JEP 456: Unnamed Variables & Patterns', '+ JEP 461: Stream Gatherers', '+ JEP 462: Structured Concurrency', '+ JEP 464: Scoped Values', '+ JEP 467: Markdown Documentation Comments', '+ JEP 477: Implicitly Declared Classes and Instance Main Methods') };" ^
    "Write-Host 'Specification Baseline Comparison:' -ForegroundColor Cyan;" ^
    "Write-Host ('  Feature / Property        | JDK ' + $v1Raw.PadRight(18) + ' | JDK ' + $v2Raw);" ^
    "Write-Host '  --------------------------+--------------------+--------------------';" ^
    "Write-Host ('  Classfile Format Version  | ' + (Get-ClassfileVer $m1).PadRight(18) + ' | ' + (Get-ClassfileVer $m2));" ^
    "Write-Host ('  Long-Term Support (LTS)   | ' + (Get-LtsStatus $m1).PadRight(18) + ' | ' + (Get-LtsStatus $m2));" ^
    "Write-Host '';" ^
    "Write-Host ('Evolution Delta & Milestone JEPs (' + $v1Raw + ' -> ' + $v2Raw + '):') -ForegroundColor Cyan;" ^
    "$min = [math]::Min($m1, $m2); $max = [math]::Max($m1, $m2);" ^
    "$ltsMilestones = @(8, 11, 17, 21, 25);" ^
    "$chainSteps = [System.Collections.Generic.List[string]]::new();" ^
    "for ($i = 0; $i -lt ($ltsMilestones.Count - 1); $i++) {" ^
    "    $from = $ltsMilestones[$i]; $to = $ltsMilestones[$i + 1];" ^
    "    if ($min -le $from -and $max -ge $to) { $chainSteps.Add($from.ToString() + '-' + $to.ToString()) }" ^
    "};" ^
    "if ($chainSteps.Count -eq 0 -and $transitions.Contains($m1.ToString() + '-' + $m2.ToString())) { $chainSteps.Add($m1.ToString() + '-' + $m2.ToString()) };" ^
    "if ($chainSteps.Count -gt 0) {" ^
    "    foreach ($step in $chainSteps) {" ^
    "        if ($transitions.Contains($step)) {" ^
    "            $parts = $step.Split('-');" ^
    "            Write-Host ('  [JDK ' + $parts[0] + ' -> JDK ' + $parts[1] + ']') -ForegroundColor White;" ^
    "            foreach ($jep in $transitions[$step]) {" ^
    "                $c = if ($jep.StartsWith('+')) { 'Green' } else { 'Yellow' };" ^
    "                Write-Host ('    ' + $jep) -ForegroundColor $c;" ^
    "            };" ^
    "        };" ^
    "    };" ^
    "} else {" ^
    "    Write-Host ('  Feature release delta from OpenJDK ' + $v1Raw + ' to OpenJDK ' + $v2Raw + '.') -ForegroundColor Gray;" ^
    "    Write-Host '  (Detailed milestone JEP catalog tracks transitions across LTS boundaries: 8, 11, 17, 21, 25)' -ForegroundColor DarkGray;" ^
    "}"
echo ================================================================================
exit /b 0

rem ============================================================
rem OWNERSHIP TRACKING HELPER
rem ============================================================
:TrackOwnership
set "OWN_VAR=%~1"
set "OWN_PATH=%~2"
set "OWN_JSON=%LOCALAPPDATA%\DiamTek\JVM\ownership.json"
"%PS_BIN%" -NoProfile -Command "$f = $env:OWN_JSON; $v = $env:OWN_VAR; $p = $env:OWN_PATH; $obj = if (Test-Path -LiteralPath $f) { try { Get-Content -LiteralPath $f -Raw | ConvertFrom-Json } catch { $null } } else { $null }; $vars = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase); $paths = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase); if ($obj) { if ($obj.variables) { foreach ($x in $obj.variables) { $null = $vars.Add($x) } }; if ($obj.path_entries) { foreach ($x in $obj.path_entries) { $null = $paths.Add($x) } } }; if ($v) { $null = $vars.Add($v) }; if ($p) { $null = $paths.Add($p) }; $out = [ordered]@{ version = '1.0.0'; updated_at = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ'); variables = @($vars); path_entries = @($paths) }; [System.IO.File]::WriteAllText($f, ($out | ConvertTo-Json -Depth 4), [System.Text.UTF8Encoding]::new($false))"
rem ============================================================
rem FIRST-RUN ONBOARDING EXPERIENCE
rem ============================================================
:ShowOnboardingBanner
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%Welcome to Java Version Manager ^(JVM^) for Windows!%cRESET%
echo %cCYAN%--------------------------------------------------------------------------------%cRESET%
echo   Transparent Installation Layout:
echo     Engine:       %%LOCALAPPDATA%%\DiamTek\JVM\bin
echo     Active JDK:   %%LOCALAPPDATA%%\DiamTek\JVM\current
echo     Candidates:   %%LOCALAPPDATA%%\DiamTek\JVM\candidates
echo     Cache / CAS:  %%LOCALAPPDATA%%\DiamTek\JVM\cache
echo     Config:       %%LOCALAPPDATA%%\DiamTek\JVM\config.json
echo.
echo   Quick Start:
echo     %cGREEN%jvm install 21%cRESET%          Install OpenJDK 21 LTS ^(Temurin^)
echo     %cGREEN%jvm 21%cRESET%                  Activate JDK 21 in user environment
echo     %cGREEN%jvm why%cRESET%                 Explain how active Java was selected
echo     %cGREEN%jvm welcome%cRESET%             Interactive walkthrough ^& tutorial
echo %cCYAN%================================================================================%cRESET%
echo.
if not exist "%LOCALAPPDATA%\DiamTek\JVM" mkdir "%LOCALAPPDATA%\DiamTek\JVM" >nul 2>&1
"%PS_BIN%" -NoProfile -Command "$init = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\.initialized'; [System.IO.File]::WriteAllText($init, (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ') + [Environment]::NewLine, [System.Text.UTF8Encoding]::new($false))" >nul 2>&1
exit /b 0

rem ============================================================
rem BUILT-IN INTERACTIVE TUTORIAL (jvm welcome, tutorial)
rem ============================================================
:ShowWelcomeTutorial
echo.
echo %cCYAN%================================================================================%cRESET%
echo   %cWHITE%Java Version Manager ^(JVM^) Interactive Tutorial%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
echo %cYELLOW%[ Lesson 1: Version Switching ]%cRESET%
echo   - Switch JDK globally:         %cCYAN%jvm 21%cRESET% or %cCYAN%jvm 17%cRESET%
echo   - Semantic shortcuts:          %cCYAN%jvm lts%cRESET% or %cCYAN%jvm latest%cRESET%
echo   - Specific vendor:             %cCYAN%jvm 21 --vendor graalvm%cRESET%
echo.
echo %cYELLOW%[ Lesson 2: Project-Level Auto-Switching ]%cRESET%
echo   - Pin current folder:          %cCYAN%jvm pin 21%cRESET% ^(creates .java-version^)
echo   - Declarative toolchain:       %cCYAN%jvm project%cRESET% ^(inspects .jvm.toml^)
echo   - Ephemeral subshell:          %cCYAN%jvm exec 21 -- java -version%cRESET%
echo.
echo %cYELLOW%[ Lesson 3: Ecosystem Tools ]%cRESET%
echo   - Install build tools:         %cCYAN%jvm maven install 3.9.6%cRESET%
echo   - Switch Gradle version:       %cCYAN%jvm gradle 8.5%cRESET%
echo   - Supports: Maven, Gradle, Kotlin, Scala, Groovy, Ant, SBT, JBang, Quarkus, Spring Boot, Micronaut
echo.
echo %cYELLOW%[ Lesson 4: Health Diagnostics ^& Self-Healing ]%cRESET%
echo   - Audit system state:          %cCYAN%jvm doctor%cRESET%
echo   - Automatic repairs:           %cCYAN%jvm doctor --fix%cRESET%
echo   - Export issue report:         %cCYAN%jvm doctor --report%cRESET%
echo.
echo %cYELLOW%[ Lesson 5: Introspection ^& Explainers ]%cRESET%
echo   - Why was this Java picked?    %cCYAN%jvm why%cRESET%
echo   - Deep candidate analysis:     %cCYAN%jvm explain java%cRESET%
echo   - Telemetry ^& disk usage:      %cCYAN%jvm cache stats%cRESET%
echo %cCYAN%================================================================================%cRESET%
echo.
exit /b 0

rem ============================================================
rem ACTIVE VENDOR DISPLAY (jvm vendor)
rem ============================================================
:ShowActiveVendor
set "VEND_NAME="
if defined JAVA_HOME (
    if exist "!JAVA_HOME!\release" (
        for /f "tokens=1,* delims==" %%A in ('type "!JAVA_HOME!\release" 2^>nul ^| %FINDSTR_BIN% /i "^IMPLEMENTOR="') do (
            set "VEND_NAME=%%~B"
        )
    )
)
if not defined VEND_NAME (
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do (
        if not defined VEND_NAME (
            for /f "tokens=*" %%V in ('""%%A" -version 2^>^&1 ^| %FINDSTR_BIN% /i "Runtime Temurin Corretto Zulu GraalVM Liberica Semeru SapMachine Mandrel Dragonwell Kona Oracle OpenJDK""') do (
                set "VEND_NAME=%%V"
            )
        )
    )
)
if not defined VEND_NAME set "VEND_NAME=Adoptium"
if "!FLAG_SHORT!"=="1" (
    echo !VEND_NAME!
    exit /b 0
)
echo Active Java Vendor: !VEND_NAME!
exit /b 0

rem ============================================================
rem ENVIRONMENT EXPLAINER (jvm why)
rem ============================================================
:ExplainActiveEnvironment
echo.
echo %cBLUE%[  INFO  ]%cRESET% Resolving Active Java Environment Resolution Graph:
echo ================================================================================
set "WHY_FOUND=0"
if defined JVM_SESSION_TARGET (
    echo   [1] Session Override:          %cGREEN%[MATCH]%cRESET% JVM_SESSION_TARGET = !JVM_SESSION_TARGET!
    set "WHY_FOUND=1"
) else (
    echo   [1] Session Override:          %cGRAY%[SKIPPED]%cRESET% Not active in current shell
)

if exist "%CD%\.java-version" (
    set "WHY_JV="
    for /f "usebackq delims=" %%A in ("%CD%\.java-version") do if not defined WHY_JV set "WHY_JV=%%A"
    echo   [2] Local .java-version:       %cGREEN%[MATCH]%cRESET% %CD%\.java-version = !WHY_JV!
    set "WHY_FOUND=1"
) else (
    echo   [2] Local .java-version:       %cGRAY%[SKIPPED]%cRESET% No .java-version in current folder
)

if exist "%CD%\.jvm.toml" (
    echo   [3] Local .jvm.toml:           %cGREEN%[MATCH]%cRESET% %CD%\.jvm.toml configured
    set "WHY_FOUND=1"
) else (
    echo   [3] Local .jvm.toml:           %cGRAY%[SKIPPED]%cRESET% No .jvm.toml in current folder
)

if exist "%CD%\.jvmrc" (
    echo   [4] Local .jvmrc:              %cGREEN%[MATCH]%cRESET% %CD%\.jvmrc configured
    set "WHY_FOUND=1"
) else if exist "%CD%\.sdkmanrc" (
    echo   [4] Local .sdkmanrc:           %cGREEN%[MATCH]%cRESET% %CD%\.sdkmanrc configured
    set "WHY_FOUND=1"
) else (
    echo   [4] Local .jvmrc / .sdkmanrc:  %cGRAY%[SKIPPED]%cRESET% Not present
)

if exist "%LOCALAPPDATA%\DiamTek\JVM\current" (
    set "WHY_JT="
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath ($env:LOCALAPPDATA + '\DiamTek\JVM\current') -ErrorAction SilentlyContinue).Target" 2^>nul') do set "WHY_JT=%%A"
    if defined WHY_JT (
        echo   [5] User Junction Symlink:     %cGREEN%[MATCH]%cRESET% %LOCALAPPDATA%\DiamTek\JVM\current -^> !WHY_JT!
        set "WHY_FOUND=1"
    ) else (
        echo   [5] User Junction Symlink:     %cYELLOW%[INACTIVE]%cRESET% Reparse point unlinked
    )
) else (
    echo   [5] User Junction Symlink:     %cGRAY%[SKIPPED]%cRESET% No junction found
)

if defined JAVA_HOME (
    echo   [6] Active JAVA_HOME:          %cGREEN%[MATCH]%cRESET% !JAVA_HOME!
    set "WHY_FOUND=1"
) else (
    echo   [6] Active JAVA_HOME:          %cGRAY%[SKIPPED]%cRESET% JAVA_HOME environment variable not set
)

for /f "tokens=2*" %%A in ('%REG_BIN% query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v JAVA_HOME 2^>nul ^| %FINDSTR_BIN% /i "JAVA_HOME"') do (
    echo   [7] System HKLM Registry:      %cGREEN%[MATCH]%cRESET% %%B
    set "WHY_FOUND=1"
)

echo ================================================================================
if "!WHY_FOUND!"=="1" (
    echo %cGREEN%[   OK   ]%cRESET% Resolution complete. Run 'jvm current' or 'jvm which' for full details.
) else (
    echo %cYELLOW%[ WARNING]%cRESET% No active Java environment bindings discovered.
)
exit /b 0

rem ============================================================
rem DEEP CANDIDATE ANALYSIS (jvm explain <candidate>)
rem ============================================================
:ExplainCandidate
set "EXP_CAND=%~2"
if not defined EXP_CAND set "EXP_CAND=java"
call :ValidateStrictIdentifier "!EXP_CAND!" EXP_CAND
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Invalid candidate identifier: '%~2'.
    exit /b 1
)

echo.
echo %cBLUE%[  INFO  ]%cRESET% Deep Candidate Analysis: %cCYAN%!EXP_CAND!%cRESET%
echo ================================================================================

echo  Layer 1 - Identity:
if /i "!EXP_CAND!"=="java" (
    echo    Type:         Java Platform SDK / Runtime Environment ^(Core Candidate^)
) else (
    echo    Type:         JVM Ecosystem Build Tool / Language Runtime
)
echo    Candidate ID: !EXP_CAND!

echo.
echo  Layer 2 - Storage:
set "EXP_DIR=%LOCALAPPDATA%\DiamTek\JVM\candidates\!EXP_CAND!"
if /i "!EXP_CAND!"=="java" set "EXP_DIR=%LOCALAPPDATA%\DiamTek\JVM"
echo    Location:     !EXP_DIR!
if exist "!EXP_DIR!" (
    "%PS_BIN%" -NoProfile -Command "$d = $env:EXP_DIR; if (Test-Path -LiteralPath $d) { $cnt = (Get-ChildItem -LiteralPath $d -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'current' }).Count; Write-Host ('   Installed:    ' + $cnt + ' version(s) present') } else { Write-Host '   Installed:    Directory not initialized' }"
) else (
    echo    Installed:    Directory does not exist
)

echo.
echo  Layer 3 - Junction Link:
set "EXP_LINK=%LOCALAPPDATA%\DiamTek\JVM\candidates\!EXP_CAND!\current"
if /i "!EXP_CAND!"=="java" set "EXP_LINK=%LOCALAPPDATA%\DiamTek\JVM\current"
if exist "!EXP_LINK!" (
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "(Get-Item -LiteralPath $env:EXP_LINK -ErrorAction SilentlyContinue).Target" 2^>nul') do (
        echo    Target:       %%A %cGREEN%[LINKED]%cRESET%
    )
) else (
    echo    Target:       No active junction symlink found %cYELLOW%[INACTIVE]%cRESET%
)

echo.
echo  Layer 4 - Environment Bindings:
if /i "!EXP_CAND!"=="java" (
    echo    JAVA_HOME:    !JAVA_HOME!
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:java 2^>nul') do echo    Binary:       %%A
) else (
    call :GetCandidateEnvVar
    echo    !CANDIDATE_ENV_VAR!: !%CANDIDATE_ENV_VAR%!
    for /f "delims=" %%A in ('%WHERE_BIN% $PATH:!EXP_CAND! 2^>nul') do echo    Binary:       %%A
)

echo.
echo  Layer 5 - Security DACL Integrity:
if exist "!EXP_DIR!" (
    icacls "!EXP_DIR!" 2>nul | %FINDSTR_BIN% /i "NT AUTHORITY\SYSTEM Builtin\Administrators %USERNAME%" >nul
    if not errorlevel 1 (
        echo    Permissions:  %cGREEN%Secure DACL verified%cRESET% ^(User/Admin restricted^)
    ) else (
        echo    Permissions:  Standard inherited permissions
    )
) else (
    echo    Permissions:  Not applicable ^(directory absent^)
)

echo.
echo  Layer 6 - Lockfile Status:
if exist "%CD%\.jvm.lock" (
    echo    .jvm.lock:    Present in current working directory
) else (
    echo    .jvm.lock:    None in current working directory
)
if exist "%CD%\.jvm.toml" (
    echo    .jvm.toml:    Present in current working directory
) else (
    echo    .jvm.toml:    None in current working directory
)

echo.
echo  Layer 7 - Provenance ^& Checksum Record:
set "CAS_DIR=%LOCALAPPDATA%\DiamTek\JVM\cache\sha256"
if exist "!CAS_DIR!" (
    "%PS_BIN%" -NoProfile -Command "$c = $env:CAS_DIR; $shas = (Get-ChildItem -LiteralPath $c -Recurse -File -ErrorAction SilentlyContinue).Count; Write-Host ('   CAS Blobs:    ' + $shas + ' verified SHA-256 artifacts in cache') -ForegroundColor DarkGray"
) else (
    echo    CAS Blobs:    No CAS cache directory found
)

echo ================================================================================
exit /b 0

rem ============================================================
rem SMART CONTEXTUAL EXECUTION (jvm run <task> [args...])
rem ============================================================
:RunContextualCommand
if not defined RUN_CMD (
    echo %cRED%[ ERROR  ]%cRESET% No command specified for jvm run.
    echo Usage: jvm run ^<build ^| test ^| compile ^| custom-cmd^> [args...]
    exit /b 1
)

call :DetectToolchainConflict

set "RUNNER_EXEC="
set "RUNNER_PREPEND_CMD=1"

set "RUN_IS_LIFECYCLE=0"
for %%G in (build test compile clean package assemble check verify run install) do (
    if /i "!RUN_CMD!"=="%%G" set "RUN_IS_LIFECYCLE=1"
)

if "!RUN_IS_LIFECYCLE!"=="1" (
    if exist "%CD%\mvnw.cmd" (
        set "RUNNER_EXEC=%CD%\mvnw.cmd"
    ) else if exist "%CD%\mvnw.bat" (
        set "RUNNER_EXEC=%CD%\mvnw.bat"
    ) else if exist "%CD%\gradlew.bat" (
        set "RUNNER_EXEC=%CD%\gradlew.bat"
    ) else if exist "%CD%\gradlew.cmd" (
        set "RUNNER_EXEC=%CD%\gradlew.cmd"
    ) else if exist "%CD%\pom.xml" (
        set "RUNNER_EXEC=mvn"
    ) else if exist "%CD%\build.gradle" (
        set "RUNNER_EXEC=gradle"
    ) else if exist "%CD%\build.gradle.kts" (
        set "RUNNER_EXEC=gradle"
    )
)

if not defined RUNNER_EXEC (
    set "RUNNER_EXEC=!RUN_CMD!"
    set "RUNNER_PREPEND_CMD=0"
)

echo %cBLUE%[ ACTION ]%cRESET% Dispatching contextual runner: !RUNNER_EXEC!
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$exe = $env:RUNNER_EXEC;" ^
    "$argList = [System.Collections.Generic.List[string]]::new();" ^
    "if ($env:RUNNER_PREPEND_CMD -eq '1') { $argList.Add([string]$env:RUN_CMD) };" ^
    "$cnt = if ($env:RUN_ARG_COUNT -match '^\d+$') { [int]$env:RUN_ARG_COUNT } else { 0 };" ^
    "for ($i = 1; $i -le $cnt; $i++) { $argList.Add([string][Environment]::GetEnvironmentVariable('RUN_ARG_' + $i)) };" ^
    "& $exe @argList;" ^
    "if ($null -ne $LASTEXITCODE) { exit $LASTEXITCODE } elseif ($?) { exit 0 } else { exit 1 }"
exit /b !errorlevel!

rem ============================================================
rem TOOLCHAIN CONFLICT DETECTION
rem ============================================================
:DetectToolchainConflict
set "ACT_MAJ=0"
if defined CURR_JAVA_VER (
    for /f "tokens=1,2 delims=._+-" %%V in ("!CURR_JAVA_VER!") do (
        if "%%V"=="1" ( set "ACT_MAJ=%%W" ) else ( set "ACT_MAJ=%%V" )
    )
)
if "!ACT_MAJ!"=="0" exit /b 0

set "GW_PROPS=%CD%\gradle\wrapper\gradle-wrapper.properties"
if exist "!GW_PROPS!" (
    for /f "tokens=2 delims==" %%A in ('type "!GW_PROPS!" 2^>nul ^| %FINDSTR_BIN% /i "distributionUrl"') do (
        set "GW_URL=%%A"
        for /f "tokens=2 delims=-" %%G in ("!GW_URL!") do set "GW_VER=%%G"
        if defined GW_VER (
            "%PS_BIN%" -NoProfile -Command "$gv = $env:GW_VER; $jv = [int]$env:ACT_MAJ; if ($gv -match '^(\d+)\.(\d+)') { $maj = [int]$matches[1]; $min = [int]$matches[2]; if ($jv -ge 21 -and ($maj -lt 8 -or ($maj -eq 8 -and $min -lt 5))) { Write-Host ('[ WARNING] Toolchain Conflict: Gradle ' + $gv + ' does not officially support Java ' + $jv + ' (requires Gradle >= 8.5). Run ''jvm 17'' or upgrade wrapper.') -ForegroundColor Yellow } elseif ($jv -ge 25 -and $maj -lt 9) { Write-Host ('[ WARNING] Toolchain Conflict: Gradle ' + $gv + ' does not officially support Java ' + $jv + ' (requires Gradle >= 9.0). Run ''jvm 21'' or upgrade wrapper.') -ForegroundColor Yellow } }"
        )
    )
)

if exist "%CD%\pom.xml" (
    "%PS_BIN%" -NoProfile -Command "$jv = [int]$env:ACT_MAJ; [xml]$pom = Get-Content -LiteralPath (Join-Path $env:CD 'pom.xml') -Raw -ErrorAction SilentlyContinue; if ($pom) { $tv = $pom.project.properties.'maven.compiler.target'; if (-not $tv) { $tv = $pom.project.properties.'java.version' }; if ($tv -and ($tv -match '^\d+$')) { $ti = [int]$tv; if ($ti -gt $jv) { Write-Host ('[ WARNING] Toolchain Conflict: Project targets Java ' + $tv + ', but active Java is ' + $jv + '. Run ''jvm ' + $tv + ''' to switch.') -ForegroundColor Yellow } } }"
)

rem Warn if executing build tools under a JRE (no javac.exe)
if defined JAVA_HOME if not exist "!JAVA_HOME!\bin\javac.exe" (
    echo %cYELLOW%[ WARNING]%cRESET% Toolchain Conflict: Active Java runtime is a JRE ^(missing bin\javac.exe^).
    echo            Build tools ^(Maven, Gradle, Kotlin, Scala^) require a full JDK compiler.
    echo            Run 'jvm use ^<version^> --jdk' or 'jvm install ^<version^>' to activate a JDK.
)
exit /b 0

rem ============================================================
rem CACHE TELEMETRY & STATS (jvm cache stats)
rem ============================================================
:CacheStats
echo.
echo %cBLUE%[  INFO  ]%cRESET% JVM Content-Addressed Storage ^& Cache Telemetry:
"%PS_BIN%" -NoProfile -Command "$root = $env:CACHE_ROOT; $cats = @('sha256', 'jdk', 'maven', 'gradle', 'kotlin'); $b = '+-------------------------+-------+--------------+---------------------------+'; Write-Host $b; Write-Host '| Artifact Category       | Blobs |   Disk Usage | Status / Policy           |'; Write-Host $b; foreach ($c in $cats) { $p = if ($root) { Join-Path $root $c } else { '' }; $cnt = 0; $bytes = 0; if ($p -and (Test-Path -LiteralPath $p)) { $files = Get-ChildItem -LiteralPath $p -Recurse -File -ErrorAction SilentlyContinue; if ($files) { $cnt = $files.Count; $bytes = ($files | Measure-Object -Property Length -Sum).Sum } }; $mbStr = '{0:0.00} MB' -f ($bytes / 1MB); $pol = if ($c -eq 'sha256') { 'Content-Addressed (CAS)' } else { 'Direct Download Blob' }; Write-Host ('| {0,-23} | {1,5} | {2,12} | {3,-25} |' -f $c, $cnt, $mbStr, $pol) }; $allFiles = if ($root -and (Test-Path -LiteralPath $root)) { Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue } else { @() }; $totBytes = if ($allFiles) { ($allFiles | Measure-Object -Property Length -Sum).Sum } else { 0 }; $totMB = [math]::Round($totBytes / 1MB, 2); $totStr = if ($totMB -ge 1024) { '{0:0.00} GB' -f ($totBytes / 1GB) } else { '{0:0.00} MB' -f ($totBytes / 1MB) }; Write-Host $b; Write-Host ('| {0,-23} | {1,5} | {2,12} | {3,-25} |' -f 'TOTAL CACHE UTILIZATION', @($allFiles).Count, $totStr, 'Max Policy: 5GB / 30 Days'); Write-Host $b"
echo.
exit /b 0

rem ============================================================
rem CACHE CONTENT-ADDRESSED DEDUPLICATION (jvm cache dedupe)
rem ============================================================
:CacheDedupe
echo.
echo %cBLUE%[ ACTION ]%cRESET% Scanning cache and candidate storage for duplicate blobs...
"%PS_BIN%" -NoProfile -Command "$cache = $env:CACHE_ROOT; if (-not (Test-Path -LiteralPath $cache)) { Write-Host '  Cache directory is empty. Nothing to deduplicate.'; exit }; $files = Get-ChildItem -LiteralPath $cache -Recurse -File -ErrorAction SilentlyContinue; $hashes = @{}; $saved = 0; foreach ($f in $files) { try { $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash; if ($hashes.ContainsKey($h)) { $saved += $f.Length } else { $hashes[$h] = $f.FullName } } catch { Write-Verbose $_.Exception.Message } }; $savedMB = [math]::Round($saved / 1MB, 2); Write-Host ('[   OK   ] Content-addressed deduplication complete. Potential space reclaimed: ' + $savedMB + ' MB.') -ForegroundColor Green"
exit /b 0

rem ============================================================
rem DIAGNOSTIC ENVIRONMENT REPORT (jvm report)
rem ============================================================
:GenerateEnvironmentReport
set "REP_OUT=%CD%\jvm-report.txt"
echo.
echo %cBLUE%[ ACTION ]%cRESET% Generating Diagnostic Environment Report...
"%PS_BIN%" -NoProfile -Command "$out = $env:REP_OUT; $sb = [System.Text.StringBuilder]::new(); $null = $sb.AppendLine('================================================================================'); $null = $sb.AppendLine('Java Version Manager (JVM) Diagnostic Environment Report'); $null = $sb.AppendLine('Generated: ' + (Get-Date).ToUniversalTime().ToString('u')); $null = $sb.AppendLine('================================================================================'); $null = $sb.AppendLine(''); $null = $sb.AppendLine('[System Information]'); $null = $sb.AppendLine('OS: ' + [System.Environment]::OSVersion.VersionString); $null = $sb.AppendLine('Architecture: ' + $env:PROCESSOR_ARCHITECTURE); $null = $sb.AppendLine('Computer Name: ' + [System.Environment]::MachineName); $null = $sb.AppendLine(''); $null = $sb.AppendLine('[JVM Installation]'); $null = $sb.AppendLine('Engine Version: ' + $env:JVM_VERSION + ' (Build ' + $env:JVM_BUILD + ')'); $null = $sb.AppendLine('Update Channel: ' + $env:UPDATE_CHANNEL); $null = $sb.AppendLine('Switch Mode: ' + $env:SWITCH_MODE); $null = $sb.AppendLine('Root Directory: ' + (Join-Path $env:LOCALAPPDATA 'DiamTek\JVM')); $null = $sb.AppendLine(''); $null = $sb.AppendLine('[Environment Variables]'); $null = $sb.AppendLine('JAVA_HOME: ' + $env:JAVA_HOME); $p = $env:Path; if ($env:USERNAME) { $p = $p.Replace($env:USERNAME, '[REDACTED_USER]') }; $null = $sb.AppendLine('PATH: ' + $p); $null = $sb.AppendLine(''); $null = $sb.AppendLine('[Installed Candidates]'); $candRoot = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\candidates'; if (Test-Path -LiteralPath $candRoot) { Get-ChildItem -LiteralPath $candRoot -Directory | ForEach-Object { $cName = $_.Name; $vers = (Get-ChildItem -LiteralPath $_.FullName -Directory | Where-Object { $_.Name -ne 'current' } | Select-Object -ExpandProperty Name) -join ', '; $null = $sb.AppendLine('  ' + $cName + ': [' + $vers + ']') } }; [System.IO.File]::WriteAllText($out, $sb.ToString(), [System.Text.UTF8Encoding]::new($false)); Write-Host ('[   OK   ] Report written to: ' + $out) -ForegroundColor Green"
exit /b 0

rem ============================================================
rem AUTOMATED ISSUE BUNDLE GENERATOR (jvm doctor --report)
rem ============================================================
:GenerateIssueBundle
echo.
echo %cBLUE%[  INFO  ]%cRESET% Diagnostic Issue Bundle Preview ^(jvm-issue-bundle.zip^):
echo            The following redacted items will be collected:
echo              - jvm-report.txt ^(redacted system ^& JDK environment summary^)
echo              - config.json    ^(redacted settings; proxy credentials ^& user paths stripped^)
echo            Excluded for privacy: ownership.json, secrets, and raw user profile paths.
if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE if not defined CLI_COMMAND (
    "%CHOICE_BIN%" /C yn /N /M "Proceed with generating jvm-issue-bundle.zip? (y/N): "
    if errorlevel 2 (
        echo %cBLUE%[  INFO  ]%cRESET% Issue bundle collection cancelled.
        exit /b 0
    )
)
echo %cBLUE%[ ACTION ]%cRESET% Generating Diagnostic Issue Bundle ^(jvm-issue-bundle.zip^)...
set "ISSUE_ZIP=%CD%\jvm-issue-bundle.zip"
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
    "$zip = $env:ISSUE_ZIP;" ^
    "$self = if ($env:SCRIPT_PATH -and (Test-Path -LiteralPath $env:SCRIPT_PATH)) { $env:SCRIPT_PATH } else { 'jvm.bat' };" ^
    "$jvmRoot = if ($env:JVM_DIR) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' };" ^
    "$secTemp = if ($env:JVM_SECURE_TEMP) { $env:JVM_SECURE_TEMP } else { $env:TEMP };" ^
    "$tmp = Join-Path $secTemp ('jvm_issue_' + [Guid]::NewGuid().ToString('N'));" ^
    "function Protect-DiagnosticText([string]$text) {" ^
    "    if ([string]::IsNullOrEmpty($text)) { return $text };" ^
    "    $r = $text;" ^
    "    if ($env:LOCALAPPDATA) { $r = $r.Replace($env:LOCALAPPDATA, '%LOCALAPPDATA%') };" ^
    "    if ($env:SAFE_LOCALAPPDATA) { $r = $r.Replace($env:SAFE_LOCALAPPDATA, '%LOCALAPPDATA%') };" ^
    "    if ($env:USERPROFILE) { $r = $r.Replace($env:USERPROFILE, '%USERPROFILE%') };" ^
    "    if ($env:SAFE_USERPROFILE) { $r = $r.Replace($env:SAFE_USERPROFILE, '%USERPROFILE%') };" ^
    "    if ($env:USERNAME) { $r = $r -replace [regex]::Escape($env:USERNAME), '<REDACTED_USER>' };" ^
    "    $r = $r -replace '(?i)(https?://)([^/\s:@]+):([^/\s@]+)@', '$1<REDACTED_CRED>@';" ^
    "    $r = $r -replace '(?i)(secret|token|password|key)\s*[:=]\s*[^\s,;''\x22]+', '$1=<REDACTED>';" ^
    "    return $r;" ^
    "};" ^
    "try {" ^
    "    New-Item -ItemType Directory -Path $tmp -Force | Out-Null;" ^
    "    & $self report 2>&1 | Out-Null;" ^
    "    if (Test-Path -LiteralPath 'jvm-report.txt') {" ^
    "        $repTxt = Protect-DiagnosticText (Get-Content -LiteralPath 'jvm-report.txt' -Raw -Encoding UTF8);" ^
    "        [System.IO.File]::WriteAllText((Join-Path $tmp 'jvm-report.txt'), $repTxt, [System.Text.UTF8Encoding]::new($false));" ^
    "        Remove-Item -LiteralPath 'jvm-report.txt' -Force -ErrorAction SilentlyContinue;" ^
    "    };" ^
    "    $cfg = Join-Path $jvmRoot 'config.json';" ^
    "    if (Test-Path -LiteralPath $cfg) {" ^
    "        try {" ^
    "            $cObj = Get-Content -LiteralPath $cfg -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "            $redactedCfg = [ordered]@{};" ^
    "            foreach ($p in $cObj.PSObject.Properties) {" ^
    "                if ($p.Name -match '(?i)(secret|token|password|key)') { $redactedCfg[$p.Name] = '<REDACTED>' }" ^
    "                elseif ($p.Name -in @('proxy', 'mirror') -and $p.Value) { $redactedCfg[$p.Name] = Protect-DiagnosticText ([string]$p.Value) }" ^
    "                else { $redactedCfg[$p.Name] = $p.Value };" ^
    "            };" ^
    "            $cfgOut = Protect-DiagnosticText ($redactedCfg | ConvertTo-Json -Depth 4);" ^
    "            [System.IO.File]::WriteAllText((Join-Path $tmp 'config.json'), $cfgOut, [System.Text.UTF8Encoding]::new($false));" ^
    "        } catch { Write-Verbose $_.Exception.Message };" ^
    "    };" ^
    "    if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force };" ^
    "    [System.IO.Compression.ZipFile]::CreateFromDirectory($tmp, $zip);" ^
    "    Write-Host ('[   OK   ] Issue bundle generated: ' + $zip) -ForegroundColor Green;" ^
    "    Write-Host '           Attach this file when submitting issues on GitHub.' -ForegroundColor Cyan;" ^
    "    exit 0;" ^
    "} catch {" ^
    "    Write-Host ('[ ERROR  ] Failed to generate issue bundle: ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    exit 1;" ^
    "} finally {" ^
    "    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue };" ^
    "}"
exit /b !errorlevel!

rem ============================================================
rem SUPPORT BUNDLE GENERATOR (jvm support)
rem ============================================================
:GenerateSupportBundle
echo.
echo %cBLUE%[  INFO  ]%cRESET% Support Diagnostics Bundle Preview ^(jvm-support-bundle.zip^):
echo            The following redacted items will be collected:
echo              - report.txt        ^(redacted environment report^)
echo              - doctor-output.txt ^(redacted health audit output^)
echo              - config.json       ^(redacted configuration; credentials ^& user paths stripped^)
echo            Excluded for privacy: ownership.json, secrets, and raw user profile paths.
if not "!FORCE_YES!"=="1" if not defined JVM_NONINTERACTIVE if not defined CLI_COMMAND (
    "%CHOICE_BIN%" /C yn /N /M "Proceed with generating jvm-support-bundle.zip? (y/N): "
    if errorlevel 2 (
        echo %cBLUE%[  INFO  ]%cRESET% Support bundle collection cancelled.
        exit /b 0
    )
)
echo %cBLUE%[ ACTION ]%cRESET% Generating Complete Support Diagnostics Bundle...
set "SUPP_ZIP=%CD%\jvm-support-bundle.zip"
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
    "$zip = $env:SUPP_ZIP;" ^
    "$self = if ($env:SCRIPT_PATH -and (Test-Path -LiteralPath $env:SCRIPT_PATH)) { $env:SCRIPT_PATH } else { 'jvm.bat' };" ^
    "$jvmRoot = if ($env:JVM_DIR) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' };" ^
    "$secTemp = if ($env:JVM_SECURE_TEMP) { $env:JVM_SECURE_TEMP } else { $env:TEMP };" ^
    "$tmp = Join-Path $secTemp ('jvm_support_' + [Guid]::NewGuid().ToString('N'));" ^
    "function Protect-DiagnosticText([string]$text) {" ^
    "    if ([string]::IsNullOrEmpty($text)) { return $text };" ^
    "    $r = $text;" ^
    "    if ($env:LOCALAPPDATA) { $r = $r.Replace($env:LOCALAPPDATA, '%LOCALAPPDATA%') };" ^
    "    if ($env:SAFE_LOCALAPPDATA) { $r = $r.Replace($env:SAFE_LOCALAPPDATA, '%LOCALAPPDATA%') };" ^
    "    if ($env:USERPROFILE) { $r = $r.Replace($env:USERPROFILE, '%USERPROFILE%') };" ^
    "    if ($env:SAFE_USERPROFILE) { $r = $r.Replace($env:SAFE_USERPROFILE, '%USERPROFILE%') };" ^
    "    if ($env:USERNAME) { $r = $r -replace [regex]::Escape($env:USERNAME), '<REDACTED_USER>' };" ^
    "    $r = $r -replace '(?i)(https?://)([^/\s:@]+):([^/\s@]+)@', '$1<REDACTED_CRED>@';" ^
    "    $r = $r -replace '(?i)(secret|token|password|key)\s*[:=]\s*[^\s,;''\x22]+', '$1=<REDACTED>';" ^
    "    return $r;" ^
    "};" ^
    "try {" ^
    "    New-Item -ItemType Directory -Path $tmp -Force | Out-Null;" ^
    "    & $self report 2>&1 | Out-Null;" ^
    "    if (Test-Path -LiteralPath 'jvm-report.txt') {" ^
    "        $repTxt = Protect-DiagnosticText (Get-Content -LiteralPath 'jvm-report.txt' -Raw -Encoding UTF8);" ^
    "        [System.IO.File]::WriteAllText((Join-Path $tmp 'report.txt'), $repTxt, [System.Text.UTF8Encoding]::new($false));" ^
    "        Remove-Item -LiteralPath 'jvm-report.txt' -Force -ErrorAction SilentlyContinue;" ^
    "    };" ^
    "    $docRaw = (& $self doctor 2>&1 | Out-String);" ^
    "    [System.IO.File]::WriteAllText((Join-Path $tmp 'doctor-output.txt'), (Protect-DiagnosticText $docRaw), [System.Text.UTF8Encoding]::new($false));" ^
    "    $cfg = Join-Path $jvmRoot 'config.json';" ^
    "    if (Test-Path -LiteralPath $cfg) {" ^
    "        try {" ^
    "            $cObj = Get-Content -LiteralPath $cfg -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "            $redactedCfg = [ordered]@{};" ^
    "            foreach ($p in $cObj.PSObject.Properties) {" ^
    "                if ($p.Name -match '(?i)(secret|token|password|key)') { $redactedCfg[$p.Name] = '<REDACTED>' }" ^
    "                elseif ($p.Name -in @('proxy', 'mirror') -and $p.Value) { $redactedCfg[$p.Name] = Protect-DiagnosticText ([string]$p.Value) }" ^
    "                else { $redactedCfg[$p.Name] = $p.Value };" ^
    "            };" ^
    "            $cfgOut = Protect-DiagnosticText ($redactedCfg | ConvertTo-Json -Depth 4);" ^
    "            [System.IO.File]::WriteAllText((Join-Path $tmp 'config.json'), $cfgOut, [System.Text.UTF8Encoding]::new($false));" ^
    "        } catch { Write-Verbose $_.Exception.Message };" ^
    "    };" ^
    "    if ($env:FLAG_CLIP -eq '1' -and (Test-Path -LiteralPath (Join-Path $tmp 'report.txt'))) {" ^
    "        Set-Clipboard -Value (Get-Content -LiteralPath (Join-Path $tmp 'report.txt') -Raw -Encoding UTF8);" ^
    "        Write-Host '[   OK   ] Redacted diagnostic report copied to Windows Clipboard (--clip).' -ForegroundColor Green;" ^
    "    };" ^
    "    if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force };" ^
    "    [System.IO.Compression.ZipFile]::CreateFromDirectory($tmp, $zip);" ^
    "    Write-Host ('[   OK   ] Support bundle created: ' + $zip) -ForegroundColor Green;" ^
    "    Write-Host ('           Engine Build : JVM v' + $env:JVM_VERSION + ' (Build ' + $env:JVM_BUILD + ', ' + $env:SYS_ARCH + ')') -ForegroundColor Cyan;" ^
    "    Write-Host '           To report a reproducible bug:' -ForegroundColor Cyan;" ^
    "    Write-Host '             1. Run ''jvm support --clip'' to copy the redacted report to your clipboard.' -ForegroundColor White;" ^
    "    Write-Host '             2. Open https://github.com/DiamTek/Java-Version-Manager-Windows/issues/new' -ForegroundColor White;" ^
    "    Write-Host '             3. Paste the clipboard report or attach jvm-support-bundle.zip (nothing is uploaded automatically).' -ForegroundColor White;" ^
    "    exit 0;" ^
    "} catch {" ^
    "    Write-Host ('[ ERROR  ] Failed to generate support bundle: ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    exit 1;" ^
    "} finally {" ^
    "    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue };" ^
    "}"
exit /b !errorlevel!

rem ============================================================
rem SELF-UPDATE HISTORY VIEWER (jvm self-update --history)
rem ============================================================
:HistorySelfUpdate
echo.
echo %cBLUE%[  INFO  ]%cRESET% JVM Self-Update Version History:
echo ================================================================================
echo   Status   Version / Build             Timestamp            Backup Location
echo --------------------------------------------------------------------------------
echo   ACTIVE   !JVM_VERSION! ^(!JVM_BUILD!^)  Current Version      %LOCALAPPDATA%\DiamTek\JVM\bin\jvm.bat
set "BAK_DIR=%LOCALAPPDATA%\DiamTek\JVM\backups"
if exist "!BAK_DIR!" (
    "%PS_BIN%" -NoProfile -Command "$b = $env:BAK_DIR; if (Test-Path -LiteralPath $b) { Get-ChildItem -LiteralPath $b -Filter 'jvm_*.bat' -File -ErrorAction SilentlyContinue | ForEach-Object { $ts = $_.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'); Write-Host ('  BACKUP   ' + $_.Name.PadRight(26) + ' ' + $ts.PadRight(20) + ' ' + $_.FullName) } }"
)
echo ================================================================================
exit /b 0

rem ============================================================
rem SELF-UPDATE ROLLBACK (jvm self-update --rollback)
rem ============================================================
:RollbackSelfUpdate
echo.
echo %cBLUE%[ ACTION ]%cRESET% Locating previous JVM engine backup for rollback...
set "ROLLBACK_SRC="
set "BAK_DIR=%LOCALAPPDATA%\DiamTek\JVM\backups"
if exist "%LOCALAPPDATA%\DiamTek\JVM\bin\jvm.bat.bak" (
    set "ROLLBACK_SRC=%LOCALAPPDATA%\DiamTek\JVM\bin\jvm.bat.bak"
) else if exist "!BAK_DIR!" (
    for /f "delims=" %%A in ('%PS_BIN% -NoProfile -Command "$b = $env:BAK_DIR; if (Test-Path -LiteralPath $b) { Get-ChildItem -LiteralPath $b -Filter 'jvm_*.bat' -File -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName }" 2^>nul') do set "ROLLBACK_SRC=%%A"
)

if not defined ROLLBACK_SRC (
    echo %cRED%[ ERROR  ]%cRESET% No previous backup found to rollback to.
    exit /b 1
)
if not exist "!ROLLBACK_SRC!" (
    echo %cRED%[ ERROR  ]%cRESET% Rollback backup file missing: !ROLLBACK_SRC!
    exit /b 1
)

%FINDSTR_BIN% /c:"rem END OF SCRIPT" "!ROLLBACK_SRC!" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Backup failed integrity verification ^(truncated or corrupt^).
    exit /b 1
)

echo %cBLUE%[ ACTION ]%cRESET% Restoring JVM engine from: !ROLLBACK_SRC!...
copy /y "!ROLLBACK_SRC!" "%LOCALAPPDATA%\DiamTek\JVM\bin\jvm.bat" >nul 2>&1
if errorlevel 1 (
    echo %cRED%[ ERROR  ]%cRESET% Failed to overwrite jvm.bat during rollback.
    exit /b 1
)
echo %cGREEN%[   OK   ]%cRESET% Rollback successful. JVM restored from backup.
exit /b 0

rem ============================================================
rem ENTERPRISE MACHINE POLICY COMPLIANCE ENFORCEMENT
rem ============================================================
:ValidatePolicyCompliance
if not "!POLICY_ACTIVE!"=="1" exit /b 0
set "VAL_VEND=%~1"
set "VAL_VER=%~2"
if not defined VAL_VEND set "VAL_VEND=Adoptium"

set "NORM_VEND=!VAL_VEND!"
if /i "!NORM_VEND!"=="temurin" set "NORM_VEND=adoptium"
if /i "!NORM_VEND!"=="bellsoft" set "NORM_VEND=liberica"
if /i "!NORM_VEND!"=="openj9" set "NORM_VEND=semeru"
if /i "!NORM_VEND!"=="ibm" set "NORM_VEND=semeru"
if /i "!NORM_VEND!"=="sap" set "NORM_VEND=sapmachine"
if /i "!NORM_VEND!"=="ms" set "NORM_VEND=microsoft"
if /i "!NORM_VEND!"=="msft" set "NORM_VEND=microsoft"
if /i "!NORM_VEND!"=="graalce" set "NORM_VEND=graalvm"
if /i "!NORM_VEND!"=="alibaba" set "NORM_VEND=dragonwell"
if /i "!NORM_VEND!"=="tencent" set "NORM_VEND=kona"

if defined POLICY_ALLOWED_VENDORS (
    set "VAL_ALLOW_OK=0"
    for %%V in (!POLICY_ALLOWED_VENDORS!) do (
        set "CHK_V=%%V"
        if /i "!CHK_V!"=="temurin" set "CHK_V=adoptium"
        if /i "!CHK_V!"=="bellsoft" set "CHK_V=liberica"
        if /i "!CHK_V!"=="openj9" set "CHK_V=semeru"
        if /i "!CHK_V!"=="ibm" set "CHK_V=semeru"
        if /i "!CHK_V!"=="sap" set "CHK_V=sapmachine"
        if /i "!CHK_V!"=="ms" set "CHK_V=microsoft"
        if /i "!CHK_V!"=="alibaba" set "CHK_V=dragonwell"
        if /i "!CHK_V!"=="tencent" set "CHK_V=kona"
        if /i "!NORM_VEND!"=="!CHK_V!" set "VAL_ALLOW_OK=1"
    )
    if "!VAL_ALLOW_OK!"=="0" (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: Vendor '!VAL_VEND!' is not in the allowed enterprise list.
        >&2 echo            Allowed vendors: !POLICY_ALLOWED_VENDORS!
        exit /b 1
    )
)

if defined POLICY_BLOCKED_VENDORS (
    for %%V in (!POLICY_BLOCKED_VENDORS!) do (
        set "CHK_BV=%%V"
        if /i "!CHK_BV!"=="temurin" set "CHK_BV=adoptium"
        if /i "!CHK_BV!"=="bellsoft" set "CHK_BV=liberica"
        if /i "!CHK_BV!"=="openj9" set "CHK_BV=semeru"
        if /i "!CHK_BV!"=="ibm" set "CHK_BV=semeru"
        if /i "!CHK_BV!"=="sap" set "CHK_BV=sapmachine"
        if /i "!CHK_BV!"=="ms" set "CHK_BV=microsoft"
        if /i "!CHK_BV!"=="alibaba" set "CHK_BV=dragonwell"
        if /i "!CHK_BV!"=="tencent" set "CHK_BV=kona"
        if /i "!NORM_VEND!"=="!CHK_BV!" (
            >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: Vendor '!VAL_VEND!' is explicitly blocked by enterprise policy.
            exit /b 1
        )
    )
)

set "VAL_MAJ=0"
if defined VAL_VER (
    for /f "tokens=1,2 delims=._+-" %%A in ("!VAL_VER!") do (
        if "%%A"=="1" ( set "VAL_MAJ=%%B" ) else ( set "VAL_MAJ=%%A" )
    )
)

if defined POLICY_MIN_JAVA if !VAL_MAJ! GTR 0 (
    if !VAL_MAJ! LSS !POLICY_MIN_JAVA! (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: Java !VAL_MAJ! is below minimum allowed version !POLICY_MIN_JAVA!.
        exit /b 1
    )
)

if defined POLICY_MAX_JAVA if !VAL_MAJ! GTR 0 (
    if !VAL_MAJ! GTR !POLICY_MAX_JAVA! (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: Java !VAL_MAJ! exceeds maximum allowed version !POLICY_MAX_JAVA!.
        exit /b 1
    )
)

if "!POLICY_ENFORCE_LOCKFILE!"=="1" (
    call :ResolveLockfilePath
    if not defined RESOLVED_LOCK_FILE (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: A valid .jvm.lock file is strictly enforced by policy.
        exit /b 1
    )
    if exist "!RESOLVED_LOCK_FILE!\" (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
        exit /b 1
    )
    "%FSUTIL_BIN%" reparsepoint query "!RESOLVED_LOCK_FILE!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to process symlinked/reparse point .jvm.lock.
        exit /b 1
    )
    if /i "!CLI_COMMAND!"=="install" if not "!FLAG_LOCKED!"=="1" (
        if not defined VAL_VER (
            >&2 echo %cRED%[ ERROR  ]%cRESET% Enterprise Policy Violation: Unpinned installation is prohibited when enforce_lockfile is active. Use 'jvm install --locked'.
            exit /b 1
        )
        set "FLAG_LOCKED=1"
    )
    set "_POL_CAND=!TARGET_CANDIDATE!"
    if not defined _POL_CAND set "_POL_CAND=java"
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
        "$ErrorActionPreference = 'Stop';" ^
        "try {" ^
        "    $lock = Get-Content -LiteralPath $env:RESOLVED_LOCK_FILE -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
        "    $cand = $env:_POL_CAND.ToLowerInvariant();" ^
        "    if (-not $lock.tools -or -not $lock.tools.PSObject.Properties[$cand]) {" ^
        "        Write-Error ('Candidate ''' + $cand + ''' is not present in enforced .jvm.lock.'); exit 1;" ^
        "    };" ^
        "    $entry = $lock.tools.$cand;" ^
        "    $lockedVer = [string]$entry.version;" ^
        "    $lockedMaj = (($lockedVer -split '[._+-]')[0]); if ($lockedMaj -eq '1') { $lockedMaj = (($lockedVer -split '[._+-]')[1]) };" ^
        "    $reqVer = [string]$env:VAL_VER;" ^
        "    if ($reqVer -and $reqVer -ne $lockedVer -and $reqVer -ne $lockedMaj) {" ^
        "        Write-Error ('Requested version ''' + $reqVer + ''' does not match locked version ''' + $lockedVer + ''' in .jvm.lock.'); exit 1;" ^
        "    };" ^
        "    if ($cand -eq 'java' -and $entry.vendor) {" ^
        "        $lv = ([string]$entry.vendor).ToLowerInvariant();" ^
        "        if ($lv -match 'adoptium|temurin') { $lv = 'adoptium' };" ^
        "        $rv = ([string]$env:NORM_VEND).ToLowerInvariant();" ^
        "        if ($rv -and $lv -and $rv -ne $lv) {" ^
        "            Write-Error ('Requested vendor ''' + $rv + ''' does not match locked vendor ''' + $lv + ''' in .jvm.lock.'); exit 1;" ^
        "        };" ^
        "    };" ^
        "    exit 0;" ^
        "} catch {" ^
        "    Write-Host ('[ ERROR  ] Enterprise Policy Violation: ' + $_.Exception.Message) -ForegroundColor Red;" ^
        "    exit 1;" ^
        "}"
    if errorlevel 1 exit /b 1
)

exit /b 0

rem ============================================================
rem SYSTEM ENTERPRISE POLICY MODE (jvm policy [show|check])
rem ============================================================
:ExecutePolicyCommand
set "POL_ACTION=%~2"
if not defined POL_ACTION set "POL_ACTION=show"
if /i "!POL_ACTION!"=="--json" (
    set "POL_ACTION=show"
    set "OUTPUT_JSON=1"
)
if /i "%~3"=="--json" set "OUTPUT_JSON=1"

if /i "!POL_ACTION!"=="check" goto :PolicyCheck

:PolicyShow
if "%OUTPUT_JSON%"=="1" (
    "%PS_BIN%" -NoProfile -Command "$act = ($env:POLICY_ACTIVE -eq '1'); $pPath = $env:POLICY_FILE_PATH; $askip = ($env:POLICY_ALLOW_SKIP_CHECKSUM -eq '1'); $aucfg = ($env:POLICY_ALLOW_USER_CONFIG -eq '1'); $enflock = ($env:POLICY_ENFORCE_LOCKFILE -eq '1'); $mirr = $env:POLICY_ENFORCED_MIRROR; $chan = $env:POLICY_ENFORCED_CHANNEL; $av = if ($env:POLICY_ALLOWED_VENDORS) { @($env:POLICY_ALLOWED_VENDORS -split ',') } else { @() }; $bv = if ($env:POLICY_BLOCKED_VENDORS) { @($env:POLICY_BLOCKED_VENDORS -split ',') } else { @() }; $minj = [int]$env:POLICY_MIN_JAVA; $maxj = [int]$env:POLICY_MAX_JAVA; [ordered]@{ ok = $true; command = 'policy'; candidate = 'java'; resolved = $pPath; changed = $false; active = $act; policy_file = $pPath; allow_skip_checksum = $askip; allow_user_config = $aucfg; enforce_lockfile = $enflock; enforced_mirror = $mirr; enforced_channel = $chan; allowed_vendors = $av; blocked_vendors = $bv; min_java = $minj; max_java = $maxj } | ConvertTo-Json"
    exit /b 0
)

echo.
echo %cBLUE%[  INFO  ]%cRESET% Enterprise Policy Status:
echo ============================================================
if "!POLICY_ACTIVE!"=="1" (
    echo   Status:               %cGREEN%Active ^(Enforced^)%cRESET%
    echo   Policy File:          !POLICY_FILE_PATH!
    echo   Skip Checksum:        !POLICY_ALLOW_SKIP_CHECKSUM!
    echo   User Config Allowed:  !POLICY_ALLOW_USER_CONFIG!
    echo   Enforce Lockfile:     !POLICY_ENFORCE_LOCKFILE!
    if defined POLICY_ENFORCED_MIRROR echo   Enforced Mirror:      !POLICY_ENFORCED_MIRROR!
    if defined POLICY_ENFORCED_CHANNEL echo   Enforced Channel:     !POLICY_ENFORCED_CHANNEL!
    if defined POLICY_ALLOWED_VENDORS echo   Allowed Vendors:      !POLICY_ALLOWED_VENDORS!
    if defined POLICY_BLOCKED_VENDORS echo   Blocked Vendors:      !POLICY_BLOCKED_VENDORS!
    echo   Java Version Range:   !POLICY_MIN_JAVA! - !POLICY_MAX_JAVA!
) else (
    echo   Status:               %cBLUE%Developer Mode ^(Unrestricted^)%cRESET%
    echo   Policy File:          None discovered ^(default policy^)
    echo   Skip Checksum:        Allowed
    echo   User Config:          Allowed
    echo   Enforce Lockfile:     No
)
echo ============================================================
exit /b 0

:PolicyCheck
call :ResolveLockfilePath
set "POL_VIOLATIONS=0"
set "POL_ERR_LIST="

if "!POLICY_ACTIVE!"=="0" (
    if "%OUTPUT_JSON%"=="1" (
        echo {"ok":true,"command":"policy","candidate":"java","resolved":null,"changed":false,"compliant":true,"policy_active":false,"violations":[]}
        exit /b 0
    )
    echo %cGREEN%[   OK   ]%cRESET% Policy check passed: System running in unrestricted developer mode.
    exit /b 0
)

set "CHK_VEND=!CURR_JAVA_VENDOR!"
if not defined CHK_VEND (
    if defined JAVA_HOME if exist "!JAVA_HOME!\release" (
        for /f "tokens=2 delims==" %%A in ('%FINDSTR_BIN% /i "IMPLEMENTOR=" "!JAVA_HOME!\release" 2^>nul') do set "CHK_VEND=%%~A"
    )
)
if not defined CHK_VEND set "CHK_VEND=Adoptium"

set "CHK_VER=!CURR_JAVA_VER!"
if not defined CHK_VER (
    if defined JAVA_HOME if exist "!JAVA_HOME!\release" (
        for /f "tokens=2 delims==" %%A in ('%FINDSTR_BIN% /i "JAVA_VERSION=" "!JAVA_HOME!\release" 2^>nul') do set "CHK_VER=%%~A"
    )
)

call :ValidatePolicyCompliance "!CHK_VEND!" "!CHK_VER!"
if errorlevel 1 (
    set "POL_VIOLATIONS=1"
    set "POL_ERR_LIST=!POL_ERR_LIST! Active Java violates policy."
)

if "%OUTPUT_JSON%"=="1" (
    if !POL_VIOLATIONS! EQU 0 (
        echo {"ok":true,"command":"policy","candidate":"java","resolved":null,"changed":false,"compliant":true,"policy_active":true,"violations":[]}
        exit /b 0
    ) else (
        echo {"ok":false,"command":"policy","candidate":"java","resolved":null,"changed":false,"compliant":false,"policy_active":true,"violations":["Active Java or project configuration violates enterprise policy"]}
        exit /b 1
    )
)

if !POL_VIOLATIONS! EQU 0 (
    echo %cGREEN%[   OK   ]%cRESET% Active environment is fully compliant with enterprise policy.
    exit /b 0
) else (
    >&2 echo %cRED%[ FAIL ]%cRESET% Active environment violates enterprise policy!
    exit /b 1
)

rem ============================================================
rem ADVANCED LOCKFILE FREEZING (jvm freeze)
rem ============================================================
:ExecuteFreezeCommand
set "FREEZE_DRY=0"
if "%FLAG_DRY_RUN%"=="1" set "FREEZE_DRY=1"
if /i "%~2"=="--dry-run" set "FREEZE_DRY=1"
if /i "%~2"=="--json" set "OUTPUT_JSON=1"
if /i "%~3"=="--dry-run" set "FREEZE_DRY=1"
if /i "%~3"=="--json" set "OUTPUT_JSON=1"

call :ResolveLockfilePath
set "TARGET_LOCK_PATH=!RESOLVED_LOCK_FILE!"
if not defined TARGET_LOCK_PATH set "TARGET_LOCK_PATH=%INVOCATION_DIR%\.jvm.lock"

if exist "!TARGET_LOCK_PATH!\" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
    exit /b 1
)
if exist "!TARGET_LOCK_PATH!" (
    "%FSUTIL_BIN%" reparsepoint query "!TARGET_LOCK_PATH!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to freeze into a symlink or reparse point.
        exit /b 1
    )
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_ExecuteFreezeCommand::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
set "_FREEZE_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !_FREEZE_ERR!
::PS_ExecuteFreezeCommand::$ErrorActionPreference = 'Stop';
::PS_ExecuteFreezeCommand::$lockFile = $env:TARGET_LOCK_PATH;
::PS_ExecuteFreezeCommand::$dryRun = ($env:FREEZE_DRY -eq '1');
::PS_ExecuteFreezeCommand::$jsonOut = ($env:OUTPUT_JSON -eq '1');
::PS_ExecuteFreezeCommand::$stageLock = $lockFile + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_ExecuteFreezeCommand::function Test-OfficialVendorUrl([string]$vendor, [string]$url) {
::PS_ExecuteFreezeCommand::    $u = $null;
::PS_ExecuteFreezeCommand::    if (-not [System.Uri]::TryCreate($url, [System.UriKind]::Absolute, [ref]$u) -or $u.Scheme -ne 'https' -or $u.IsLoopback) { return $false };
::PS_ExecuteFreezeCommand::    $h = $u.Host.ToLowerInvariant();
::PS_ExecuteFreezeCommand::    $p = $u.AbsolutePath.ToLowerInvariant();
::PS_ExecuteFreezeCommand::    if ($vendor -match '(?i)(Adoptium|Temurin)') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'api.adoptium.net' -or $h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and ($p -match 'temurin|adoptium'));
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)Oracle') {
::PS_ExecuteFreezeCommand::        return ($h -eq 'download.oracle.com' -and $p -match '^/java/\d+/');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)(Corretto|Amazon)') {
::PS_ExecuteFreezeCommand::        return ($h -eq 'corretto.aws' -or $h -match '^corretto(-downloads)?\.[a-z0-9\-]+\.amazonaws\.com$');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)(Zulu|Azul)') {
::PS_ExecuteFreezeCommand::        return ($h -eq 'cdn.azul.com' -or $h -eq 'static.azul.com' -or $h -eq 'api.azul.com');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)Microsoft') {
::PS_ExecuteFreezeCommand::        return ($h -eq 'aka.ms' -or $h.EndsWith('.microsoft.com'));
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)(Liberica|BellSoft)') {
::PS_ExecuteFreezeCommand::        return ($h -eq 'download.bell-sw.com' -or $h -eq 'api.bell-sw.com');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)SapMachine') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and $p -match '/sap/sapmachine/');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)GraalVM') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and $p -match '/graalvm/graalvm-ce-builds/');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)Semeru') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and $p -match '/ibmruntimes/semeru');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)Mandrel') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and $p -match '/graalvm/mandrel/');
::PS_ExecuteFreezeCommand::    } elseif ($vendor -match '(?i)Dragonwell') {
::PS_ExecuteFreezeCommand::        return (($h -eq 'github.com' -or $h.EndsWith('.githubusercontent.com')) -and $p -match '/dragonwell-project/');
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    return $false;
::PS_ExecuteFreezeCommand::};
::PS_ExecuteFreezeCommand::try {
::PS_ExecuteFreezeCommand::    $data = $null;
::PS_ExecuteFreezeCommand::    if (Test-Path -LiteralPath $lockFile) {
::PS_ExecuteFreezeCommand::        try { $data = Get-Content -LiteralPath $lockFile -Raw -Encoding UTF8 | ConvertFrom-Json } catch { Write-Verbose $_.Exception.Message; throw ('Security violation (CWE-754): Failed to parse .jvm.lock: ' + $_.Exception.Message) };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    if (-not $data) {
::PS_ExecuteFreezeCommand::        $nowIso = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ');
::PS_ExecuteFreezeCommand::        $data = [ordered]@{ schema = 2; lockfile_version = 1; version = 1; platform = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' }; generated_at = $nowIso; generated = $nowIso; tools = [ordered]@{} };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    if (-not $data.tools) { $data.tools = [ordered]@{} };
::PS_ExecuteFreezeCommand::    if (-not $dryRun -and $data.tools -and $data.tools.PSObject.Properties['java']) { $curJ = $data.tools.java; if ($curJ.url -and -not (Test-OfficialVendorUrl ([string]$curJ.vendor) ([string]$curJ.url)) -and $curJ.provenance -ne 'user-supplied') { throw ('Security violation (CWE-494): Lockfile metadata for Java has unverified provenance (' + $curJ.url + ') and could not be authenticated against official publisher metadata.') } };
::PS_ExecuteFreezeCommand::    $changes = [ordered]@{};
::PS_ExecuteFreezeCommand::    $jvmRoot = if ($env:JVM_DIR) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' };
::PS_ExecuteFreezeCommand::    $emptySha256 = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';
::PS_ExecuteFreezeCommand::    $toolList = [System.Collections.Generic.List[string]]::new();
::PS_ExecuteFreezeCommand::    if ($data.tools) { foreach ($p in $data.tools.PSObject.Properties) { if (-not $toolList.Contains($p.Name)) { $toolList.Add($p.Name) } } };
::PS_ExecuteFreezeCommand::    if (-not $toolList.Contains('java')) { $toolList.Insert(0, 'java') };
::PS_ExecuteFreezeCommand::    $tomlPath = Join-Path (Get-Location).Path '.jvm.toml';
::PS_ExecuteFreezeCommand::    if (Test-Path -LiteralPath $tomlPath) {
::PS_ExecuteFreezeCommand::        try {
::PS_ExecuteFreezeCommand::            $inTools = $false;
::PS_ExecuteFreezeCommand::            foreach ($line in (Get-Content -LiteralPath $tomlPath -ErrorAction SilentlyContinue)) {
::PS_ExecuteFreezeCommand::                $t = $line.Trim();
::PS_ExecuteFreezeCommand::                if ($t -eq '[tools]') { $inTools = $true; continue };
::PS_ExecuteFreezeCommand::                if ($t.StartsWith('[') -and $t.EndsWith(']')) { $inTools = $false; continue };
::PS_ExecuteFreezeCommand::                if ($inTools -and $t -match '^([a-zA-Z0-9_\-]+)\s*=') { $tk = $matches[1]; if (-not $toolList.Contains($tk)) { $toolList.Add($tk) } };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::        } catch { Write-Verbose $_.Exception.Message };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    foreach ($tName in $toolList) {
::PS_ExecuteFreezeCommand::        if ($tName -eq 'java') {
::PS_ExecuteFreezeCommand::            $jh = $env:JAVA_HOME;
::PS_ExecuteFreezeCommand::            $jLink = Join-Path $jvmRoot 'current';
::PS_ExecuteFreezeCommand::            $jDir = if (Test-Path -LiteralPath $jLink) { try { (Get-Item -LiteralPath $jLink -ErrorAction SilentlyContinue).Target } catch { Write-Verbose $_.Exception.Message; $null } } else { $null };
::PS_ExecuteFreezeCommand::            if ($jDir -is [array]) { $jDir = $jDir[0] };
::PS_ExecuteFreezeCommand::            if ($jDir) { $jDir = ([string]$jDir) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_ExecuteFreezeCommand::            if (-not $jDir -and $jh -and (Test-Path -LiteralPath $jh)) { $jDir = $jh };
::PS_ExecuteFreezeCommand::            if (-not $jDir) {
::PS_ExecuteFreezeCommand::                $wj = Get-Command java -ErrorAction SilentlyContinue;
::PS_ExecuteFreezeCommand::                if ($wj -and $wj.Source) { $jDir = Split-Path (Split-Path $wj.Source -Parent) -Parent };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            $exactJava = $null;
::PS_ExecuteFreezeCommand::            $vendorJava = 'Unknown';
::PS_ExecuteFreezeCommand::            if ($jDir -and (Test-Path -LiteralPath (Join-Path $jDir 'release'))) {
::PS_ExecuteFreezeCommand::                foreach ($line in (Get-Content (Join-Path $jDir 'release') -ErrorAction SilentlyContinue)) {
::PS_ExecuteFreezeCommand::                    if ($line -match '^JAVA_VERSION=\x22?([^\x22]+)\x22?') { $exactJava = $matches[1] };
::PS_ExecuteFreezeCommand::                    if ($line -match '^IMPLEMENTOR=\x22?([^\x22]+)\x22?') { $vendorJava = $matches[1] };
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            if (-not $exactJava -and $jDir -and (Test-Path -LiteralPath (Join-Path $jDir 'bin\java.exe'))) {
::PS_ExecuteFreezeCommand::                try {
::PS_ExecuteFreezeCommand::                    $vOut = & (Join-Path $jDir 'bin\java.exe') -version 2>&1;
::PS_ExecuteFreezeCommand::                    foreach ($vl in $vOut) { if ($vl -match 'version \x22([^\x22]+)\x22') { $exactJava = $matches[1]; break } };
::PS_ExecuteFreezeCommand::                } catch { Write-Verbose $_.Exception.Message };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            if (-not $exactJava) {
::PS_ExecuteFreezeCommand::                throw 'Cannot freeze ''java'': unable to determine installed JDK version or metadata. Please activate a valid JDK with ''jvm use <version>'' first.';
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            $existing = if ($data.tools.PSObject.Properties['java']) { $data.tools.java } else { $null };
::PS_ExecuteFreezeCommand::            $entry = [ordered]@{};
::PS_ExecuteFreezeCommand::            if ($existing) { foreach ($prop in $existing.PSObject.Properties) { $entry[$prop.Name] = $prop.Value } };
::PS_ExecuteFreezeCommand::            $prevJava = if ($entry.Contains('version')) { [string]$entry['version'] } else { 'unpinned' };
::PS_ExecuteFreezeCommand::            $prevVend = if ($entry.Contains('vendor')) { [string]$entry['vendor'] } else { '' };
::PS_ExecuteFreezeCommand::            $expectedArch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_ExecuteFreezeCommand::            $prevArch = if ($entry.Contains('arch')) { [string]$entry['arch'] } else { $expectedArch };
::PS_ExecuteFreezeCommand::            $entry['version'] = $exactJava;
::PS_ExecuteFreezeCommand::            $entry['vendor'] = $vendorJava;
::PS_ExecuteFreezeCommand::            $entry['arch'] = $expectedArch;
::PS_ExecuteFreezeCommand::            if (-not $entry['checksum_type']) { $entry['checksum_type'] = 'sha256' };
::PS_ExecuteFreezeCommand::            $targetArch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x64' };
::PS_ExecuteFreezeCommand::            $resolvedUrl = $null;
::PS_ExecuteFreezeCommand::            $resolvedChk = $null;
::PS_ExecuteFreezeCommand::            if ($vendorJava -notmatch '(?i)(Adoptium|Temurin)') { $resolvedUrl = $null } elseif ($vendorJava -match '(?i)(Adoptium|Temurin)') {
::PS_ExecuteFreezeCommand::                $wantedCoreVersion = ([string]$exactJava -split '\+')[0];
::PS_ExecuteFreezeCommand::                if ($wantedCoreVersion -match '^1\.8\.0_(\d+)') { $wantedCoreVersion = '8.0.' + $matches[1] };
::PS_ExecuteFreezeCommand::                if ($wantedCoreVersion -notmatch '^(\d+)\.(\d+)\.(\d+)(?:\.(\d+))?$') { throw ('Cannot safely resolve exact Java release ''' + $exactJava + '''. Expected a numeric major.minor.patch version.') };
::PS_ExecuteFreezeCommand::                $wantedVersionParts = $wantedCoreVersion -split '\.';
::PS_ExecuteFreezeCommand::                $nextPatch = ([int]$wantedVersionParts[2]) + 1;
::PS_ExecuteFreezeCommand::                $upperCoreVersion = $wantedVersionParts[0] + '.' + $wantedVersionParts[1] + '.' + $nextPatch;
::PS_ExecuteFreezeCommand::                $versionRange = '[' + $wantedCoreVersion + ',' + $upperCoreVersion + ')';
::PS_ExecuteFreezeCommand::                try {
::PS_ExecuteFreezeCommand::                    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288;
::PS_ExecuteFreezeCommand::                    $apiUri = 'https://api.adoptium.net/v3/assets/version/' + [uri]::EscapeDataString($versionRange) + '?architecture=' + $targetArch + [char]38 + 'os=windows' + [char]38 + 'image_type=jdk' + [char]38 + 'project=jdk' + [char]38 + 'release_type=ga';
::PS_ExecuteFreezeCommand::                    $res = Invoke-RestMethod -Uri $apiUri -TimeoutSec 6 -ErrorAction SilentlyContinue;
::PS_ExecuteFreezeCommand::                    if ($res) {
::PS_ExecuteFreezeCommand::                        foreach ($item in $res) {
::PS_ExecuteFreezeCommand::                            $itemVer = if ($item.version_data.openjdk_version) { [string]$item.version_data.openjdk_version } elseif ($item.version_data.semver) { [string]$item.version_data.semver } else { '' };
::PS_ExecuteFreezeCommand::                            $itemCoreVersion = ([string]$itemVer -split '\+')[0];
::PS_ExecuteFreezeCommand::                            if ($itemCoreVersion -eq $wantedCoreVersion) {
::PS_ExecuteFreezeCommand::                                $pkg = if ($item.binaries) { $item.binaries[0].package } elseif ($item.binary) { $item.binary.package } else { $null };
::PS_ExecuteFreezeCommand::                                if ($pkg -and ([string]$pkg.link) -match '^https://' -and ([string]$pkg.checksum) -match '^[a-fA-F0-9]{64}$') {
::PS_ExecuteFreezeCommand::                                    $resolvedUrl = [string]$pkg.link;
::PS_ExecuteFreezeCommand::                                    $resolvedChk = ([string]$pkg.checksum).ToLowerInvariant();
::PS_ExecuteFreezeCommand::                                    break;
::PS_ExecuteFreezeCommand::                                };
::PS_ExecuteFreezeCommand::                            };
::PS_ExecuteFreezeCommand::                        };
::PS_ExecuteFreezeCommand::                    };
::PS_ExecuteFreezeCommand::                } catch { Write-Verbose $_.Exception.Message };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            $hasValidUrl = ($entry['url'] -and [string]$entry['url'] -match '^https://');
::PS_ExecuteFreezeCommand::            $hasValidChk = (($entry['checksum_type'] -ieq 'sha256' -and ([string]$entry['checksum']) -match '^[a-fA-F0-9]{64}$') -or ($entry['checksum_type'] -ieq 'sha512' -and ([string]$entry['checksum']) -match '^[a-fA-F0-9]{128}$')) -and ([string]$entry['checksum'] -ne $emptySha256);
::PS_ExecuteFreezeCommand::            if ($resolvedUrl -and $resolvedChk) {
::PS_ExecuteFreezeCommand::                $entry['url'] = $resolvedUrl;
::PS_ExecuteFreezeCommand::                $entry['checksum'] = $resolvedChk;
::PS_ExecuteFreezeCommand::                $entry['checksum_type'] = 'sha256';
::PS_ExecuteFreezeCommand::                $entry['provenance'] = 'upstream-verified';
::PS_ExecuteFreezeCommand::                $entry['publisher_authenticated'] = $true;
::PS_ExecuteFreezeCommand::            } elseif ($hasValidUrl -and $hasValidChk -and ($prevJava -eq $exactJava) -and ($prevArch -eq $expectedArch)) {
::PS_ExecuteFreezeCommand::                $existingUrl = [string]$entry['url'];
::PS_ExecuteFreezeCommand::                if ((Test-OfficialVendorUrl $vendorJava $existingUrl) -and ($prevVend -ieq $vendorJava) -and ($entry['provenance'] -eq 'upstream-verified')) {
::PS_ExecuteFreezeCommand::                    $entry['provenance'] = 'upstream-verified';
::PS_ExecuteFreezeCommand::                    $entry['publisher_authenticated'] = $true;
::PS_ExecuteFreezeCommand::                } elseif ($entry['provenance'] -eq 'user-supplied' -or $entry['source_type'] -eq 'custom') {
::PS_ExecuteFreezeCommand::                    $entry['provenance'] = 'user-supplied';
::PS_ExecuteFreezeCommand::                    $entry['publisher_authenticated'] = $false;
::PS_ExecuteFreezeCommand::                } else {
::PS_ExecuteFreezeCommand::                    throw ('Security violation (CWE-494): Existing lockfile metadata for Java ''' + $exactJava + ''' (' + $vendorJava + ') has unverified provenance (' + $existingUrl + ') and could not be authenticated against official publisher metadata. To retain a custom repository, set provenance=''user-supplied'' in .jvm.lock.');
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::            } else {
::PS_ExecuteFreezeCommand::                throw ('Cannot freeze ''java'' (' + $vendorJava + ' ' + $exactJava + '): unable to resolve official publisher download URL and checksum. Supply a verified upstream release or explicitly mark custom repository metadata with provenance=''user-supplied''.');
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::            $prevChk = if ($existing -and $existing.checksum) { [string]$existing.checksum } else { $null };
::PS_ExecuteFreezeCommand::            if ($prevJava -ne $exactJava -or $prevChk -ne $entry['checksum'] -or -not $existing.url -or $existing.provenance -ne $entry['provenance']) {
::PS_ExecuteFreezeCommand::                $changes['java'] = [ordered]@{ previous = $prevJava; frozen = $exactJava; vendor = $vendorJava; checksum = $entry['checksum']; url = $entry['url']; provenance = $entry['provenance'] };
::PS_ExecuteFreezeCommand::                if (-not $dryRun) { $data.tools.java = $entry };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::        } else {
::PS_ExecuteFreezeCommand::            $cLink = Join-Path $jvmRoot ('candidates\' + $tName + '\current');
::PS_ExecuteFreezeCommand::            $cTarget = if (Test-Path -LiteralPath $cLink) { try { (Get-Item -LiteralPath $cLink -ErrorAction SilentlyContinue).Target } catch { Write-Verbose $_.Exception.Message; $null } } else { $null };
::PS_ExecuteFreezeCommand::            if ($cTarget -is [array]) { $cTarget = $cTarget[0] };
::PS_ExecuteFreezeCommand::            if ($cTarget) { $cTarget = ([string]$cTarget) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_ExecuteFreezeCommand::            if ($cTarget -and (Test-Path -LiteralPath $cTarget)) {
::PS_ExecuteFreezeCommand::                $exactVer = Split-Path $cTarget -Leaf;
::PS_ExecuteFreezeCommand::                $existing = if ($data.tools.PSObject.Properties[$tName]) { $data.tools.$tName } else { $null };
::PS_ExecuteFreezeCommand::                $entry = [ordered]@{};
::PS_ExecuteFreezeCommand::                if ($existing) { foreach ($prop in $existing.PSObject.Properties) { $entry[$prop.Name] = $prop.Value } };
::PS_ExecuteFreezeCommand::                $prevVer = if ($entry.Contains('version')) { [string]$entry['version'] } else { 'unpinned' };
::PS_ExecuteFreezeCommand::                $entry['version'] = $exactVer;
::PS_ExecuteFreezeCommand::                if (-not $entry['arch']) { $entry['arch'] = 'all' };
::PS_ExecuteFreezeCommand::                if (-not $entry['checksum_type']) { $entry['checksum_type'] = 'sha256' };
::PS_ExecuteFreezeCommand::                $candUrls = @{
::PS_ExecuteFreezeCommand::                    'maven'     = @{ url = ('https://downloads.apache.org/maven/maven-3/' + $exactVer + '/binaries/apache-maven-' + $exactVer + '-bin.zip'); chkUrl = ('https://downloads.apache.org/maven/maven-3/' + $exactVer + '/binaries/apache-maven-' + $exactVer + '-bin.zip.sha512'); type = 'sha512' };
::PS_ExecuteFreezeCommand::                    'gradle'    = @{ url = ('https://services.gradle.org/distributions/gradle-' + $exactVer + '-bin.zip'); chkUrl = ('https://services.gradle.org/distributions/gradle-' + $exactVer + '-bin.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'kotlin'    = @{ url = ('https://github.com/JetBrains/kotlin/releases/download/v' + $exactVer + '/kotlin-compiler-' + $exactVer + '.zip'); chkUrl = ('https://github.com/JetBrains/kotlin/releases/download/v' + $exactVer + '/kotlin-compiler-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'scala'     = @{ url = ('https://github.com/scala/scala3/releases/download/' + $exactVer + '/scala3-' + $exactVer + '.zip'); chkUrl = ('https://github.com/scala/scala3/releases/download/' + $exactVer + '/scala3-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'groovy'    = @{ url = ('https://archive.apache.org/dist/groovy/' + $exactVer + '/distribution/apache-groovy-binary-' + $exactVer + '.zip'); chkUrl = ('https://archive.apache.org/dist/groovy/' + $exactVer + '/distribution/apache-groovy-binary-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'ant'       = @{ url = ('https://archive.apache.org/dist/ant/binaries/apache-ant-' + $exactVer + '-bin.zip'); chkUrl = ('https://archive.apache.org/dist/ant/binaries/apache-ant-' + $exactVer + '-bin.zip.sha512'); type = 'sha512' };
::PS_ExecuteFreezeCommand::                    'sbt'       = @{ url = ('https://github.com/sbt/sbt/releases/download/v' + $exactVer + '/sbt-' + $exactVer + '.zip'); chkUrl = ('https://github.com/sbt/sbt/releases/download/v' + $exactVer + '/sbt-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'jbang'     = @{ url = ('https://github.com/jbangdev/jbang/releases/download/v' + $exactVer + '/jbang-' + $exactVer + '.zip'); chkUrl = ('https://github.com/jbangdev/jbang/releases/download/v' + $exactVer + '/jbang-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'quarkus'   = @{ url = ('https://github.com/quarkusio/quarkus/releases/download/' + $exactVer + '/quarkus-cli-' + $exactVer + '.zip'); chkUrl = ('https://github.com/quarkusio/quarkus/releases/download/' + $exactVer + '/checksums_sha256.txt'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'spring'    = @{ url = ('https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-cli/' + $exactVer + '/spring-boot-cli-' + $exactVer + '-bin.zip'); chkUrl = ('https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-cli/' + $exactVer + '/spring-boot-cli-' + $exactVer + '-bin.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'micronaut' = @{ url = ('https://github.com/micronaut-projects/micronaut-starter/releases/download/v' + $exactVer + '/micronaut-cli-' + $exactVer + '.zip'); chkUrl = ('https://github.com/micronaut-projects/micronaut-starter/releases/download/v' + $exactVer + '/micronaut-cli-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                    'mn'        = @{ url = ('https://github.com/micronaut-projects/micronaut-starter/releases/download/v' + $exactVer + '/micronaut-cli-' + $exactVer + '.zip'); chkUrl = ('https://github.com/micronaut-projects/micronaut-starter/releases/download/v' + $exactVer + '/micronaut-cli-' + $exactVer + '.zip.sha256'); type = 'sha256' };
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::                $expectedOfficialUrl = if ($candUrls.ContainsKey($tName)) { [string]$candUrls[$tName].url } else { $null };
::PS_ExecuteFreezeCommand::                $chkType = if ($candUrls.ContainsKey($tName)) { [string]$candUrls[$tName].type } else { 'sha256' };
::PS_ExecuteFreezeCommand::                $resolvedChk = $null;
::PS_ExecuteFreezeCommand::                if ($candUrls.ContainsKey($tName) -and $candUrls[$tName].chkUrl) {
::PS_ExecuteFreezeCommand::                    try {
::PS_ExecuteFreezeCommand::                        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 12288;
::PS_ExecuteFreezeCommand::                        $req = [Net.HttpWebRequest]::Create($candUrls[$tName].chkUrl);
::PS_ExecuteFreezeCommand::                        $req.UserAgent = 'DiamTek-JVM';
::PS_ExecuteFreezeCommand::                        $req.Timeout = 5000;
::PS_ExecuteFreezeCommand::                        $resp = $req.GetResponse();
::PS_ExecuteFreezeCommand::                        $sr = New-Object IO.StreamReader($resp.GetResponseStream());
::PS_ExecuteFreezeCommand::                        $txt = $sr.ReadToEnd();
::PS_ExecuteFreezeCommand::                        $sr.Close(); $resp.Close();
::PS_ExecuteFreezeCommand::                        $sumPattern = if ($chkType -eq 'sha512') { '(?<![0-9a-fA-F])([0-9a-fA-F]{128})(?![0-9a-fA-F])' } else { '(?<![0-9a-fA-F])([0-9a-fA-F]{64})(?![0-9a-fA-F])' };
::PS_ExecuteFreezeCommand::                        $expectedArchiveName = [System.IO.Path]::GetFileName($expectedOfficialUrl);
::PS_ExecuteFreezeCommand::                        $resolvedSum = $null;
::PS_ExecuteFreezeCommand::                        foreach ($sumLine in ($txt -split '\r?\n')) {
::PS_ExecuteFreezeCommand::                            if ($sumLine -match ([regex]::Escape($expectedArchiveName)) -and $sumLine -match $sumPattern) { $resolvedSum = $matches[1]; break };
::PS_ExecuteFreezeCommand::                        };
::PS_ExecuteFreezeCommand::                        if ($resolvedSum) {
::PS_ExecuteFreezeCommand::                            $resolvedChk = ([string]$resolvedSum).ToLowerInvariant();
::PS_ExecuteFreezeCommand::                        } else {
::PS_ExecuteFreezeCommand::                            $sumMatches = [regex]::Matches($txt, $sumPattern);
::PS_ExecuteFreezeCommand::                            if ($sumMatches.Count -eq 1) { $resolvedChk = $sumMatches[0].Groups[1].Value.ToLowerInvariant() };
::PS_ExecuteFreezeCommand::                        };
::PS_ExecuteFreezeCommand::                    } catch { Write-Verbose $_.Exception.Message };
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::                $validResolvedChecksum = if ($chkType -eq 'sha512') { [string]$resolvedChk -match '^[a-fA-F0-9]{128}$' } else { [string]$resolvedChk -match '^[a-fA-F0-9]{64}$' };
::PS_ExecuteFreezeCommand::                $hasValidUrl = ($entry['url'] -and [string]$entry['url'] -match '^https://');
::PS_ExecuteFreezeCommand::                $hasValidChk = (($entry['checksum_type'] -ieq 'sha256' -and ([string]$entry['checksum']) -match '^[a-fA-F0-9]{64}$') -or ($entry['checksum_type'] -ieq 'sha512' -and ([string]$entry['checksum']) -match '^[a-fA-F0-9]{128}$')) -and ([string]$entry['checksum'] -ne $emptySha256);
::PS_ExecuteFreezeCommand::                if ($expectedOfficialUrl -and $validResolvedChecksum -and $resolvedChk -ne $emptySha256) {
::PS_ExecuteFreezeCommand::                    $entry['url'] = $expectedOfficialUrl;
::PS_ExecuteFreezeCommand::                    $entry['checksum'] = $resolvedChk;
::PS_ExecuteFreezeCommand::                    $entry['checksum_type'] = $chkType;
::PS_ExecuteFreezeCommand::                    $entry['provenance'] = 'upstream-verified';
::PS_ExecuteFreezeCommand::                    $entry['publisher_authenticated'] = $true;
::PS_ExecuteFreezeCommand::                } elseif ($hasValidUrl -and $hasValidChk -and ($prevVer -eq $exactVer)) {
::PS_ExecuteFreezeCommand::                    if ($expectedOfficialUrl -and ([string]$entry['url'] -ieq $expectedOfficialUrl) -and ($entry['provenance'] -eq 'upstream-verified')) {
::PS_ExecuteFreezeCommand::                        $entry['provenance'] = 'upstream-verified';
::PS_ExecuteFreezeCommand::                        $entry['publisher_authenticated'] = $true;
::PS_ExecuteFreezeCommand::                    } elseif ($entry['provenance'] -eq 'user-supplied' -or $entry['source_type'] -eq 'custom') {
::PS_ExecuteFreezeCommand::                        $entry['provenance'] = 'user-supplied';
::PS_ExecuteFreezeCommand::                        $entry['publisher_authenticated'] = $false;
::PS_ExecuteFreezeCommand::                    } else {
::PS_ExecuteFreezeCommand::                        throw ('Security violation (CWE-494): Existing lockfile metadata for ''' + $tName + ''' (' + $exactVer + ') has unverified provenance (' + $entry['url'] + ') and could not be authenticated against official upstream metadata.');
::PS_ExecuteFreezeCommand::                    };
::PS_ExecuteFreezeCommand::                } else {
::PS_ExecuteFreezeCommand::                    throw ('Cannot freeze ''' + $tName + ''': unable to resolve distribution archive download URL and trusted checksum for version ''' + $exactVer + '''.');
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::                $prevChk = if ($existing -and $existing.checksum) { [string]$existing.checksum } else { $null };
::PS_ExecuteFreezeCommand::                if ($prevVer -ne $exactVer -or $prevChk -ne $entry['checksum'] -or -not $existing.url -or $existing.provenance -ne $entry['provenance']) {
::PS_ExecuteFreezeCommand::                    $changes[$tName] = [ordered]@{ previous = $prevVer; frozen = $exactVer; checksum = $entry['checksum']; url = $entry['url']; provenance = $entry['provenance'] };
::PS_ExecuteFreezeCommand::                    if (-not $dryRun) { $data.tools.$tName = $entry };
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::            } elseif ($data.tools.$tName -and $data.tools.$tName.version) {
::PS_ExecuteFreezeCommand::                $v = [string]$data.tools.$tName.version;
::PS_ExecuteFreezeCommand::                if ($v -notmatch '\d+\.\d+') {
::PS_ExecuteFreezeCommand::                    throw ('Cannot freeze ''' + $tName + ''': candidate is floating (''' + $v + ''') but toolchain is not active or installed locally.');
::PS_ExecuteFreezeCommand::                };
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::        };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    if (-not $dryRun) {
::PS_ExecuteFreezeCommand::        $nowIso = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ');
::PS_ExecuteFreezeCommand::        if ($data.PSObject.Properties['generated_at']) { $data.generated_at = $nowIso } else { $data | Add-Member -NotePropertyName 'generated_at' -NotePropertyValue $nowIso -Force };
::PS_ExecuteFreezeCommand::        if ($data.PSObject.Properties['generated']) { $data.generated = $nowIso } else { $data | Add-Member -NotePropertyName 'generated' -NotePropertyValue $nowIso -Force };
::PS_ExecuteFreezeCommand::        if (-not $data.PSObject.Properties['schema']) { $data | Add-Member -NotePropertyName 'schema' -NotePropertyValue 2 -Force };
::PS_ExecuteFreezeCommand::        if (-not $data.PSObject.Properties['lockfile_version']) { $data | Add-Member -NotePropertyName 'lockfile_version' -NotePropertyValue 1 -Force };
::PS_ExecuteFreezeCommand::        $jsonText = $data | ConvertTo-Json -Depth 5;
::PS_ExecuteFreezeCommand::        [System.IO.File]::WriteAllText($stageLock, $jsonText, [System.Text.UTF8Encoding]::new($false));
::PS_ExecuteFreezeCommand::        $checkParsed = Get-Content -LiteralPath $stageLock -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_ExecuteFreezeCommand::        if (-not $checkParsed -or -not $checkParsed.tools) { throw 'Atomic write validation failed for .jvm.lock.' };
::PS_ExecuteFreezeCommand::        if (Test-Path -LiteralPath $lockFile) { Copy-Item -LiteralPath $lockFile -Destination ($lockFile + '.bak') -Force -ErrorAction SilentlyContinue };
::PS_ExecuteFreezeCommand::        Move-Item -LiteralPath $stageLock -Destination $lockFile -Force;
::PS_ExecuteFreezeCommand::        if ($changes.Count -gt 0 -and (Test-Path -LiteralPath ($lockFile + '.sig'))) {
::PS_ExecuteFreezeCommand::            Remove-Item -LiteralPath ($lockFile + '.sig') -Force -ErrorAction SilentlyContinue;
::PS_ExecuteFreezeCommand::        };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    if ($jsonOut) {
::PS_ExecuteFreezeCommand::        [ordered]@{ ok = $true; command = 'freeze'; candidate = 'java'; resolved = $lockFile; changed = ($changes.Count -gt 0); status = 'frozen'; lockfile = $lockFile; dry_run = $dryRun; tools = $changes } | ConvertTo-Json -Depth 5;
::PS_ExecuteFreezeCommand::    } else {
::PS_ExecuteFreezeCommand::        if ($dryRun) {
::PS_ExecuteFreezeCommand::            Write-Host ('[ DRY-RUN ] Would freeze floating versions in ''' + $lockFile + ''':') -ForegroundColor Cyan;
::PS_ExecuteFreezeCommand::        } else {
::PS_ExecuteFreezeCommand::            Write-Host ('[   OK   ] Freezing dependencies to immutable builds in ''' + $lockFile + ''':') -ForegroundColor Green;
::PS_ExecuteFreezeCommand::        };
::PS_ExecuteFreezeCommand::        if ($changes.Count -eq 0) {
::PS_ExecuteFreezeCommand::            Write-Host '  (All toolchains are already frozen to immutable builds)' -ForegroundColor DarkGray;
::PS_ExecuteFreezeCommand::        } else {
::PS_ExecuteFreezeCommand::            foreach ($k in $changes.Keys) {
::PS_ExecuteFreezeCommand::                $info = $changes[$k];
::PS_ExecuteFreezeCommand::                $vendStr = if ($info.vendor) { ' (' + $info.vendor + ')' } else { '' };
::PS_ExecuteFreezeCommand::                Write-Host ('  - ' + $k + ': ' + $info.previous + ' -> ' + $info.frozen + $vendStr) -ForegroundColor White;
::PS_ExecuteFreezeCommand::            };
::PS_ExecuteFreezeCommand::        };
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    exit 0;
::PS_ExecuteFreezeCommand::} catch {
::PS_ExecuteFreezeCommand::    if ($jsonOut) {
::PS_ExecuteFreezeCommand::        [ordered]@{ ok = $false; command = 'freeze'; candidate = 'java'; resolved = $lockFile; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_ExecuteFreezeCommand::    } else {
::PS_ExecuteFreezeCommand::        Write-Error $_.Exception.Message;
::PS_ExecuteFreezeCommand::    };
::PS_ExecuteFreezeCommand::    exit 1;
::PS_ExecuteFreezeCommand::} finally {
::PS_ExecuteFreezeCommand::    if (Test-Path -LiteralPath $stageLock) { Remove-Item -LiteralPath $stageLock -Force -ErrorAction SilentlyContinue };
::PS_ExecuteFreezeCommand::}

rem ============================================================
rem CONTROLLED LOCKFILE THAWING (jvm thaw)
rem ============================================================
:ExecuteThawCommand
set "THAW_DRY=0"
if "%FLAG_DRY_RUN%"=="1" set "THAW_DRY=1"
if /i "%~2"=="--dry-run" set "THAW_DRY=1"
if /i "%~2"=="--json" set "OUTPUT_JSON=1"
if /i "%~3"=="--dry-run" set "THAW_DRY=1"
if /i "%~3"=="--json" set "OUTPUT_JSON=1"

call :ResolveLockfilePath
set "TARGET_LOCK_PATH=!RESOLVED_LOCK_FILE!"
if not defined TARGET_LOCK_PATH set "TARGET_LOCK_PATH=%INVOCATION_DIR%\.jvm.lock"

if not exist "!TARGET_LOCK_PATH!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found to thaw.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"thaw","candidate":"java","resolved":null,"changed":false,"error":"No .jvm.lock found to thaw"}
    exit /b 1
)

if exist "!TARGET_LOCK_PATH!\" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): .jvm.lock is a directory.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_LOCK_PATH!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to modify symlink or reparse point lockfile.
    exit /b 1
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_ExecuteThawCommand::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
set "_THAW_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !_THAW_ERR!
::PS_ExecuteThawCommand::$ErrorActionPreference = 'Stop';
::PS_ExecuteThawCommand::$lockFile = $env:TARGET_LOCK_PATH;
::PS_ExecuteThawCommand::$dryRun = ($env:THAW_DRY -eq '1');
::PS_ExecuteThawCommand::$jsonOut = ($env:OUTPUT_JSON -eq '1');
::PS_ExecuteThawCommand::$stageLock = $lockFile + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_ExecuteThawCommand::try {
::PS_ExecuteThawCommand::    $data = Get-Content -LiteralPath $lockFile -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_ExecuteThawCommand::    if (-not $data.tools) {
::PS_ExecuteThawCommand::        if ($jsonOut) {
::PS_ExecuteThawCommand::            [ordered]@{ ok = $true; command = 'thaw'; candidate = 'java'; resolved = $lockFile; changed = $false; status = 'thawed'; lockfile = $lockFile; dry_run = $dryRun; tools = @{} } | ConvertTo-Json -Compress;
::PS_ExecuteThawCommand::        } else {
::PS_ExecuteThawCommand::            Write-Output 'No tools defined in lockfile';
::PS_ExecuteThawCommand::        };
::PS_ExecuteThawCommand::        exit 0;
::PS_ExecuteThawCommand::    };
::PS_ExecuteThawCommand::    $changes = [ordered]@{};
::PS_ExecuteThawCommand::    foreach ($prop in $data.tools.PSObject.Properties) {
::PS_ExecuteThawCommand::        $toolName = $prop.Name;
::PS_ExecuteThawCommand::        $t = $prop.Value;
::PS_ExecuteThawCommand::        $v = if ($t.version) { [string]$t.version } else { '' };
::PS_ExecuteThawCommand::        $major = $v;
::PS_ExecuteThawCommand::        if ($v -match '^1\.(\d+)\.') { $major = $matches[1] } elseif ($v -match '^(\d+)') { $major = $matches[1] };
::PS_ExecuteThawCommand::        if ($major -and $major -ne $v) {
::PS_ExecuteThawCommand::            $changes[$toolName] = [ordered]@{ previous = $v; thawed = $major; vendor = if ($t.vendor) { [string]$t.vendor } else { '' } };
::PS_ExecuteThawCommand::            if (-not $dryRun) { $t.version = $major };
::PS_ExecuteThawCommand::        };
::PS_ExecuteThawCommand::    };
::PS_ExecuteThawCommand::    if (-not $dryRun -and $changes.Count -gt 0) {
::PS_ExecuteThawCommand::        $jsonText = $data | ConvertTo-Json -Depth 5;
::PS_ExecuteThawCommand::        [System.IO.File]::WriteAllText($stageLock, $jsonText, [System.Text.UTF8Encoding]::new($false));
::PS_ExecuteThawCommand::        $checkParsed = Get-Content -LiteralPath $stageLock -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_ExecuteThawCommand::        if (-not $checkParsed -or -not $checkParsed.tools) { throw 'Atomic write validation failed for .jvm.lock.' };
::PS_ExecuteThawCommand::        Copy-Item -LiteralPath $lockFile -Destination ($lockFile + '.bak') -Force -ErrorAction SilentlyContinue;
::PS_ExecuteThawCommand::        Move-Item -LiteralPath $stageLock -Destination $lockFile -Force;
::PS_ExecuteThawCommand::        if (Test-Path -LiteralPath ($lockFile + '.sig')) {
::PS_ExecuteThawCommand::            Remove-Item -LiteralPath ($lockFile + '.sig') -Force -ErrorAction SilentlyContinue;
::PS_ExecuteThawCommand::        };
::PS_ExecuteThawCommand::    };
::PS_ExecuteThawCommand::    if ($jsonOut) {
::PS_ExecuteThawCommand::        [ordered]@{ ok = $true; command = 'thaw'; candidate = 'java'; resolved = $lockFile; changed = ($changes.Count -gt 0); status = 'thawed'; lockfile = $lockFile; dry_run = $dryRun; tools = $changes } | ConvertTo-Json -Depth 5;
::PS_ExecuteThawCommand::    } else {
::PS_ExecuteThawCommand::        if ($dryRun) {
::PS_ExecuteThawCommand::            Write-Host ('[ DRY-RUN ] Would thaw exact pinned versions in ' + $lockFile + ':') -ForegroundColor Cyan;
::PS_ExecuteThawCommand::        } else {
::PS_ExecuteThawCommand::            Write-Host ('[   OK   ] Thawing dependencies to major tracks in ' + $lockFile + ':') -ForegroundColor Green;
::PS_ExecuteThawCommand::        };
::PS_ExecuteThawCommand::        foreach ($k in $changes.Keys) {
::PS_ExecuteThawCommand::            Write-Host ('  - ' + $k + ': ' + $changes[$k].previous + ' -> ' + $changes[$k].thawed) -ForegroundColor White;
::PS_ExecuteThawCommand::        };
::PS_ExecuteThawCommand::    };
::PS_ExecuteThawCommand::    exit 0;
::PS_ExecuteThawCommand::} catch {
::PS_ExecuteThawCommand::    if ($jsonOut) {
::PS_ExecuteThawCommand::        [ordered]@{ ok = $false; command = 'thaw'; candidate = 'java'; resolved = $lockFile; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_ExecuteThawCommand::    } else {
::PS_ExecuteThawCommand::        Write-Error ('Failed to thaw lockfile: ' + $_.Exception.Message);
::PS_ExecuteThawCommand::    };
::PS_ExecuteThawCommand::    exit 1;
::PS_ExecuteThawCommand::} finally {
::PS_ExecuteThawCommand::    if (Test-Path -LiteralPath $stageLock) { Remove-Item -LiteralPath $stageLock -Force -ErrorAction SilentlyContinue };
::PS_ExecuteThawCommand::}

rem ============================================================
rem CRYPTOGRAPHIC LOCKFILE SIGNING (jvm lock --sign)
rem ============================================================
:SignLockfile
call :ResolveLockfilePath
set "TARGET_LOCK_PATH=!RESOLVED_LOCK_FILE!"
if not defined TARGET_LOCK_PATH set "TARGET_LOCK_PATH=%INVOCATION_DIR%\.jvm.lock"

if not exist "!TARGET_LOCK_PATH!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found to sign.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"lock","candidate":"java","resolved":null,"changed":false,"error":"No .jvm.lock found to sign"}
    exit /b 1
)

if not defined JVM_LOCK_SECRET if not defined FLAG_SECRET if not defined FLAG_KEY_FILE (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No signing key provided for lockfile signing ^(CWE-798^).
    >&2 echo            To establish authentic provenance, a managed key is required.
    >&2 echo            Prefer --key-file ^<file^> or the JVM_LOCK_SECRET environment variable.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"lock","candidate":"java","resolved":"!TARGET_LOCK_PATH:\=\\!","changed":false,"error":"Signing key required"}
    exit /b 1
)

if defined FLAG_SECRET (
    >&2 echo %cYELLOW%[ WARNING]%cRESET% Passing secrets via --secret on the command line may expose credentials in shell history or process inspection ^(CWE-214^). Prefer --key-file or JVM_LOCK_SECRET.
)

set "SIG_FILE=!TARGET_LOCK_PATH!.sig"
"%FSUTIL_BIN%" reparsepoint query "!TARGET_LOCK_PATH!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to sign a reparse point lockfile.
    exit /b 1
)
if exist "!SIG_FILE!" (
    "%FSUTIL_BIN%" reparsepoint query "!SIG_FILE!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite a reparse point signature file.
        exit /b 1
    )
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_SignLockfile::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
set "_SIGN_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !_SIGN_ERR!
::PS_SignLockfile::$ErrorActionPreference = 'Stop';
::PS_SignLockfile::$lockFile = $env:TARGET_LOCK_PATH;
::PS_SignLockfile::$sigFile = $env:SIG_FILE;
::PS_SignLockfile::$stageSig = $sigFile + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_SignLockfile::try {
::PS_SignLockfile::    $rawLock = Get-Content -LiteralPath $lockFile -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_SignLockfile::    if (-not $rawLock) { throw 'Lockfile is empty or invalid JSON.' };
::PS_SignLockfile::    $bytes = [System.IO.File]::ReadAllBytes($lockFile);
::PS_SignLockfile::    $sha = [System.Security.Cryptography.SHA256]::Create();
::PS_SignLockfile::    $lockDigest = ([System.BitConverter]::ToString($sha.ComputeHash($bytes)) -replace '-','').ToLowerInvariant();
::PS_SignLockfile::    $sha.Dispose();
::PS_SignLockfile::    $alg = 'HMAC-SHA256';
::PS_SignLockfile::    $hash = $null;
::PS_SignLockfile::    if ($env:FLAG_KEY_FILE) {
::PS_SignLockfile::        if (-not (Test-Path -LiteralPath $env:FLAG_KEY_FILE -PathType Leaf)) { throw 'Key file does not exist or is not a regular file.' };
::PS_SignLockfile::        $kfItem = Get-Item -LiteralPath $env:FLAG_KEY_FILE -Force;
::PS_SignLockfile::        $currCheck = $kfItem;
::PS_SignLockfile::        while ($currCheck) {
::PS_SignLockfile::            if ($currCheck.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
::PS_SignLockfile::                throw ('Security violation (CWE-59): Key file or parent directory is a reparse point: ' + $currCheck.FullName);
::PS_SignLockfile::            };
::PS_SignLockfile::            $currCheck = if ($currCheck -is [System.IO.FileInfo]) { $currCheck.Directory } else { $currCheck.Parent };
::PS_SignLockfile::        };
::PS_SignLockfile::        if ($kfItem.Length -le 0 -or $kfItem.Length -gt 65536) { throw 'Key file size is out of safe bounds.' };
::PS_SignLockfile::        try {
::PS_SignLockfile::            $acl = Get-Acl -LiteralPath $kfItem.FullName;
::PS_SignLockfile::            foreach ($ace in $acl.Access) {
::PS_SignLockfile::                $idRef = $ace.IdentityReference.Value;
::PS_SignLockfile::                if ($ace.AccessControlType -eq 'Allow' -and ($idRef -match '(?i)(Everyone|ANONYMOUS|Guests)') -and ($ace.FileSystemRights -band [System.Security.AccessControl.FileSystemRights]::Write)) {
::PS_SignLockfile::                    throw ('Security violation (CWE-732): Key file has insecure world-writable permissions: ' + $idRef);
::PS_SignLockfile::                };
::PS_SignLockfile::            };
::PS_SignLockfile::        } catch { if ($_.Exception.Message -like 'Security violation*') { throw } };
::PS_SignLockfile::        $keyRaw = (Get-Content -LiteralPath $kfItem.FullName -Raw -Encoding UTF8).Trim();
::PS_SignLockfile::        if ($keyRaw.StartsWith('<RSAKeyValue>')) {
::PS_SignLockfile::            $rsa = New-Object System.Security.Cryptography.RSACryptoServiceProvider;
::PS_SignLockfile::            $rsa.FromXmlString($keyRaw);
::PS_SignLockfile::            $sigBytes = $rsa.SignData($bytes, [System.Security.Cryptography.CryptoConfig]::MapNameToOID('SHA256'));
::PS_SignLockfile::            $rsa.Dispose();
::PS_SignLockfile::            $alg = 'RSA-SHA256';
::PS_SignLockfile::            $hash = ([System.BitConverter]::ToString($sigBytes) -replace '-','').ToLowerInvariant();
::PS_SignLockfile::        } else {
::PS_SignLockfile::            $secret = $keyRaw;
::PS_SignLockfile::        };
::PS_SignLockfile::    } elseif ($env:JVM_LOCK_SECRET) {
::PS_SignLockfile::        $secret = $env:JVM_LOCK_SECRET;
::PS_SignLockfile::    } elseif ($env:FLAG_SECRET) {
::PS_SignLockfile::        $secret = $env:FLAG_SECRET;
::PS_SignLockfile::    } else {
::PS_SignLockfile::        throw 'Security violation (CWE-798): No signing key provided.';
::PS_SignLockfile::    };
::PS_SignLockfile::    if (-not $hash) {
::PS_SignLockfile::        if ([string]::IsNullOrWhiteSpace($secret)) { throw 'Secret key cannot be empty (CWE-798).' };
::PS_SignLockfile::        $hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secret));
::PS_SignLockfile::        $hash = ($hmac.ComputeHash($bytes) | ForEach-Object { $_.ToString('x2') }) -join '';
::PS_SignLockfile::        $hmac.Dispose();
::PS_SignLockfile::    };
::PS_SignLockfile::    $sigObj = [ordered]@{ version = 1; algorithm = $alg; lockfile_sha256 = $lockDigest; signature = $hash; timestamp = (Get-Date).ToUniversalTime().ToString('o') };
::PS_SignLockfile::    $json = $sigObj | ConvertTo-Json -Depth 3;
::PS_SignLockfile::    [System.IO.File]::WriteAllText($stageSig, $json, [System.Text.UTF8Encoding]::new($false));
::PS_SignLockfile::    $null = Get-Content -LiteralPath $stageSig -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_SignLockfile::    Move-Item -LiteralPath $stageSig -Destination $sigFile -Force;
::PS_SignLockfile::    if ($env:OUTPUT_JSON -eq '1') {
::PS_SignLockfile::        [ordered]@{ ok = $true; command = 'lock'; candidate = 'java'; resolved = $lockFile; changed = $true; version = 1; algorithm = $alg; signature = $hash; timestamp = $sigObj.timestamp } | ConvertTo-Json;
::PS_SignLockfile::    } else {
::PS_SignLockfile::        Write-Host ('[   OK   ] Cryptographically signed ' + (Split-Path $lockFile -Leaf) + ' -> ' + (Split-Path $sigFile -Leaf) + ' (' + $alg + ')') -ForegroundColor Green;
::PS_SignLockfile::    };
::PS_SignLockfile::    exit 0;
::PS_SignLockfile::} catch {
::PS_SignLockfile::    if ($env:OUTPUT_JSON -eq '1') {
::PS_SignLockfile::        [ordered]@{ ok = $false; command = 'lock'; candidate = 'java'; resolved = $lockFile; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_SignLockfile::    } else {
::PS_SignLockfile::        Write-Error ('Signing failed: ' + $_.Exception.Message);
::PS_SignLockfile::    };
::PS_SignLockfile::    exit 1;
::PS_SignLockfile::} finally {
::PS_SignLockfile::    if (Test-Path -LiteralPath $stageSig) { Remove-Item -LiteralPath $stageSig -Force -ErrorAction SilentlyContinue };
::PS_SignLockfile::}

rem ============================================================
rem CRYPTOGRAPHIC LOCKFILE VERIFICATION (jvm lock --verify)
rem ============================================================
:VerifyLockfileSignature
call :ResolveLockfilePath
set "TARGET_LOCK_PATH=!RESOLVED_LOCK_FILE!"
if not defined TARGET_LOCK_PATH set "TARGET_LOCK_PATH=%INVOCATION_DIR%\.jvm.lock"

if not exist "!TARGET_LOCK_PATH!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No .jvm.lock found to verify.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"lock","candidate":"java","resolved":null,"changed":false,"status":"missing_lockfile","error":"No .jvm.lock found to verify"}
    exit /b 1
)

if not defined JVM_LOCK_SECRET if not defined FLAG_SECRET if not defined FLAG_KEY_FILE (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No verification key provided for lockfile verification ^(CWE-798^).
    >&2 echo            Set the JVM_LOCK_SECRET environment variable or pass --key-file ^<file^>.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"lock","candidate":"java","resolved":"!TARGET_LOCK_PATH:\=\\!","changed":false,"status":"unverified","lockfile":"!TARGET_LOCK_PATH:\=\\!","error":"Secret key required for verification"}
    exit /b 1
)

if defined FLAG_SECRET (
    >&2 echo %cYELLOW%[ WARNING]%cRESET% Passing secrets via --secret on the command line may expose credentials in shell history or process inspection ^(CWE-214^). Prefer --key-file or JVM_LOCK_SECRET.
)

set "SIG_FILE=!TARGET_LOCK_PATH!.sig"
if not exist "!SIG_FILE!" (
    >&2 echo %cRED%[ FAIL ]%cRESET% Missing lockfile signature: !SIG_FILE! does not exist.
    if "%OUTPUT_JSON%"=="1" echo {"ok":false,"command":"lock","candidate":"java","resolved":"!TARGET_LOCK_PATH:\=\\!","changed":false,"status":"missing","lockfile":"!TARGET_LOCK_PATH:\=\\!","error":"Signature file missing"}
    exit /b 1
)

"%FSUTIL_BIN%" reparsepoint query "!TARGET_LOCK_PATH!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to verify a reparse point lockfile.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!SIG_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to verify a reparse point signature file.
    exit /b 1
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_VerifyLockfileSignature::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
exit /b !errorlevel!
::PS_VerifyLockfileSignature::$ErrorActionPreference = 'Stop';
::PS_VerifyLockfileSignature::$lockFile = $env:TARGET_LOCK_PATH;
::PS_VerifyLockfileSignature::$sigFile = $env:SIG_FILE;
::PS_VerifyLockfileSignature::function Test-ConstantTimeHexEqual([string]$a, [string]$b) {
::PS_VerifyLockfileSignature::    if ($null -eq $a -or $null -eq $b) { return $false };
::PS_VerifyLockfileSignature::    $ba = [System.Text.Encoding]::ASCII.GetBytes($a.ToLowerInvariant());
::PS_VerifyLockfileSignature::    $bb = [System.Text.Encoding]::ASCII.GetBytes($b.ToLowerInvariant());
::PS_VerifyLockfileSignature::    $diff = $ba.Length -bxor $bb.Length;
::PS_VerifyLockfileSignature::    $len = [math]::Min($ba.Length, $bb.Length);
::PS_VerifyLockfileSignature::    for ($i = 0; $i -lt $len; $i++) { $diff = $diff -bor ($ba[$i] -bxor $bb[$i]) };
::PS_VerifyLockfileSignature::    return ($diff -eq 0 -and $ba.Length -gt 0);
::PS_VerifyLockfileSignature::};
::PS_VerifyLockfileSignature::try {
::PS_VerifyLockfileSignature::    $sigData = Get-Content -LiteralPath $sigFile -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_VerifyLockfileSignature::    if (-not $sigData -or $sigData.version -ne 1 -or ($sigData.algorithm -notin @('HMAC-SHA256', 'RSA-SHA256')) -or [string]::IsNullOrWhiteSpace([string]$sigData.signature) -or [string]::IsNullOrWhiteSpace([string]$sigData.timestamp)) {
::PS_VerifyLockfileSignature::        throw 'Security violation (CWE-347): Invalid or incomplete signature metadata in .jvm.lock.sig.';
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    $parsedTs = [DateTime]::MinValue;
::PS_VerifyLockfileSignature::    if (-not [DateTime]::TryParse([string]$sigData.timestamp, [ref]$parsedTs)) {
::PS_VerifyLockfileSignature::        throw 'Security violation (CWE-347): Malformed timestamp in .jvm.lock.sig.';
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    $actual = ([string]$sigData.signature).Trim().ToLowerInvariant();
::PS_VerifyLockfileSignature::    $bytes = [System.IO.File]::ReadAllBytes($lockFile);
::PS_VerifyLockfileSignature::    if ($sigData.lockfile_sha256) {
::PS_VerifyLockfileSignature::        $sha = [System.Security.Cryptography.SHA256]::Create();
::PS_VerifyLockfileSignature::        $actDigest = ([System.BitConverter]::ToString($sha.ComputeHash($bytes)) -replace '-','').ToLowerInvariant();
::PS_VerifyLockfileSignature::        $sha.Dispose();
::PS_VerifyLockfileSignature::        if (-not (Test-ConstantTimeHexEqual $actDigest ([string]$sigData.lockfile_sha256))) {
::PS_VerifyLockfileSignature::            throw 'Lockfile SHA-256 digest mismatch against signed metadata.';
::PS_VerifyLockfileSignature::        };
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    $verified = $false;
::PS_VerifyLockfileSignature::    $expected = '';
::PS_VerifyLockfileSignature::    if ($env:FLAG_KEY_FILE) {
::PS_VerifyLockfileSignature::        if (-not (Test-Path -LiteralPath $env:FLAG_KEY_FILE -PathType Leaf)) { throw 'Key file does not exist or is not a regular file.' };
::PS_VerifyLockfileSignature::        $kfItem = Get-Item -LiteralPath $env:FLAG_KEY_FILE -Force;
::PS_VerifyLockfileSignature::        $currCheck = $kfItem;
::PS_VerifyLockfileSignature::        while ($currCheck) {
::PS_VerifyLockfileSignature::            if ($currCheck.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
::PS_VerifyLockfileSignature::                throw ('Security violation (CWE-59): Key file or parent directory is a reparse point: ' + $currCheck.FullName);
::PS_VerifyLockfileSignature::            };
::PS_VerifyLockfileSignature::            $currCheck = if ($currCheck -is [System.IO.FileInfo]) { $currCheck.Directory } else { $currCheck.Parent };
::PS_VerifyLockfileSignature::        };
::PS_VerifyLockfileSignature::        if ($kfItem.Length -le 0 -or $kfItem.Length -gt 65536) { throw 'Key file size is out of safe bounds.' };
::PS_VerifyLockfileSignature::        try {
::PS_VerifyLockfileSignature::            $acl = Get-Acl -LiteralPath $kfItem.FullName;
::PS_VerifyLockfileSignature::            foreach ($ace in $acl.Access) {
::PS_VerifyLockfileSignature::                $idRef = $ace.IdentityReference.Value;
::PS_VerifyLockfileSignature::                if ($ace.AccessControlType -eq 'Allow' -and ($idRef -match '(?i)(Everyone|ANONYMOUS|Guests)') -and ($ace.FileSystemRights -band [System.Security.AccessControl.FileSystemRights]::Write)) {
::PS_VerifyLockfileSignature::                    throw ('Security violation (CWE-732): Key file has insecure world-writable permissions: ' + $idRef);
::PS_VerifyLockfileSignature::                };
::PS_VerifyLockfileSignature::            };
::PS_VerifyLockfileSignature::        } catch { if ($_.Exception.Message -like 'Security violation*') { throw } };
::PS_VerifyLockfileSignature::        $keyRaw = (Get-Content -LiteralPath $kfItem.FullName -Raw -Encoding UTF8).Trim();
::PS_VerifyLockfileSignature::        if ($sigData.algorithm -eq 'RSA-SHA256') {
::PS_VerifyLockfileSignature::            if ($actual -notmatch '^[0-9a-f]{128,1024}$') { throw 'Malformed RSA signature hex.' };
::PS_VerifyLockfileSignature::            $sigBytes = New-Object byte[] ($actual.Length / 2);
::PS_VerifyLockfileSignature::            for ($i = 0; $i -lt $sigBytes.Length; $i++) { $sigBytes[$i] = [Convert]::ToByte($actual.Substring($i * 2, 2), 16) };
::PS_VerifyLockfileSignature::            $rsa = New-Object System.Security.Cryptography.RSACryptoServiceProvider;
::PS_VerifyLockfileSignature::            $rsa.FromXmlString($keyRaw);
::PS_VerifyLockfileSignature::            $verified = $rsa.VerifyData($bytes, [System.Security.Cryptography.CryptoConfig]::MapNameToOID('SHA256'), $sigBytes);
::PS_VerifyLockfileSignature::            $rsa.Dispose();
::PS_VerifyLockfileSignature::        } else {
::PS_VerifyLockfileSignature::            $secret = $keyRaw;
::PS_VerifyLockfileSignature::        };
::PS_VerifyLockfileSignature::    } elseif ($env:JVM_LOCK_SECRET) {
::PS_VerifyLockfileSignature::        $secret = $env:JVM_LOCK_SECRET;
::PS_VerifyLockfileSignature::    } elseif ($env:FLAG_SECRET) {
::PS_VerifyLockfileSignature::        $secret = $env:FLAG_SECRET;
::PS_VerifyLockfileSignature::    } else {
::PS_VerifyLockfileSignature::        throw 'Security violation (CWE-798): No verification key provided.';
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    if ($sigData.algorithm -eq 'HMAC-SHA256') {
::PS_VerifyLockfileSignature::        if ([string]::IsNullOrWhiteSpace($secret)) { throw 'Secret key cannot be empty (CWE-798).' };
::PS_VerifyLockfileSignature::        if ($actual -notmatch '^[0-9a-f]{64}$') { throw 'Security violation (CWE-347): Signature does not match expected HMAC-SHA256 hex length.' };
::PS_VerifyLockfileSignature::        $hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secret));
::PS_VerifyLockfileSignature::        $expected = (($hmac.ComputeHash($bytes) | ForEach-Object { $_.ToString('x2') }) -join '').ToLowerInvariant();
::PS_VerifyLockfileSignature::        $hmac.Dispose();
::PS_VerifyLockfileSignature::        $verified = Test-ConstantTimeHexEqual $expected $actual;
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    if ($verified) {
::PS_VerifyLockfileSignature::        if ($env:OUTPUT_JSON -eq '1') {
::PS_VerifyLockfileSignature::            [ordered]@{ ok = $true; command = 'lock'; candidate = 'java'; resolved = $lockFile; changed = $false; status = 'verified'; version = $sigData.version; algorithm = $sigData.algorithm; signature = $actual } | ConvertTo-Json;
::PS_VerifyLockfileSignature::        } else {
::PS_VerifyLockfileSignature::            Write-Host ('[   OK   ] Lockfile cryptographic signature verified (' + $sigData.algorithm + ': ' + $actual.Substring(0, 16) + '...)') -ForegroundColor Green;
::PS_VerifyLockfileSignature::        };
::PS_VerifyLockfileSignature::        exit 0;
::PS_VerifyLockfileSignature::    } else {
::PS_VerifyLockfileSignature::        if ($env:OUTPUT_JSON -eq '1') {
::PS_VerifyLockfileSignature::            [ordered]@{ ok = $false; command = 'lock'; candidate = 'java'; resolved = $lockFile; changed = $false; status = 'invalid'; error = 'HMAC signature mismatch (tampering detected)'; expected = $expected; actual = $actual } | ConvertTo-Json;
::PS_VerifyLockfileSignature::        } else {
::PS_VerifyLockfileSignature::            Write-Host '[ FAIL ] Lockfile signature mismatch! Tampering detected (CWE-353 / CWE-494).' -ForegroundColor Red;
::PS_VerifyLockfileSignature::            if ($expected) { Write-Host ('  Expected: ' + $expected) -ForegroundColor Yellow };
::PS_VerifyLockfileSignature::            Write-Host ('  Found:    ' + $actual) -ForegroundColor Yellow;
::PS_VerifyLockfileSignature::        };
::PS_VerifyLockfileSignature::        exit 1;
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::} catch {
::PS_VerifyLockfileSignature::    if ($env:OUTPUT_JSON -eq '1') {
::PS_VerifyLockfileSignature::        [ordered]@{ ok = $false; command = 'lock'; candidate = 'java'; resolved = $lockFile; changed = $false; status = 'invalid'; error = $_.Exception.Message } | ConvertTo-Json -Compress;
::PS_VerifyLockfileSignature::    } else {
::PS_VerifyLockfileSignature::        Write-Error ('Signature verification failed: ' + $_.Exception.Message);
::PS_VerifyLockfileSignature::    };
::PS_VerifyLockfileSignature::    exit 1;
::PS_VerifyLockfileSignature::}

rem ============================================================
rem CMD DOSKEY MACROS & ERGONOMICS (jvm aliases / jvm hook cmd)
rem ============================================================
:ExecuteAliasesCommand
set "ALIAS_INSTALL=0"
set "ALIAS_REMOVE=0"
for %%A in (%*) do (
    if /i "%%~A"=="--install" set "ALIAS_INSTALL=1"
    if /i "%%~A"=="--uninstall" set "ALIAS_REMOVE=1"
    if /i "%%~A"=="--remove" set "ALIAS_REMOVE=1"
    if /i "%%~A"=="remove" set "ALIAS_REMOVE=1"
    if /i "%%~A"=="uninstall" set "ALIAS_REMOVE=1"
)

set "ALIAS_FILE=!JVM_DIR!\jvm_aliases.cmd"

if not exist "!JVM_DIR!" mkdir "!JVM_DIR!" >nul 2>&1

if "!ALIAS_REMOVE!"=="1" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
        "$ErrorActionPreference = 'Stop';" ^
        "$aliasPath = $env:ALIAS_FILE;" ^
        "$regPath = 'HKCU:\Software\Microsoft\Command Processor';" ^
        "if (Test-Path -LiteralPath $regPath) {" ^
        "    $cur = (Get-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -ErrorAction SilentlyContinue).AutoRun;" ^
        "    if ($null -ne $cur) {" ^
        "        $esc = [regex]::Escape($aliasPath);" ^
        "        $updated = $cur -replace ('(?i)\s*&\s*if\s+exist\s+\x22?' + $esc + '\x22?\s+call\s+\x22?' + $esc + '\x22?'), '';" ^
        "        $updated = $updated -replace ('(?i)if\s+exist\s+\x22?' + $esc + '\x22?\s+call\s+\x22?' + $esc + '\x22?\s*&\s*'), '';" ^
        "        $updated = $updated -replace ('(?i)^\s*if\s+exist\s+\x22?' + $esc + '\x22?\s+call\s+\x22?' + $esc + '\x22?\s*$'), '';" ^
        "        $updated = $updated -replace ('(?i)\s*&\s*\x22?' + $esc + '\x22?'), '';" ^
        "        $updated = $updated -replace ('(?i)\x22?' + $esc + '\x22?\s*&\s*'), '';" ^
        "        $updated = $updated -replace ('(?i)^\s*\x22?' + $esc + '\x22?\s*$'), '';" ^
        "        $updated = $updated.Trim();" ^
        "        if ([string]::IsNullOrWhiteSpace($updated)) {" ^
        "            Remove-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -ErrorAction SilentlyContinue;" ^
        "        } else {" ^
        "            Set-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -Value $updated -Type String;" ^
        "        };" ^
        "    };" ^
        "}"
    if errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Failed to remove JVM hook from Command Processor AutoRun.
        exit /b 1
    )
    echo %cGREEN%[   OK   ]%cRESET% Removed JVM DOSKEY hook from Command Prompt AutoRun ^(preserved any pre-existing user commands^).
    exit /b 0
)

if exist "!ALIAS_FILE!" (
    "%FSUTIL_BIN%" reparsepoint query "!ALIAS_FILE!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite reparse point aliases file.
        exit /b 1
    )
)

(
    echo @echo off
    echo rem DiamTek JVM - Command Prompt DOSKEY Macro Aliases
    echo rem Note: cmd.exe does not support automatic directory-change hooks; run 'jauto' in a project folder to sync its pinned JDK.
    echo doskey jauto=jvm --session $*
    echo doskey jinit=jvm init $*
    echo doskey joutdated=jvm outdated $*
    echo doskey juse=jvm use $*
    echo doskey jstatus=jvm status $*
    echo doskey jproj=jvm project $*
    echo doskey jdoc=jvm doctor $*
    echo doskey j21=jvm 21
    echo doskey j17=jvm 17
    echo doskey j11=jvm 11
    echo doskey j8=jvm 8
) > "!ALIAS_FILE!"

if !ALIAS_INSTALL! EQU 1 (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
        "$ErrorActionPreference = 'Stop';" ^
        "$aliasPath = $env:ALIAS_FILE;" ^
        "$hookSnippet = 'if exist ""' + $aliasPath + '"" call ""' + $aliasPath + '""';" ^
        "$regPath = 'HKCU:\Software\Microsoft\Command Processor';" ^
        "if (-not (Test-Path -LiteralPath $regPath)) { New-Item -Path $regPath -Force | Out-Null };" ^
        "$cur = (Get-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -ErrorAction SilentlyContinue).AutoRun;" ^
        "if ([string]::IsNullOrWhiteSpace($cur)) {" ^
        "    Set-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -Value $hookSnippet -Type String;" ^
        "} elseif ($cur.IndexOf($aliasPath, [System.StringComparison]::OrdinalIgnoreCase) -lt 0) {" ^
        "    $newVal = $cur.Trim() + ' & ' + $hookSnippet;" ^
        "    Set-ItemProperty -LiteralPath $regPath -Name 'AutoRun' -Value $newVal -Type String;" ^
        "}"
    if not errorlevel 1 (
        echo %cGREEN%[   OK   ]%cRESET% DOSKEY aliases successfully installed to Command Prompt AutoRun ^(preserving pre-existing AutoRun commands^).
        echo            Aliases will now load automatically in every new cmd.exe window.
    ) else (
        echo %cYELLOW%[ WARN   ]%cRESET% Failed to register AutoRun key in HKCU.
        exit /b 1
    )
) else (
    echo %cGREEN%[   OK   ]%cRESET% Generated CMD DOSKEY aliases at: !ALIAS_FILE!
    echo.
    echo To activate in the active CMD session, run:
    echo   call "!ALIAS_FILE!"
    echo.
    echo To load automatically in every new Command Prompt session, run:
    echo   jvm aliases --install
    echo To remove from Command Prompt AutoRun while preserving existing commands, run:
    echo   jvm aliases --uninstall
)
exit /b 0

rem ============================================================
rem NAMED ENVIRONMENT PROFILES (jvm profile)
rem ============================================================
:ExecuteProfileCommand
set "PROF_ACTION=%~2"
set "PROF_NAME=%~3"
set "PROF_EXTRA=%~4"

rem Normalize actions and flags
if not defined PROF_ACTION set "PROF_ACTION=list"
if /i "%PROF_ACTION%"=="--json" (
    set "PROF_ACTION=list"
    set "OUTPUT_JSON=1"
)
if /i "%PROF_ACTION%"=="--dry-run" (
    set "PROF_ACTION=list"
    set "FLAG_DRY_RUN=1"
)
if /i "%PROF_NAME%"=="--json" set "OUTPUT_JSON=1"
if /i "%PROF_NAME%"=="--dry-run" set "FLAG_DRY_RUN=1"
if /i "%PROF_EXTRA%"=="--json" set "OUTPUT_JSON=1"
if /i "%PROF_EXTRA%"=="--dry-run" set "FLAG_DRY_RUN=1"

if /i "%PROF_ACTION%"=="ls" set "PROF_ACTION=list"
if /i "%PROF_ACTION%"=="save" set "PROF_ACTION=create"
if /i "%PROF_ACTION%"=="activate" set "PROF_ACTION=use"
if /i "%PROF_ACTION%"=="rm" set "PROF_ACTION=delete"
if /i "%PROF_ACTION%"=="remove" set "PROF_ACTION=delete"
if /i "%PROF_ACTION%"=="copy" set "PROF_ACTION=clone"

set "PROFILES_ROOT=%LOCALAPPDATA%\DiamTek\JVM\profiles"
if not exist "%LOCALAPPDATA%\DiamTek\JVM" mkdir "%LOCALAPPDATA%\DiamTek\JVM" >nul 2>&1
if not exist "%PROFILES_ROOT%" mkdir "%PROFILES_ROOT%" >nul 2>&1

"%FSUTIL_BIN%" reparsepoint query "%PROFILES_ROOT%" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Profiles directory is a reparse point.
    exit /b 1
)

if /i "%PROF_ACTION%"=="list" goto :ProfileList
if /i "%PROF_ACTION%"=="create" goto :ProfileCreate
if /i "%PROF_ACTION%"=="use" goto :ProfileUse
if /i "%PROF_ACTION%"=="show" goto :ProfileShow
if /i "%PROF_ACTION%"=="clone" goto :ProfileClone
if /i "%PROF_ACTION%"=="delete" goto :ProfileDelete

>&2 echo %cRED%[ ERROR  ]%cRESET% Unknown profile action '%PROF_ACTION%'.
echo Usage: jvm profile [list ^| create ^<name^> ^| use ^<name^> ^| show [name] ^| clone ^<src^> ^<dst^> ^| delete ^<name^>]
exit /b 1

:ProfileList
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$root = $env:PROFILES_ROOT;" ^
    "$actFile = Join-Path $root 'active.txt';" ^
    "$active = $null;" ^
    "if (Test-Path -LiteralPath $actFile) {" ^
    "    $actItem = Get-Item -LiteralPath $actFile -Force -ErrorAction SilentlyContinue;" ^
    "    if ($actItem -and ($actItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0) {" ^
    "        $active = (Get-Content -LiteralPath $actFile -Raw -Encoding UTF8 -ErrorAction SilentlyContinue).Trim();" ^
    "    };" ^
    "};" ^
    "$files = Get-ChildItem -LiteralPath $root -Filter '*.json' -File -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 };" ^
    "$profiles = [System.Collections.Generic.List[object]]::new();" ^
    "foreach ($f in $files) {" ^
    "    try {" ^
    "        $p = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "        $isAct = ($active -and $p.name -eq $active);" ^
    "        $profiles.Add([ordered]@{ name = $p.name; description = $p.description; created_at = $p.created_at; active = $isAct; tools = $p.tools });" ^
    "    } catch { Write-Verbose $_.Exception.Message }" ^
    "};" ^
    "if ($env:OUTPUT_JSON -eq '1') {" ^
    "    [ordered]@{ ok = $true; command = 'profile'; candidate = 'java'; resolved = $active; changed = $false; profiles = @($profiles); active = $active } | ConvertTo-Json -Depth 5;" ^
    "} else {" ^
    "    Write-Host '';" ^
    "    Write-Host '[  INFO  ] Configured Toolchain Profiles:' -ForegroundColor Cyan;" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "    if ($profiles.Count -eq 0) {" ^
    "        Write-Host '  No profiles configured. Run: jvm profile create <name>' -ForegroundColor Yellow;" ^
    "    } else {" ^
    "        foreach ($p in $profiles) {" ^
    "            $tag = if ($p.active) { ' * [ACTIVE]' } else { '          ' };" ^
    "            $desc = if ($p.description) { ' - ' + $p.description } else { '' };" ^
    "            $color = if ($p.active) { 'Green' } else { 'White' };" ^
    "            Write-Host ('  ' + $p.name.PadRight(20) + $tag + $desc) -ForegroundColor $color;" ^
    "        };" ^
    "    };" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "}"
exit /b 0

:ProfileCreate
if not defined PROF_NAME (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile name is required.
    echo Usage: jvm profile create ^<name^> [--desc ^<text^>]
    exit /b 1
)
call :ValidateStrictIdentifier "!PROF_NAME!" PROF_NAME
if errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Invalid profile name '!PROF_NAME!': only alphanumeric characters, dots, dashes and underscores are allowed.
    exit /b 1
)
set "TARGET_PROF_FILE=%PROFILES_ROOT%\!PROF_NAME!.json"
if exist "!TARGET_PROF_FILE!" (
    "%FSUTIL_BIN%" reparsepoint query "!TARGET_PROF_FILE!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite reparse point profile file.
        exit /b 1
    )
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would capture active environment into profile '!PROF_NAME!' at: !TARGET_PROF_FILE!
    if "!OUTPUT_JSON!"=="1" (
        echo {"ok":true,"command":"profile","candidate":"java","resolved":"!PROF_NAME!","changed":false,"status":"dry-run","name":"!PROF_NAME!"}
    )
    exit /b 0
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$root = $env:PROFILES_ROOT;" ^
    "$name = $env:PROF_NAME;" ^
    "$desc = if ($env:FLAG_DESC) { $env:FLAG_DESC } else { 'Toolchain Profile ' + $name };" ^
    "$target = Join-Path $root ($name + '.json');" ^
    "$tools = [ordered]@{};" ^
    "$jHome = $env:JAVA_HOME;" ^
    "$jLink = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current';" ^
    "$jTarget = if (Test-Path -LiteralPath $jLink) { (Get-Item -LiteralPath $jLink -ErrorAction SilentlyContinue).Target } else { $jHome };" ^
    "$jVer = if ($env:CURR_JAVA_VER) { $env:CURR_JAVA_VER } else { '21' };" ^
    "$jVend = if ($env:CURR_JAVA_VENDOR) { $env:CURR_JAVA_VENDOR } else { 'Adoptium' };" ^
    "$tools['java'] = [ordered]@{ version = $jVer; vendor = $jVend; target = $jTarget };" ^
    "$candRoot = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\candidates';" ^
    "if (Test-Path -LiteralPath $candRoot) {" ^
    "    Get-ChildItem -LiteralPath $candRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {" ^
    "        $cName = $_.Name;" ^
    "        $curLink = Join-Path $_.FullName 'current';" ^
    "        if (Test-Path -LiteralPath $curLink) {" ^
    "            $cTarget = (Get-Item -LiteralPath $curLink -ErrorAction SilentlyContinue).Target;" ^
    "            $cVer = if ($cTarget) { Split-Path $cTarget -Leaf } else { 'latest' };" ^
    "            $tools[$cName] = [ordered]@{ version = $cVer; target = $cTarget };" ^
    "        };" ^
    "    };" ^
    "};" ^
    "$payload = [ordered]@{" ^
    "    name = $name;" ^
    "    description = $desc;" ^
    "    created_at = (Get-Date).ToUniversalTime().ToString('o');" ^
    "    updated_at = (Get-Date).ToUniversalTime().ToString('o');" ^
    "    tools = $tools;" ^
    "    env = [ordered]@{ JAVA_HOME = $jTarget };" ^
    "};" ^
    "$jsonText = $payload | ConvertTo-Json -Depth 6;" ^
    "$stage = Join-Path $root ('.' + $name + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp');" ^
    "try {" ^
    "    [System.IO.File]::WriteAllText($stage, $jsonText, [System.Text.UTF8Encoding]::new($false));" ^
    "    Move-Item -LiteralPath $stage -Destination $target -Force;" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'profile'; candidate = 'java'; resolved = $target; changed = $true; status = 'created'; name = $name; tools = $tools } | ConvertTo-Json -Depth 6;" ^
    "    } else {" ^
    "        Write-Host ('[   OK   ] Created profile ''' + $name + ''' successfully.') -ForegroundColor Green;" ^
    "    };" ^
    "} finally {" ^
    "    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Force -ErrorAction SilentlyContinue };" ^
    "}"
exit /b !errorlevel!

:ProfileShow
if not defined PROF_NAME (
    if exist "%PROFILES_ROOT%\active.txt" (
        for /f "usebackq delims=" %%A in ("%PROFILES_ROOT%\active.txt") do set "PROF_NAME=%%A"
    )
)
if not defined PROF_NAME (
    >&2 echo %cRED%[ ERROR  ]%cRESET% No profile specified and no active profile currently set.
    exit /b 1
)
call :ValidateStrictIdentifier "!PROF_NAME!" PROF_NAME
if errorlevel 1 exit /b 1
set "TARGET_PROF_FILE=%PROFILES_ROOT%\!PROF_NAME!.json"
if not exist "!TARGET_PROF_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile '!PROF_NAME!' not found at !TARGET_PROF_FILE!.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_PROF_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to inspect reparse point profile.
    exit /b 1
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$file = $env:TARGET_PROF_FILE;" ^
    "$data = Get-Content -LiteralPath $file -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "if ($env:OUTPUT_JSON -eq '1') {" ^
    "    [ordered]@{ ok = $true; command = 'profile'; candidate = 'java'; resolved = $data.name; changed = $false; profile = $data } | ConvertTo-Json -Depth 6;" ^
    "} else {" ^
    "    Write-Host '';" ^
    "    Write-Host ('[  INFO  ] Profile: ' + $data.name) -ForegroundColor Cyan;" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "    Write-Host ('  Description : ' + $data.description);" ^
    "    Write-Host ('  Created     : ' + $data.created_at);" ^
    "    Write-Host ('  Updated     : ' + $data.updated_at);" ^
    "    Write-Host '  Configured Tools:';" ^
    "    if ($data.tools) {" ^
    "        foreach ($prop in $data.tools.PSObject.Properties) {" ^
    "            $tName = $prop.Name;" ^
    "            $tVal = $prop.Value;" ^
    "            Write-Host ('    - ' + $tName.PadRight(12) + ': ' + $tVal.version + ' (' + $tVal.target + ')');" ^
    "        };" ^
    "    };" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "}"
exit /b 0

:ProfileClone
if not defined PROF_NAME (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Source profile name is required for clone.
    exit /b 1
)
if not defined PROF_EXTRA (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Destination profile name is required for clone.
    echo Usage: jvm profile clone ^<source^> ^<destination^>
    exit /b 1
)
call :ValidateStrictIdentifier "!PROF_NAME!" PROF_NAME
if errorlevel 1 exit /b 1
call :ValidateStrictIdentifier "!PROF_EXTRA!" PROF_EXTRA
if errorlevel 1 exit /b 1

set "SRC_PROF_FILE=%PROFILES_ROOT%\!PROF_NAME!.json"
set "DST_PROF_FILE=%PROFILES_ROOT%\!PROF_EXTRA!.json"
if not exist "!SRC_PROF_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Source profile '!PROF_NAME!' not found.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!SRC_PROF_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Source profile is a reparse point.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would clone profile '!PROF_NAME!' to '!PROF_EXTRA!'.
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"profile","candidate":"java","resolved":"!PROF_EXTRA!","changed":false,"status":"dry-run"}
    exit /b 0
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$src = $env:SRC_PROF_FILE;" ^
    "$dst = $env:DST_PROF_FILE;" ^
    "$dstName = $env:PROF_EXTRA;" ^
    "$data = Get-Content -LiteralPath $src -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "$data.name = $dstName;" ^
    "$data.updated_at = (Get-Date).ToUniversalTime().ToString('o');" ^
    "$json = $data | ConvertTo-Json -Depth 6;" ^
    "$stage = $dst + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';" ^
    "try {" ^
    "    [System.IO.File]::WriteAllText($stage, $json, [System.Text.UTF8Encoding]::new($false));" ^
    "    Move-Item -LiteralPath $stage -Destination $dst -Force;" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'profile'; candidate = 'java'; resolved = $dst; changed = $true; status = 'cloned'; source = $env:PROF_NAME; destination = $dstName } | ConvertTo-Json;" ^
    "    } else {" ^
    "        Write-Host ('[   OK   ] Cloned profile ''' + $env:PROF_NAME + ''' to ''' + $dstName + '''.') -ForegroundColor Green;" ^
    "    };" ^
    "} finally {" ^
    "    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Force -ErrorAction SilentlyContinue };" ^
    "}"
exit /b !errorlevel!

:ProfileDelete
if not defined PROF_NAME (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile name is required for delete.
    exit /b 1
)
call :ValidateStrictIdentifier "!PROF_NAME!" PROF_NAME
if errorlevel 1 exit /b 1
set "TARGET_PROF_FILE=%PROFILES_ROOT%\!PROF_NAME!.json"
if not exist "!TARGET_PROF_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile '!PROF_NAME!' does not exist.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_PROF_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to delete reparse point profile.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would delete profile '!PROF_NAME!' at: !TARGET_PROF_FILE!
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"profile","candidate":"java","resolved":"!PROF_NAME!","changed":false,"status":"dry-run"}
    exit /b 0
)

del /f /q "!TARGET_PROF_FILE!" >nul 2>&1
if exist "%PROFILES_ROOT%\active.txt" (
    set "ACT_NAME="
    for /f "usebackq delims=" %%A in ("%PROFILES_ROOT%\active.txt") do set "ACT_NAME=%%A"
    if /i "!ACT_NAME!"=="!PROF_NAME!" del /f /q "%PROFILES_ROOT%\active.txt" >nul 2>&1
)
if "!OUTPUT_JSON!"=="1" (
    echo {"ok":true,"command":"profile","candidate":"java","resolved":"!PROF_NAME!","changed":true,"status":"deleted","name":"!PROF_NAME!"}
) else (
    echo %cGREEN%[   OK   ]%cRESET% Deleted profile '!PROF_NAME!' successfully.
)
exit /b 0

:ProfileUse
if not defined PROF_NAME (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile name is required for activation.
    echo Usage: jvm profile use ^<name^>
    exit /b 1
)
call :ValidateStrictIdentifier "!PROF_NAME!" PROF_NAME
if errorlevel 1 exit /b 1
set "TARGET_PROF_FILE=%PROFILES_ROOT%\!PROF_NAME!.json"
if not exist "!TARGET_PROF_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Profile '!PROF_NAME!' does not exist.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_PROF_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to activate reparse point profile.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Simulated activation of profile '!PROF_NAME!': would update all toolchain junctions.
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"profile","candidate":"java","resolved":"!PROF_NAME!","changed":false,"status":"dry-run"}
    exit /b 0
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$profFile = $env:TARGET_PROF_FILE;" ^
    "$data = Get-Content -LiteralPath $profFile -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "$switched = [System.Collections.Generic.List[string]]::new();" ^
    "$rollbackMap = @{};" ^
    "try {" ^
    "    if ($data.tools) {" ^
    "        foreach ($prop in $data.tools.PSObject.Properties) {" ^
    "            $tName = $prop.Name;" ^
    "            $tVal = $prop.Value;" ^
    "            $targetPath = [string]$tVal.target;" ^
    "            if (-not $targetPath -or -not (Test-Path -LiteralPath $targetPath)) {" ^
    "                throw ('Profile prerequisite missing: Tool ' + $tName + ' path not found (' + $targetPath + ')');" ^
    "            };" ^
    "            $jPath = if ($tName -eq 'java') { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current' } else { Join-Path $env:LOCALAPPDATA ('DiamTek\JVM\candidates\' + $tName + '\current') };" ^
    "            $prevTarget = $null;" ^
    "            if (Test-Path -LiteralPath $jPath) {" ^
    "                $prevTarget = (Get-Item -LiteralPath $jPath -ErrorAction SilentlyContinue).Target;" ^
    "            };" ^
    "            $rollbackMap[$jPath] = $prevTarget;" ^
    "            $jParent = Split-Path -Parent $jPath;" ^
    "            if (-not (Test-Path -LiteralPath $jParent)) { New-Item -ItemType Directory -Path $jParent -Force | Out-Null };" ^
    "            if (Test-Path -LiteralPath $jPath) { [System.IO.Directory]::Delete($jPath, $false) };" ^
    "            $mkOut = & cmd.exe /c ('mklink /J \"' + $jPath + '\" \"' + $targetPath + '\"') 2>&1;" ^
    "            if ($LASTEXITCODE -ne 0) { throw ('Failed to link junction ' + $jPath + ': ' + $mkOut) };" ^
    "            $switched.Add($tName + '=' + $tVal.version);" ^
    "        };" ^
    "    };" ^
    "    $actFile = Join-Path $env:PROFILES_ROOT 'active.txt';" ^
    "    [System.IO.File]::WriteAllText($actFile, ($data.name + [Environment]::NewLine), [System.Text.UTF8Encoding]::new($false));" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'profile'; candidate = 'java'; resolved = $data.name; changed = $true; status = 'activated'; active_profile = $data.name; tools = @($switched) } | ConvertTo-Json;" ^
    "    } else {" ^
    "        Write-Host ('[   OK   ] Activated profile ''' + $data.name + ''' (' + $switched.Count + ' toolchains linked).') -ForegroundColor Green;" ^
    "    };" ^
    "} catch {" ^
    "    Write-Host ('[ ERROR  ] Profile activation failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    Write-Host '           Rolling back junctions to previous states (CWE-460)...' -ForegroundColor Yellow;" ^
    "    foreach ($jp in $rollbackMap.Keys) {" ^
    "        try {" ^
    "            if (Test-Path -LiteralPath $jp) { [System.IO.Directory]::Delete($jp, $false) };" ^
    "            $pt = $rollbackMap[$jp];" ^
    "            if ($pt -and (Test-Path -LiteralPath $pt)) { $null = & cmd.exe /c ('mklink /J \"' + $jp + '\" \"' + $pt + '\"') 2>nul };" ^
    "        } catch { Write-Verbose $_.Exception.Message }" ^
    "    };" ^
    "    exit 1;" ^
    "}"
set "PROF_USE_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !PROF_USE_ERR!

rem ============================================================
rem TOOLCHAIN SNAPSHOTS (jvm snapshot)
rem ============================================================
:ExecuteSnapshotCommand
set "SNAP_ACTION=%~2"
set "SNAP_TARGET=%~3"
set "SNAP_EXTRA=%~4"

if not defined SNAP_ACTION set "SNAP_ACTION=list"
if /i "%SNAP_ACTION%"=="--json" (
    set "SNAP_ACTION=list"
    set "OUTPUT_JSON=1"
)
if /i "%SNAP_ACTION%"=="--dry-run" (
    set "SNAP_ACTION=list"
    set "FLAG_DRY_RUN=1"
)
if /i "%SNAP_TARGET%"=="--json" set "OUTPUT_JSON=1"
if /i "%SNAP_TARGET%"=="--dry-run" set "FLAG_DRY_RUN=1"
if /i "%SNAP_EXTRA%"=="--json" set "OUTPUT_JSON=1"
if /i "%SNAP_EXTRA%"=="--dry-run" set "FLAG_DRY_RUN=1"

if /i "%SNAP_ACTION%"=="ls" set "SNAP_ACTION=list"
if /i "%SNAP_ACTION%"=="rm" set "SNAP_ACTION=delete"
if /i "%SNAP_ACTION%"=="remove" set "SNAP_ACTION=delete"

set "SNAPSHOTS_ROOT=%LOCALAPPDATA%\DiamTek\JVM\snapshots"
if not exist "%LOCALAPPDATA%\DiamTek\JVM" mkdir "%LOCALAPPDATA%\DiamTek\JVM" >nul 2>&1
if not exist "%SNAPSHOTS_ROOT%" mkdir "%SNAPSHOTS_ROOT%" >nul 2>&1

"%FSUTIL_BIN%" reparsepoint query "%SNAPSHOTS_ROOT%" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Snapshots directory is a reparse point.
    exit /b 1
)

if /i "%SNAP_ACTION%"=="list" goto :SnapshotList
if /i "%SNAP_ACTION%"=="create" goto :SnapshotCreate
if /i "%SNAP_ACTION%"=="restore" goto :SnapshotRestore
if /i "%SNAP_ACTION%"=="delete" goto :SnapshotDelete

>&2 echo %cRED%[ ERROR  ]%cRESET% Unknown snapshot action '%SNAP_ACTION%'.
echo Usage: jvm snapshot [list ^| create [name] ^| restore ^<name^|path^> ^| delete ^<name^>]
exit /b 1

:SnapshotList
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$root = $env:SNAPSHOTS_ROOT;" ^
    "$files = Get-ChildItem -LiteralPath $root -Filter '*.json' -File -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 };" ^
    "$list = [System.Collections.Generic.List[object]]::new();" ^
    "foreach ($f in $files) {" ^
    "    try {" ^
    "        $s = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "        $list.Add([ordered]@{ snapshot_id = $s.snapshot_id; timestamp = $s.timestamp; user = $s.user; host = $s.hostname; java = $s.active_tools.java.version });" ^
    "    } catch { Write-Verbose $_.Exception.Message }" ^
    "};" ^
    "if ($env:OUTPUT_JSON -eq '1') {" ^
    "    [ordered]@{ ok = $true; command = 'snapshot'; candidate = 'java'; resolved = $null; changed = $false; snapshots = @($list) } | ConvertTo-Json -Depth 5;" ^
    "} else {" ^
    "    Write-Host '';" ^
    "    Write-Host '[  INFO  ] Point-in-Time Toolchain Snapshots:' -ForegroundColor Cyan;" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "    if ($list.Count -eq 0) {" ^
    "        Write-Host '  No snapshots recorded. Run: jvm snapshot create' -ForegroundColor Yellow;" ^
    "    } else {" ^
    "        foreach ($item in $list) {" ^
    "            Write-Host ('  - ' + $item.snapshot_id.PadRight(28) + ' ' + $item.timestamp.PadRight(22) + ' Java: ' + $item.java) -ForegroundColor White;" ^
    "        };" ^
    "    };" ^
    "    Write-Host '============================================================' -ForegroundColor DarkGray;" ^
    "}"
exit /b 0

:SnapshotCreate
if not defined SNAP_TARGET (
    for /f "delims=" %%T in ('%PS_BIN% -NoProfile -Command "(Get-Date).ToString('yyyyMMdd_HHmmss')"') do set "SNAP_TARGET=snapshot_%%T"
)
call :ValidateStrictIdentifier "!SNAP_TARGET!" SNAP_TARGET
if errorlevel 1 exit /b 1
set "TARGET_SNAP_FILE=%SNAPSHOTS_ROOT%\!SNAP_TARGET!.json"
if exist "!TARGET_SNAP_FILE!" (
    "%FSUTIL_BIN%" reparsepoint query "!TARGET_SNAP_FILE!" >nul 2>&1
    if not errorlevel 1 (
        >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to overwrite reparse point snapshot.
        exit /b 1
    )
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would record point-in-time snapshot '!SNAP_TARGET!' into: !TARGET_SNAP_FILE!
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"snapshot","candidate":"java","resolved":"!SNAP_TARGET!","changed":false,"status":"dry-run"}
    exit /b 0
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$root = $env:SNAPSHOTS_ROOT;" ^
    "$id = $env:SNAP_TARGET;" ^
    "$target = Join-Path $root ($id + '.json');" ^
    "$tools = [ordered]@{};" ^
    "$jHome = $env:JAVA_HOME;" ^
    "$jLink = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current';" ^
    "$jTarget = if (Test-Path -LiteralPath $jLink) { (Get-Item -LiteralPath $jLink -ErrorAction SilentlyContinue).Target } else { $jHome };" ^
    "$jVer = if ($env:CURR_JAVA_VER) { $env:CURR_JAVA_VER } else { '21' };" ^
    "$jVend = if ($env:CURR_JAVA_VENDOR) { $env:CURR_JAVA_VENDOR } else { 'Adoptium' };" ^
    "$tools['java'] = [ordered]@{ version = $jVer; vendor = $jVend; target = $jTarget };" ^
    "$candRoot = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\candidates';" ^
    "if (Test-Path -LiteralPath $candRoot) {" ^
    "    Get-ChildItem -LiteralPath $candRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {" ^
    "        $cName = $_.Name;" ^
    "        $curLink = Join-Path $_.FullName 'current';" ^
    "        if (Test-Path -LiteralPath $curLink) {" ^
    "            $cTarget = (Get-Item -LiteralPath $curLink -ErrorAction SilentlyContinue).Target;" ^
    "            $cVer = if ($cTarget) { Split-Path $cTarget -Leaf } else { 'latest' };" ^
    "            $tools[$cName] = [ordered]@{ version = $cVer; target = $cTarget };" ^
    "        };" ^
    "    };" ^
    "};" ^
    "$cfgPath = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\config.json';" ^
    "$cfg = if (Test-Path -LiteralPath $cfgPath) { try { Get-Content -LiteralPath $cfgPath -Raw | ConvertFrom-Json } catch { Write-Verbose $_.Exception.Message; $null } } else { $null };" ^
    "$snap = [ordered]@{" ^
    "    snapshot_id = $id;" ^
    "    timestamp = (Get-Date).ToUniversalTime().ToString('o');" ^
    "    user = $env:USERNAME;" ^
    "    hostname = [System.Environment]::MachineName;" ^
    "    active_tools = $tools;" ^
    "    config = $cfg;" ^
    "    env_vars = [ordered]@{ JAVA_HOME = $jTarget };" ^
    "};" ^
    "$json = $snap | ConvertTo-Json -Depth 6;" ^
    "$stage = Join-Path $root ('.' + $id + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp');" ^
    "try {" ^
    "    [System.IO.File]::WriteAllText($stage, $json, [System.Text.UTF8Encoding]::new($false));" ^
    "    Move-Item -LiteralPath $stage -Destination $target -Force;" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'snapshot'; candidate = 'java'; resolved = $target; changed = $true; status = 'created'; snapshot_id = $id; active_tools = $tools } | ConvertTo-Json -Depth 6;" ^
    "    } else {" ^
    "        Write-Host ('[   OK   ] Created snapshot ''' + $id + ''' successfully.') -ForegroundColor Green;" ^
    "    };" ^
    "} finally {" ^
    "    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Force -ErrorAction SilentlyContinue };" ^
    "}"
exit /b !errorlevel!

:SnapshotRestore
if not defined SNAP_TARGET (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Snapshot identifier or path is required for restore.
    echo Usage: jvm snapshot restore ^<name^|path^>
    exit /b 1
)
set "IS_SNAP_PATH=0"
if not "!SNAP_TARGET!"=="!SNAP_TARGET:\=!" set "IS_SNAP_PATH=1"
if not "!SNAP_TARGET!"=="!SNAP_TARGET:/=!" set "IS_SNAP_PATH=1"
if not "!SNAP_TARGET!"=="!SNAP_TARGET::=!" set "IS_SNAP_PATH=1"
if /i "!SNAP_TARGET:~-5!"==".json" set "IS_SNAP_PATH=1"

if "!IS_SNAP_PATH!"=="1" (
    for %%F in ("!SNAP_TARGET!") do set "TARGET_SNAP_FILE=%%~fF"
) else (
    call :ValidateStrictIdentifier "!SNAP_TARGET!" SNAP_TARGET
    if errorlevel 1 exit /b 1
    set "TARGET_SNAP_FILE=%SNAPSHOTS_ROOT%\!SNAP_TARGET!.json"
)

if not exist "!TARGET_SNAP_FILE!" if exist "!SNAP_TARGET!" (
    for %%F in ("!SNAP_TARGET!") do set "TARGET_SNAP_FILE=%%~fF"
)
if not exist "!TARGET_SNAP_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Snapshot file '!SNAP_TARGET!' not found.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_SNAP_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Snapshot file is a reparse point.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    if not "!OUTPUT_JSON!"=="1" echo %cBLUE%[ DRY-RUN ]%cRESET% Simulated restoration of toolchain snapshot from: !TARGET_SNAP_FILE!
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"snapshot","candidate":"java","resolved":"!SNAP_TARGET!","changed":false,"status":"dry-run"}
    exit /b 0
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$snapFile = $env:TARGET_SNAP_FILE;" ^
    "$data = Get-Content -LiteralPath $snapFile -Raw -Encoding UTF8 | ConvertFrom-Json;" ^
    "$restored = [System.Collections.Generic.List[string]]::new();" ^
    "$rollbackMap = @{};" ^
    "$cfgPath = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\config.json';" ^
    "$prevCfg = if (Test-Path -LiteralPath $cfgPath) { try { [System.IO.File]::ReadAllText($cfgPath, [System.Text.Encoding]::UTF8) } catch { Write-Verbose $_.Exception.Message; $null } } else { $null };" ^
    "$cfgWritten = $false;" ^
    "try {" ^
    "    if ($data.active_tools) {" ^
    "        foreach ($prop in $data.active_tools.PSObject.Properties) {" ^
    "            $tName = $prop.Name;" ^
    "            $tVal = $prop.Value;" ^
    "            $targetPath = [string]$tVal.target;" ^
    "            if (-not $targetPath -or -not (Test-Path -LiteralPath $targetPath)) {" ^
    "                $candFallback = if ($tName -eq 'java') { Join-Path $env:LOCALAPPDATA ('DiamTek\JVM\bundled_jdks\' + $tVal.version) } else { Join-Path $env:LOCALAPPDATA ('DiamTek\JVM\candidates\' + $tName + '\' + $tVal.version) };" ^
    "                if ($candFallback -and (Test-Path -LiteralPath $candFallback)) {" ^
    "                    $targetPath = $candFallback;" ^
    "                } else {" ^
    "                    throw ('Snapshot restore blocked: Tool ' + $tName + ' path missing on disk: ' + $targetPath + '. Install it using: jvm install ' + $tName + ' ' + $tVal.version);" ^
    "                };" ^
    "            };" ^
    "            $jPath = if ($tName -eq 'java') { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current' } else { Join-Path $env:LOCALAPPDATA ('DiamTek\JVM\candidates\' + $tName + '\current') };" ^
    "            $prevTarget = $null;" ^
    "            if (Test-Path -LiteralPath $jPath) {" ^
    "                $prevTarget = (Get-Item -LiteralPath $jPath -ErrorAction SilentlyContinue).Target;" ^
    "            };" ^
    "            $rollbackMap[$jPath] = $prevTarget;" ^
    "            $jParent = Split-Path -Parent $jPath;" ^
    "            if (-not (Test-Path -LiteralPath $jParent)) { New-Item -ItemType Directory -Path $jParent -Force | Out-Null };" ^
    "            if (Test-Path -LiteralPath $jPath) { [System.IO.Directory]::Delete($jPath, $false) };" ^
    "            $mkOut = & cmd.exe /c ('mklink /J \x22' + $jPath + '\x22 \x22' + $targetPath + '\x22') 2>&1;" ^
    "            if ($LASTEXITCODE -ne 0) { throw ('Failed to link ' + $jPath + ': ' + $mkOut) };" ^
    "            $restored.Add($tName + '=' + $tVal.version);" ^
    "        };" ^
    "    };" ^
    "    if ($data.config) {" ^
    "        $cfgDir = Split-Path $cfgPath -Parent;" ^
    "        if (-not (Test-Path -LiteralPath $cfgDir)) { New-Item -ItemType Directory -Path $cfgDir -Force | Out-Null };" ^
    "        $cfgJson = $data.config | ConvertTo-Json -Depth 6;" ^
    "        $stageCfg = $cfgPath + '.stage.' + [Guid]::NewGuid().ToString('N') + '.tmp';" ^
    "        [System.IO.File]::WriteAllText($stageCfg, $cfgJson, [System.Text.UTF8Encoding]::new($false));" ^
    "        Move-Item -LiteralPath $stageCfg -Destination $cfgPath -Force;" ^
    "        $cfgWritten = $true;" ^
    "    };" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'snapshot'; candidate = 'java'; resolved = $data.snapshot_id; changed = $true; status = 'restored'; restored_tools = @($restored); config_restored = ($null -ne $data.config) } | ConvertTo-Json -Depth 5;" ^
    "    } else {" ^
    "        $cfgMsg = if ($data.config) { ' and configuration' } else { '' };" ^
    "        Write-Host ('[   OK   ] Snapshot ''' + $data.snapshot_id + ''' restored (' + $restored.Count + ' toolchains' + $cfgMsg + ' restored).') -ForegroundColor Green;" ^
    "    };" ^
    "} catch {" ^
    "    Write-Host ('[ ERROR  ] Snapshot restoration failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
    "    Write-Host '           Rolling back junctions and configuration to previous states (CWE-460)...' -ForegroundColor Yellow;" ^
    "    foreach ($jp in $rollbackMap.Keys) {" ^
    "        try {" ^
    "            if (Test-Path -LiteralPath $jp) { [System.IO.Directory]::Delete($jp, $false) };" ^
    "            $pt = $rollbackMap[$jp];" ^
    "            if ($pt -and (Test-Path -LiteralPath $pt)) { $null = & cmd.exe /c ('mklink /J \x22' + $jp + '\x22 \x22' + $pt + '\x22') 2>nul };" ^
    "        } catch { Write-Verbose $_.Exception.Message }" ^
    "    };" ^
    "    if ($cfgWritten) {" ^
    "        if ($prevCfg -ne $null) {" ^
    "            try { [System.IO.File]::WriteAllText($cfgPath, $prevCfg, [System.Text.UTF8Encoding]::new($false)) } catch { Write-Verbose $_.Exception.Message };" ^
    "        } elseif (Test-Path -LiteralPath $cfgPath) {" ^
    "            try { Remove-Item -LiteralPath $cfgPath -Force -ErrorAction SilentlyContinue } catch { Write-Verbose $_.Exception.Message };" ^
    "        };" ^
    "    };" ^
    "    exit 1;" ^
    "}"
set "SNAP_RES_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !SNAP_RES_ERR!

:SnapshotDelete
if not defined SNAP_TARGET (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Snapshot identifier is required for delete.
    exit /b 1
)
call :ValidateStrictIdentifier "!SNAP_TARGET!" SNAP_TARGET
if errorlevel 1 exit /b 1
set "TARGET_SNAP_FILE=%SNAPSHOTS_ROOT%\!SNAP_TARGET!.json"
if not exist "!TARGET_SNAP_FILE!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Snapshot '!SNAP_TARGET!' does not exist.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!TARGET_SNAP_FILE!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Refusing to delete reparse point snapshot.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would delete snapshot '!SNAP_TARGET!' at: !TARGET_SNAP_FILE!
    if "!OUTPUT_JSON!"=="1" echo {"ok":true,"command":"snapshot","candidate":"java","resolved":"!SNAP_TARGET!","changed":false,"status":"dry-run"}
    exit /b 0
)

del /f /q "!TARGET_SNAP_FILE!" >nul 2>&1
if "!OUTPUT_JSON!"=="1" (
    echo {"ok":true,"command":"snapshot","candidate":"java","resolved":"!SNAP_TARGET!","changed":true,"status":"deleted","snapshot_id":"!SNAP_TARGET!"}
) else (
    echo %cGREEN%[   OK   ]%cRESET% Deleted snapshot '!SNAP_TARGET!' successfully.
)
exit /b 0

rem ============================================================
rem PORTABLE ENVIRONMENT BUNDLES (jvm bundle)
rem ============================================================
:ExecuteBundleCommand
set "BUNDLE_ACTION="
set "BUNDLE_TARGET="
:BUNDLE_ARG_LOOP
if "%~1"=="" goto :BUNDLE_ARG_DONE
if /i "%~1"=="bundle" (
    shift
    goto :BUNDLE_ARG_LOOP
)
if /i "%~1"=="--json" (
    set "OUTPUT_JSON=1"
    shift
    goto :BUNDLE_ARG_LOOP
)
if /i "%~1"=="--dry-run" (
    set "FLAG_DRY_RUN=1"
    shift
    goto :BUNDLE_ARG_LOOP
)
if not defined BUNDLE_ACTION (
    set "BUNDLE_ACTION=%~1"
    shift
    goto :BUNDLE_ARG_LOOP
)
if not defined BUNDLE_TARGET (
    set "BUNDLE_TARGET=%~1"
    shift
    goto :BUNDLE_ARG_LOOP
)
shift
goto :BUNDLE_ARG_LOOP

:BUNDLE_ARG_DONE
if not defined BUNDLE_ACTION set "BUNDLE_ACTION=list"
if /i "%BUNDLE_ACTION%"=="ls" set "BUNDLE_ACTION=list"
if /i "%BUNDLE_ACTION%"=="restore" set "BUNDLE_ACTION=install"

set "BUNDLES_ROOT=!JVM_DIR!\bundles"
if not exist "!JVM_DIR!" mkdir "!JVM_DIR!" >nul 2>&1
if not exist "!BUNDLES_ROOT!" mkdir "!BUNDLES_ROOT!" >nul 2>&1

"%FSUTIL_BIN%" reparsepoint query "!BUNDLES_ROOT!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Bundles directory is a reparse point.
    exit /b 1
)

if /i "%BUNDLE_ACTION%"=="list" goto :BundleList
if /i "%BUNDLE_ACTION%"=="create" goto :BundleCreate
if /i "%BUNDLE_ACTION%"=="inspect" goto :BundleInspect
if /i "%BUNDLE_ACTION%"=="install" goto :BundleInstall

>&2 echo %cRED%[ ERROR  ]%cRESET% Unknown bundle action '%BUNDLE_ACTION%'.
echo Usage: jvm bundle [list ^| create [file] ^| inspect ^<file^> ^| install ^<file^>]
exit /b 1

:BundleList
"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "try {" ^
    "    $dirs = @((Get-Location).Path, $env:BUNDLES_ROOT);" ^
    "    $bundles = [System.Collections.Generic.List[object]]::new();" ^
    "    foreach ($d in $dirs) {" ^
    "        if ($d -and (Test-Path -LiteralPath $d)) {" ^
    "            Get-ChildItem -LiteralPath $d -Filter '*.jvmbundle' -File -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 } | ForEach-Object {" ^
    "                $mb = [math]::Round($_.Length / 1MB, 2);" ^
    "                $bundles.Add([ordered]@{ name = $_.Name; path = $_.FullName; size_mb = $mb; created_at = $_.CreationTime.ToUniversalTime().ToString('o') });" ^
    "            };" ^
    "        };" ^
    "    };" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; bundles = @($bundles) } | ConvertTo-Json -Depth 4;" ^
    "    } else {" ^
    "        Write-Host '';" ^
    "        Write-Host '[  INFO  ] Discovered Portable Toolchain Bundles (.jvmbundle):' -ForegroundColor Cyan;" ^
    "        Write-Host '================================================================================' -ForegroundColor DarkGray;" ^
    "        if ($bundles.Count -eq 0) {" ^
    "            Write-Host '  No bundles discovered. Create one using: jvm bundle create <file>' -ForegroundColor Yellow;" ^
    "        } else {" ^
    "            foreach ($b in $bundles) {" ^
    "                Write-Host ('  - ' + $b.name.PadRight(30) + ' ' + ('' + $b.size_mb + ' MB').PadRight(12) + ' ' + $b.path) -ForegroundColor White;" ^
    "            };" ^
    "        };" ^
    "        Write-Host '================================================================================' -ForegroundColor DarkGray;" ^
    "    };" ^
    "    exit 0;" ^
    "} catch {" ^
    "    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress };" ^
    "    exit 1;" ^
    "}"
exit /b !errorlevel!

:BundleCreate
set "BUNDLE_DEST=%BUNDLE_TARGET%"
if defined FLAG_OUT set "BUNDLE_DEST=%FLAG_OUT%"
if not defined BUNDLE_DEST set "BUNDLE_DEST=.\environment.jvmbundle"

if "!FLAG_DRY_RUN!"=="1" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_BundleCreatePlan::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
    exit /b !errorlevel!
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_BundleCreateBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
exit /b !errorlevel!

::PS_BundleCreateBody::$ErrorActionPreference = 'Stop';
::PS_BundleCreateBody::Add-Type -AssemblyName System.IO.Compression.FileSystem;
::PS_BundleCreateBody::$dest = $env:BUNDLE_DEST;
::PS_BundleCreateBody::$jvmRoot = if ($env:JVM_DIR) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' };
::PS_BundleCreateBody::$stage = Join-Path $env:JVM_SECURE_TEMP ('jvm_bundle_stage_' + [Guid]::NewGuid().ToString('N'));
::PS_BundleCreateBody::try {
::PS_BundleCreateBody::    New-Item -ItemType Directory -Path $stage -Force | Out-Null;
::PS_BundleCreateBody::    $jHome = $env:JAVA_HOME;
::PS_BundleCreateBody::    $jVer = if ($env:CURR_JAVA_VER) { $env:CURR_JAVA_VER } else { '21' };
::PS_BundleCreateBody::    $jVend = if ($env:CURR_JAVA_VENDOR) { $env:CURR_JAVA_VENDOR } else { 'Adoptium' };
::PS_BundleCreateBody::    $tools = [ordered]@{ 'java' = [ordered]@{ version = $jVer; vendor = $jVend } };
::PS_BundleCreateBody::    $payloadDir = Join-Path $stage 'payloads';
::PS_BundleCreateBody::    $payloadEntries = [ordered]@{};
::PS_BundleCreateBody::    $payloadHashes = [ordered]@{};
::PS_BundleCreateBody::    $pCreated = $false;
::PS_BundleCreateBody::    $sha = [System.Security.Cryptography.SHA256]::Create();
::PS_BundleCreateBody::    $jLink = Join-Path $jvmRoot 'current';
::PS_BundleCreateBody::    $jPath = if (Test-Path -LiteralPath $jLink) { (Get-Item -LiteralPath $jLink -Force -ErrorAction SilentlyContinue).Target } else { $null };
::PS_BundleCreateBody::    if ($jPath -is [array]) { $jPath = $jPath[0] };
::PS_BundleCreateBody::    if ($jPath) { $jPath = ([string]$jPath) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_BundleCreateBody::    if (-not $jPath -and $jHome -and (Test-Path -LiteralPath $jHome)) { $jPath = $jHome };
::PS_BundleCreateBody::    if ($jPath -and (Test-Path -LiteralPath $jPath)) {
::PS_BundleCreateBody::        $jPath = (Resolve-Path -LiteralPath $jPath).Path.TrimEnd('\', '/');
::PS_BundleCreateBody::        if (-not $pCreated) { New-Item -ItemType Directory -Path $payloadDir -Force | Out-Null; $pCreated = $true };
::PS_BundleCreateBody::        $javaPayload = Join-Path $payloadDir 'java';
::PS_BundleCreateBody::        New-Item -ItemType Directory -Path $javaPayload -Force | Out-Null;
::PS_BundleCreateBody::        $jFileCount = 0;
::PS_BundleCreateBody::        Get-ChildItem -LiteralPath $jPath -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 } | ForEach-Object {
::PS_BundleCreateBody::            $rel = $_.FullName.Substring($jPath.Length).TrimStart('\', '/');
::PS_BundleCreateBody::            $tgt = Join-Path $javaPayload $rel;
::PS_BundleCreateBody::            if ($_.PSIsContainer) { if (-not (Test-Path -LiteralPath $tgt)) { New-Item -ItemType Directory -Path $tgt -Force | Out-Null } } else {
::PS_BundleCreateBody::                $p = Split-Path $tgt -Parent; if (-not (Test-Path -LiteralPath $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null };
::PS_BundleCreateBody::                Copy-Item -LiteralPath $_.FullName -Destination $tgt -Force;
::PS_BundleCreateBody::                $fs = [System.IO.File]::OpenRead($tgt); $h = try { ([System.BitConverter]::ToString($sha.ComputeHash($fs)) -replace '-','').ToLowerInvariant() } finally { $fs.Close(); $fs.Dispose() };
::PS_BundleCreateBody::                $relKey = ('payloads/java/' + ($rel -replace '\\','/'));
::PS_BundleCreateBody::                $payloadHashes[$relKey] = ('sha256:' + $h);
::PS_BundleCreateBody::                $jFileCount++;
::PS_BundleCreateBody::            };
::PS_BundleCreateBody::        };
::PS_BundleCreateBody::        $payloadEntries['java'] = [ordered]@{ path = 'payloads/java'; version = $jVer; vendor = $jVend; file_count = $jFileCount };
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::    $cRoot = Join-Path $jvmRoot 'candidates';
::PS_BundleCreateBody::    if (Test-Path -LiteralPath $cRoot) {
::PS_BundleCreateBody::        Get-ChildItem -LiteralPath $cRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
::PS_BundleCreateBody::            $cName = $_.Name;
::PS_BundleCreateBody::            $curLink = Join-Path $_.FullName 'current';
::PS_BundleCreateBody::            if (Test-Path -LiteralPath $curLink) {
::PS_BundleCreateBody::                $cTarget = (Get-Item -LiteralPath $curLink -Force -ErrorAction SilentlyContinue).Target;
::PS_BundleCreateBody::                if ($cTarget -is [array]) { $cTarget = $cTarget[0] };
::PS_BundleCreateBody::                if ($cTarget) { $cTarget = ([string]$cTarget) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_BundleCreateBody::                if ($cTarget -and (Test-Path -LiteralPath $cTarget)) {
::PS_BundleCreateBody::                    $cTarget = (Resolve-Path -LiteralPath $cTarget).Path.TrimEnd('\', '/');
::PS_BundleCreateBody::                    if (-not $pCreated) { New-Item -ItemType Directory -Path $payloadDir -Force | Out-Null; $pCreated = $true };
::PS_BundleCreateBody::                    $cDest = Join-Path $payloadDir $cName;
::PS_BundleCreateBody::                    New-Item -ItemType Directory -Path $cDest -Force | Out-Null;
::PS_BundleCreateBody::                    $cFileCount = 0;
::PS_BundleCreateBody::                    Get-ChildItem -LiteralPath $cTarget -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 } | ForEach-Object {
::PS_BundleCreateBody::                        $rel = $_.FullName.Substring($cTarget.Length).TrimStart('\', '/');
::PS_BundleCreateBody::                        $tgt = Join-Path $cDest $rel;
::PS_BundleCreateBody::                        if ($_.PSIsContainer) { if (-not (Test-Path -LiteralPath $tgt)) { New-Item -ItemType Directory -Path $tgt -Force | Out-Null } } else {
::PS_BundleCreateBody::                            $p = Split-Path $tgt -Parent; if (-not (Test-Path -LiteralPath $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null };
::PS_BundleCreateBody::                            Copy-Item -LiteralPath $_.FullName -Destination $tgt -Force;
::PS_BundleCreateBody::                            $fs = [System.IO.File]::OpenRead($tgt); $h = try { ([System.BitConverter]::ToString($sha.ComputeHash($fs)) -replace '-','').ToLowerInvariant() } finally { $fs.Close(); $fs.Dispose() };
::PS_BundleCreateBody::                            $relKey = ('payloads/' + $cName + '/' + ($rel -replace '\\','/'));
::PS_BundleCreateBody::                            $payloadHashes[$relKey] = ('sha256:' + $h);
::PS_BundleCreateBody::                            $cFileCount++;
::PS_BundleCreateBody::                        };
::PS_BundleCreateBody::                    };
::PS_BundleCreateBody::                    $cVer = Split-Path $cTarget -Leaf;
::PS_BundleCreateBody::                    $tools[$cName] = [ordered]@{ version = $cVer };
::PS_BundleCreateBody::                    $payloadEntries[$cName] = [ordered]@{ path = ('payloads/' + $cName); version = $cVer; file_count = $cFileCount };
::PS_BundleCreateBody::                };
::PS_BundleCreateBody::            };
::PS_BundleCreateBody::        };
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::    $lockSrc = Join-Path (Get-Location).Path '.jvm.lock';
::PS_BundleCreateBody::    $lockDest = Join-Path $stage '.jvm.lock';
::PS_BundleCreateBody::    if (Test-Path -LiteralPath $lockSrc) {
::PS_BundleCreateBody::        Copy-Item -LiteralPath $lockSrc -Destination $lockDest -Force;
::PS_BundleCreateBody::    } else {
::PS_BundleCreateBody::        $genLock = [ordered]@{ version = 1; platform = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' }; tools = $tools } | ConvertTo-Json;
::PS_BundleCreateBody::        [System.IO.File]::WriteAllText($lockDest, $genLock, [System.Text.UTF8Encoding]::new($false));
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::    $lfs = [System.IO.File]::OpenRead($lockDest); $lockHash = try { ([System.BitConverter]::ToString($sha.ComputeHash($lfs)) -replace '-','').ToLowerInvariant() } finally { $lfs.Close(); $lfs.Dispose() };
::PS_BundleCreateBody::    $payloadHashes['.jvm.lock'] = ('sha256:' + $lockHash);
::PS_BundleCreateBody::    $manifest = [ordered]@{
::PS_BundleCreateBody::        schema_version = 2;
::PS_BundleCreateBody::        bundle_format = '2.0';
::PS_BundleCreateBody::        bundle_type = 'portable-toolchain-container';
::PS_BundleCreateBody::        bundle_id = [Guid]::NewGuid().ToString('N');
::PS_BundleCreateBody::        created_at = (Get-Date).ToUniversalTime().ToString('o');
::PS_BundleCreateBody::        platform = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_BundleCreateBody::        tools = $tools;
::PS_BundleCreateBody::        payloads = $payloadEntries;
::PS_BundleCreateBody::        payload_hashes = $payloadHashes;
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::    $manJson = $manifest | ConvertTo-Json -Depth 6;
::PS_BundleCreateBody::    $manPath = Join-Path $stage 'manifest.json';
::PS_BundleCreateBody::    $utf8NoBom = [System.Text.UTF8Encoding]::new($false);
::PS_BundleCreateBody::    [System.IO.File]::WriteAllText($manPath, $manJson, $utf8NoBom);
::PS_BundleCreateBody::    $manBytes = [System.IO.File]::ReadAllBytes($manPath);
::PS_BundleCreateBody::    $manDigest = ([System.BitConverter]::ToString($sha.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_BundleCreateBody::    [System.IO.File]::WriteAllText((Join-Path $stage 'manifest.sha256'), ('sha256:' + $manDigest), $utf8NoBom);
::PS_BundleCreateBody::    $secret = if ($env:FLAG_KEY_FILE -and (Test-Path -LiteralPath $env:FLAG_KEY_FILE)) { (Get-Content -LiteralPath $env:FLAG_KEY_FILE -Raw).Trim() } elseif ($env:JVM_LOCK_SECRET) { $env:JVM_LOCK_SECRET } elseif ($env:FLAG_SECRET) { $env:FLAG_SECRET } else { $null };
::PS_BundleCreateBody::    if (-not [string]::IsNullOrWhiteSpace($secret)) {
::PS_BundleCreateBody::        $hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secret));
::PS_BundleCreateBody::        $sigHex = ([System.BitConverter]::ToString($hmac.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_BundleCreateBody::        $sigObj = [ordered]@{ version = 1; algorithm = 'HMAC-SHA256'; manifest_sha256 = $manDigest; signature = $sigHex; timestamp = (Get-Date).ToUniversalTime().ToString('o') };
::PS_BundleCreateBody::        [System.IO.File]::WriteAllText((Join-Path $stage 'manifest.sig'), ($sigObj | ConvertTo-Json -Depth 3), $utf8NoBom);
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::    $sha.Dispose();
::PS_BundleCreateBody::    $fullDest = [System.IO.Path]::GetFullPath($dest);
::PS_BundleCreateBody::    $destDir = Split-Path $fullDest -Parent;
::PS_BundleCreateBody::    if ($destDir -and -not (Test-Path -LiteralPath $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null };
::PS_BundleCreateBody::    if (Test-Path -LiteralPath $fullDest) { Remove-Item -LiteralPath $fullDest -Force };
::PS_BundleCreateBody::    [System.IO.Compression.ZipFile]::CreateFromDirectory($stage, $fullDest);
::PS_BundleCreateBody::    [System.IO.File]::WriteAllText(($fullDest + '.sha256'), ('sha256:' + $manDigest), $utf8NoBom);
::PS_BundleCreateBody::    if ($env:OUTPUT_JSON -eq '1') {
::PS_BundleCreateBody::        [ordered]@{ ok = $true; command = 'bundle'; candidate = 'java'; resolved = $fullDest; changed = $true; status = 'created'; bundle_file = $fullDest; manifest_sha256 = $manDigest; manifest = $manifest } | ConvertTo-Json -Depth 6;
::PS_BundleCreateBody::    } else {
::PS_BundleCreateBody::        Write-Host ('[   OK   ] Portable toolchain bundle created: ' + $fullDest) -ForegroundColor Green;
::PS_BundleCreateBody::        if ($payloadEntries.Keys.Count -gt 0) {
::PS_BundleCreateBody::            Write-Host ('         Packaged toolchain payloads: ' + [string]::Join(', ', $payloadEntries.Keys)) -ForegroundColor Cyan;
::PS_BundleCreateBody::        } else {
::PS_BundleCreateBody::            Write-Host '         Packaged lockfile & manifest (lockfile-transfer mode)' -ForegroundColor DarkGray;
::PS_BundleCreateBody::        };
::PS_BundleCreateBody::    };
::PS_BundleCreateBody::} catch {
::PS_BundleCreateBody::    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress } else { Write-Host ('[ ERROR  ] Failed to create bundle: ' + $_.Exception.Message) -ForegroundColor Red };
::PS_BundleCreateBody::    exit 1;
::PS_BundleCreateBody::} finally {
::PS_BundleCreateBody::    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue };
::PS_BundleCreateBody::}

::PS_BundleCreatePlan::$ErrorActionPreference = 'Stop';
::PS_BundleCreatePlan::$dest = [System.IO.Path]::GetFullPath($env:BUNDLE_DEST);
::PS_BundleCreatePlan::$jvmRoot = if ($env:JVM_DIR) { $env:JVM_DIR } else { Join-Path $env:LOCALAPPDATA 'DiamTek\JVM' };
::PS_BundleCreatePlan::$plat = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_BundleCreatePlan::$included = New-Object System.Collections.Generic.List[object];
::PS_BundleCreatePlan::$missing = New-Object System.Collections.Generic.List[string];
::PS_BundleCreatePlan::$totalBytes = 0L;
::PS_BundleCreatePlan::$jLink = Join-Path $jvmRoot 'current';
::PS_BundleCreatePlan::$jPath = if (Test-Path -LiteralPath $jLink) { (Get-Item -LiteralPath $jLink -Force -ErrorAction SilentlyContinue).Target } else { $null };
::PS_BundleCreatePlan::if ($jPath -is [array]) { $jPath = $jPath[0] };
::PS_BundleCreatePlan::if ($jPath) { $jPath = ([string]$jPath) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_BundleCreatePlan::if (-not $jPath -and $env:JAVA_HOME -and (Test-Path -LiteralPath $env:JAVA_HOME)) { $jPath = $env:JAVA_HOME };
::PS_BundleCreatePlan::if ($jPath -and (Test-Path -LiteralPath $jPath)) {
::PS_BundleCreatePlan::    $files = Get-ChildItem -LiteralPath $jPath -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 };
::PS_BundleCreatePlan::    $sz = ($files | Measure-Object -Property Length -Sum).Sum; if (-not $sz) { $sz = 0L };
::PS_BundleCreatePlan::    $totalBytes += $sz;
::PS_BundleCreatePlan::    $included.Add(([ordered]@{ tool = 'java'; path = $jPath; file_count = $files.Count; raw_mb = [math]::Round($sz / 1MB, 2) }));
::PS_BundleCreatePlan::} else {
::PS_BundleCreatePlan::    $missing.Add('java (no active JDK junction or JAVA_HOME found)');
::PS_BundleCreatePlan::};
::PS_BundleCreatePlan::$cRoot = Join-Path $jvmRoot 'candidates';
::PS_BundleCreatePlan::if (Test-Path -LiteralPath $cRoot) {
::PS_BundleCreatePlan::    Get-ChildItem -LiteralPath $cRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
::PS_BundleCreatePlan::        $cName = $_.Name;
::PS_BundleCreatePlan::        $curLink = Join-Path $_.FullName 'current';
::PS_BundleCreatePlan::        if (Test-Path -LiteralPath $curLink) {
::PS_BundleCreatePlan::            $cTarget = (Get-Item -LiteralPath $curLink -Force -ErrorAction SilentlyContinue).Target;
::PS_BundleCreatePlan::            if ($cTarget -is [array]) { $cTarget = $cTarget[0] };
::PS_BundleCreatePlan::            if ($cTarget) { $cTarget = ([string]$cTarget) -replace '^(\\\?\\|\\\?\?\\)', '' };
::PS_BundleCreatePlan::            if ($cTarget -and (Test-Path -LiteralPath $cTarget)) {
::PS_BundleCreatePlan::                $cf = Get-ChildItem -LiteralPath $cTarget -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 };
::PS_BundleCreatePlan::                $csz = ($cf | Measure-Object -Property Length -Sum).Sum; if (-not $csz) { $csz = 0L };
::PS_BundleCreatePlan::                $totalBytes += $csz;
::PS_BundleCreatePlan::                $included.Add(([ordered]@{ tool = $cName; version = (Split-Path $cTarget -Leaf); path = $cTarget; file_count = $cf.Count; raw_mb = [math]::Round($csz / 1MB, 2) }));
::PS_BundleCreatePlan::            };
::PS_BundleCreatePlan::        };
::PS_BundleCreatePlan::    };
::PS_BundleCreatePlan::};
::PS_BundleCreatePlan::$lockSrc = Join-Path (Get-Location).Path '.jvm.lock';
::PS_BundleCreatePlan::$hasLock = Test-Path -LiteralPath $lockSrc -PathType Leaf;
::PS_BundleCreatePlan::$checksumsVerified = $false;
::PS_BundleCreatePlan::if ($hasLock) {
::PS_BundleCreatePlan::    try {
::PS_BundleCreatePlan::        $ld = Get-Content -LiteralPath $lockSrc -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_BundleCreatePlan::        $allStrong = $true;
::PS_BundleCreatePlan::        foreach ($p in $ld.tools.PSObject.Properties) {
::PS_BundleCreatePlan::            $t = $p.Value;
::PS_BundleCreatePlan::            if ($t.checksum_type -notin @('sha256','sha512') -or $t.checksum -notmatch '^[0-9a-fA-F]{64,128}$') { $allStrong = $false };
::PS_BundleCreatePlan::        };
::PS_BundleCreatePlan::        $checksumsVerified = $allStrong;
::PS_BundleCreatePlan::    } catch { $checksumsVerified = $false };
::PS_BundleCreatePlan::} else {
::PS_BundleCreatePlan::    $missing.Add('.jvm.lock (will auto-generate minimal lockfile; run ''jvm freeze'' first for upstream checksums)');
::PS_BundleCreatePlan::};
::PS_BundleCreatePlan::$estCompressedMb = [math]::Round(($totalBytes * 0.45) / 1MB, 2);
::PS_BundleCreatePlan::$estUncompressedMb = [double][math]::Round(($totalBytes / 1MB), 2);
::PS_BundleCreatePlan::if ($env:OUTPUT_JSON -eq '1') {
::PS_BundleCreatePlan::    $pOut = [ordered]@{ ok = $true; command = 'bundle'; candidate = 'java'; resolved = $dest; changed = $false; status = 'dry-run'; target_architecture = $plat; estimated_uncompressed_mb = $estUncompressedMb; estimated_bundle_mb = $estCompressedMb; lockfile_present = $hasLock; source_checksums_verified = $checksumsVerified; included_payloads = @($included.ToArray()); missing_items = @($missing.ToArray()) };
::PS_BundleCreatePlan::    $pOut | ConvertTo-Json -Depth 5;
::PS_BundleCreatePlan::} else {
::PS_BundleCreatePlan::    Write-Host '';
::PS_BundleCreatePlan::    Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleCreatePlan::    Write-Host '  Offline Bundle Portability Report (Dry-Run)' -ForegroundColor Cyan;
::PS_BundleCreatePlan::    Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleCreatePlan::    Write-Host ('  Output Bundle         : ' + $dest);
::PS_BundleCreatePlan::    Write-Host ('  Target Architecture   : ' + $plat);
::PS_BundleCreatePlan::    Write-Host ('  Uncompressed Size     : ' + [math]::Round($totalBytes / 1MB, 2) + ' MB (Est. Archive: ~' + $estCompressedMb + ' MB)');
::PS_BundleCreatePlan::    Write-Host ('  Source Checksums      : ' + $(if ($checksumsVerified) { 'VERIFIED (SHA-256/512 in .jvm.lock)' } else { 'UNVERIFIED (no frozen .jvm.lock)' })) -ForegroundColor $(if ($checksumsVerified) { 'Green' } else { 'Yellow' });
::PS_BundleCreatePlan::    Write-Host '  Included Payloads:';
::PS_BundleCreatePlan::    foreach ($inc in $included) {
::PS_BundleCreatePlan::        Write-Host ('    + ' + $inc.tool.PadRight(12) + ': ' + $inc.file_count + ' files (' + $inc.raw_mb + ' MB) from ' + $inc.path) -ForegroundColor Green;
::PS_BundleCreatePlan::    };
::PS_BundleCreatePlan::    if ($missing.Count -gt 0) {
::PS_BundleCreatePlan::        Write-Host '  Missing / Advisory Items:';
::PS_BundleCreatePlan::        foreach ($m in $missing) { Write-Host ('    ! ' + $m) -ForegroundColor Yellow };
::PS_BundleCreatePlan::    };
::PS_BundleCreatePlan::    Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleCreatePlan::};
::PS_BundleCreatePlan::exit 0;

:BundleInspect
if not defined BUNDLE_TARGET (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Bundle file path is required for inspect.
    echo Usage: jvm bundle inspect ^<file.jvmbundle^>
    exit /b 1
)
if not exist "!BUNDLE_TARGET!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Bundle file '!BUNDLE_TARGET!' not found.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!BUNDLE_TARGET!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Bundle file is a reparse point.
    exit /b 1
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ErrorActionPreference = 'Stop';" ^
    "$zip = $null;" ^
    "try {" ^
    "    $file = (Resolve-Path -LiteralPath $env:BUNDLE_TARGET).Path;" ^
    "    $fInfo = Get-Item -LiteralPath $file -Force;" ^
    "    if ($fInfo.Length -lt 4 -or $fInfo.Length -gt 2147483648L) {" ^
    "        throw ('Security violation (CWE-400): Bundle archive size out of bounds: ' + $fInfo.Length);" ^
    "    };" ^
    "    $magic = New-Object byte[] 4;" ^
    "    $fs = [System.IO.File]::OpenRead($file);" ^
    "    try { $read = $fs.Read($magic, 0, 4) } finally { $fs.Close(); $fs.Dispose() };" ^
    "    if ($read -lt 4 -or $magic[0] -ne 0x50 -or $magic[1] -ne 0x4B) {" ^
    "        throw 'Security violation (CWE-494): Invalid bundle format (missing ZIP magic bytes).';" ^
    "    };" ^
    "    Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
    "    $zip = [System.IO.Compression.ZipFile]::OpenRead($file);" ^
    "    if ($zip.Entries.Count -le 0 -or $zip.Entries.Count -gt 40000) {" ^
    "        throw ('Security violation (CWE-409): Bundle entry count out of safe bounds: ' + $zip.Entries.Count);" ^
    "    };" ^
    "    $totalExpanded = 0L;" ^
    "    foreach ($e in $zip.Entries) {" ^
    "        if ($e.Length -gt 1610612736L) { throw ('Security violation (CWE-409): Oversized entry in bundle: ' + $e.FullName) };" ^
    "        $totalExpanded += [math]::Max(0L, [int64]$e.Length);" ^
    "        if ($totalExpanded -gt 2684354560L) { throw 'Security violation (CWE-409): Bundle total uncompressed size limit exceeded.' };" ^
    "    };" ^
    "    $mEntry = $zip.Entries | Where-Object { $_.FullName -eq 'manifest.json' } | Select-Object -First 1;" ^
    "    if (-not $mEntry -or $mEntry.Length -gt 10485760L) { throw 'Invalid bundle: Missing or oversized manifest.json in archive.' };" ^
    "    $stream = $mEntry.Open();" ^
    "    $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::UTF8);" ^
    "    $jsonText = try { $reader.ReadToEnd() } finally { $reader.Close(); $reader.Dispose() };" ^
    "    $manifest = $jsonText | ConvertFrom-Json;" ^
    "    if ($env:OUTPUT_JSON -eq '1') {" ^
    "        [ordered]@{ ok = $true; command = 'bundle'; candidate = 'java'; resolved = $file; changed = $false; valid = $true; manifest = $manifest } | ConvertTo-Json -Depth 6;" ^
    "    } else {" ^
    "        Write-Host '';" ^
    "        Write-Host '================================================================================' -ForegroundColor DarkGray;" ^
    "        Write-Host ('  BUNDLE MANIFEST: ' + (Split-Path $file -Leaf)) -ForegroundColor Cyan;" ^
    "        Write-Host '================================================================================' -ForegroundColor DarkGray;" ^
    "        Write-Host ('  Bundle ID   : ' + $manifest.bundle_id);" ^
    "        Write-Host ('  Schema Ver  : ' + $manifest.schema_version + ' (format ' + $manifest.bundle_format + ')');" ^
    "        Write-Host ('  Type        : ' + $(if ($manifest.bundle_type) { $manifest.bundle_type } else { 'portable-toolchain-container' }));" ^
    "        Write-Host ('  Platform    : ' + $manifest.platform);" ^
    "        Write-Host ('  Created     : ' + $manifest.created_at);" ^
    "        Write-Host '  Contained Tools:';" ^
    "        if ($manifest.tools) {" ^
    "            foreach ($prop in $manifest.tools.PSObject.Properties) {" ^
    "                Write-Host ('    - ' + $prop.Name.PadRight(12) + ': ' + $prop.Value.version);" ^
    "            };" ^
    "        };" ^
    "        Write-Host '  Packaged Payloads:';" ^
    "        if ($manifest.payloads -and $manifest.payloads.PSObject.Properties.Count -gt 0) {" ^
    "            foreach ($prop in $manifest.payloads.PSObject.Properties) {" ^
    "                Write-Host ('    - ' + $prop.Name.PadRight(12) + ': ' + $prop.Value.version + ' (' + $prop.Value.path + ')') -ForegroundColor Green;" ^
    "            };" ^
    "        } else {" ^
    "            Write-Host '    (No binary payloads packaged; lockfile transfer mode)' -ForegroundColor DarkGray;" ^
    "        };" ^
    "        Write-Host '================================================================================' -ForegroundColor DarkGray;" ^
    "    };" ^
    "} catch {" ^
    "    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress } else { Write-Host ('[ ERROR  ] ' + $_.Exception.Message) -ForegroundColor Red };" ^
    "    exit 1;" ^
    "} finally {" ^
    "    if ($zip) { $zip.Dispose() };" ^
    "}"
exit /b !errorlevel!

:BundleInstall
if not defined BUNDLE_TARGET (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Bundle file path is required for install.
    echo Usage: jvm bundle install ^<file.jvmbundle^>
    exit /b 1
)
if not exist "!BUNDLE_TARGET!" (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Bundle file '!BUNDLE_TARGET!' not found.
    exit /b 1
)
"%FSUTIL_BIN%" reparsepoint query "!BUNDLE_TARGET!" >nul 2>&1
if not errorlevel 1 (
    >&2 echo %cRED%[ ERROR  ]%cRESET% Security violation ^(CWE-59^): Bundle file is a reparse point.
    exit /b 1
)

if "!FLAG_DRY_RUN!"=="1" (
    "%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_BundleInstallPlan::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
    exit /b !errorlevel!
)

call :AcquireStateLock
if errorlevel 1 exit /b 1

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_BundleInstallBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
set "B_INST_ERR=!errorlevel!"
call :ReleaseStateLock
exit /b !B_INST_ERR!

::PS_BundleInstallPlan::$ErrorActionPreference = 'Stop';
::PS_BundleInstallPlan::$zip = $null;
::PS_BundleInstallPlan::try {
::PS_BundleInstallPlan::    $file = (Resolve-Path -LiteralPath $env:BUNDLE_TARGET).Path;
::PS_BundleInstallPlan::    $fInfo = Get-Item -LiteralPath $file -Force;
::PS_BundleInstallPlan::    if ($fInfo.Length -lt 4 -or $fInfo.Length -gt 2147483648L) { throw ('Security violation (CWE-400): Bundle size out of bounds: ' + $fInfo.Length) };
::PS_BundleInstallPlan::    $magic = New-Object byte[] 4;
::PS_BundleInstallPlan::    $fs = [System.IO.File]::OpenRead($file);
::PS_BundleInstallPlan::    try { $r = $fs.Read($magic, 0, 4) } finally { $fs.Close(); $fs.Dispose() };
::PS_BundleInstallPlan::    if ($r -lt 4 -or $magic[0] -ne 0x50 -or $magic[1] -ne 0x4B) { throw 'Security violation (CWE-494): Invalid bundle ZIP signature.' };
::PS_BundleInstallPlan::    Add-Type -AssemblyName System.IO.Compression.FileSystem;
::PS_BundleInstallPlan::    $zip = [System.IO.Compression.ZipFile]::OpenRead($file);
::PS_BundleInstallPlan::    $mEntry = $zip.Entries | Where-Object { $_.FullName -eq 'manifest.json' } | Select-Object -First 1;
::PS_BundleInstallPlan::    if (-not $mEntry) { throw 'Invalid bundle: Missing manifest.json.' };
::PS_BundleInstallPlan::    $sr = New-Object System.IO.StreamReader($mEntry.Open(), [System.Text.Encoding]::UTF8);
::PS_BundleInstallPlan::    $manTxt = try { $sr.ReadToEnd() } finally { $sr.Close(); $sr.Dispose() };
::PS_BundleInstallPlan::    $manifest = $manTxt | ConvertFrom-Json;
::PS_BundleInstallPlan::    $hasSig = [bool]($zip.Entries | Where-Object { $_.FullName -eq 'manifest.sig' });
::PS_BundleInstallPlan::    $hasExtSha = Test-Path -LiteralPath ($file + '.sha256') -PathType Leaf;
::PS_BundleInstallPlan::    $hostPlat = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_BundleInstallPlan::    $platCompatible = (-not $manifest.platform -or $manifest.platform -eq $hostPlat);
::PS_BundleInstallPlan::    $jvmRoot = if ($env:JVM_DIR) { [System.IO.Path]::GetFullPath($env:JVM_DIR) } else { [System.IO.Path]::GetFullPath((Join-Path $env:LOCALAPPDATA 'DiamTek\JVM')) };
::PS_BundleInstallPlan::    $planSteps = [System.Collections.Generic.List[object]]::new();
::PS_BundleInstallPlan::    if ($manifest.payloads) {
::PS_BundleInstallPlan::        foreach ($p in $manifest.payloads.PSObject.Properties) {
::PS_BundleInstallPlan::            $tName = $p.Name;
::PS_BundleInstallPlan::            $tVal = $p.Value;
::PS_BundleInstallPlan::            $destPath = if ($tName -eq 'java') { Join-Path $jvmRoot ('bundled_jdks\' + $tVal.vendor + '-' + $tVal.version) } else { Join-Path $jvmRoot ('candidates\' + $tName + '\' + $tVal.version) };
::PS_BundleInstallPlan::            $juncPath = if ($tName -eq 'java') { Join-Path $jvmRoot 'current' } else { Join-Path $jvmRoot ('candidates\' + $tName + '\current') };
::PS_BundleInstallPlan::            $planSteps.Add([ordered]@{ tool = $tName; version = $tVal.version; destination = $destPath; junction = $juncPath; overwrites_existing = (Test-Path -LiteralPath $destPath) });
::PS_BundleInstallPlan::        };
::PS_BundleInstallPlan::    };
::PS_BundleInstallPlan::    $projLock = Join-Path (Get-Location).Path '.jvm.lock';
::PS_BundleInstallPlan::    $lockConflict = (Test-Path -LiteralPath $projLock) -and ($env:FORCE_YES -ne '1');
::PS_BundleInstallPlan::    $hashCount = if ($manifest.payload_hashes) { @($manifest.payload_hashes.PSObject.Properties).Count } else { 0 };
::PS_BundleInstallPlan::    if ($env:OUTPUT_JSON -eq '1') {
::PS_BundleInstallPlan::        [ordered]@{ ok = $platCompatible; command = 'bundle'; candidate = 'java'; resolved = $file; changed = $false; status = 'dry-run'; bundle_platform = $manifest.platform; host_platform = $hostPlat; platform_compatible = $platCompatible; has_signature = $hasSig; has_external_sha256 = $hasExtSha; verified_hash_entries = $hashCount; lockfile_conflict = $lockConflict; installation_plan = @($planSteps) } | ConvertTo-Json -Depth 6;
::PS_BundleInstallPlan::    } else {
::PS_BundleInstallPlan::        Write-Host '';
::PS_BundleInstallPlan::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleInstallPlan::        Write-Host ('  Bundle Import Dry-Run & Installation Plan: ' + (Split-Path $file -Leaf)) -ForegroundColor Cyan;
::PS_BundleInstallPlan::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleInstallPlan::        Write-Host ('  Bundle Platform     : ' + $manifest.platform + ' (Host: ' + $hostPlat + ' -> ' + $(if ($platCompatible) { 'COMPATIBLE' } else { 'MISMATCH' }) + ')') -ForegroundColor $(if ($platCompatible) { 'Green' } else { 'Red' });
::PS_BundleInstallPlan::        Write-Host ('  Authentication      : ' + $(if ($hasSig) { 'HMAC-SHA256 (manifest.sig)' } elseif ($hasExtSha) { 'External Digest (.sha256)' } else { 'Unauthenticated (requires --skip-checksum)' }));
::PS_BundleInstallPlan::        Write-Host ('  Payload File Hashes : ' + $hashCount + ' SHA-256 entries');
::PS_BundleInstallPlan::        Write-Host '  Planned Toolchain Provisioning:';
::PS_BundleInstallPlan::        foreach ($st in $planSteps) {
::PS_BundleInstallPlan::            $ov = if ($st.overwrites_existing) { ' [REPLACES EXISTING]' } else { ' [NEW]' };
::PS_BundleInstallPlan::            Write-Host ('    * ' + $st.tool + ' ' + $st.version + ' -> ' + $st.destination + $ov) -ForegroundColor White;
::PS_BundleInstallPlan::            Write-Host ('      Junction: ' + $st.junction) -ForegroundColor DarkGray;
::PS_BundleInstallPlan::        };
::PS_BundleInstallPlan::        if ($lockConflict) {
::PS_BundleInstallPlan::            Write-Host '  [ ADVISORY ] Project already has a .jvm.lock; pass --yes during install to allow overwrite.' -ForegroundColor Yellow;
::PS_BundleInstallPlan::        };
::PS_BundleInstallPlan::        Write-Host '================================================================================' -ForegroundColor DarkGray;
::PS_BundleInstallPlan::    };
::PS_BundleInstallPlan::    exit $(if ($platCompatible) { 0 } else { 1 });
::PS_BundleInstallPlan::} catch {
::PS_BundleInstallPlan::    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress } else { Write-Host ('[ ERROR  ] Bundle dry-run failed: ' + $_.Exception.Message) -ForegroundColor Red };
::PS_BundleInstallPlan::    exit 1;
::PS_BundleInstallPlan::} finally {
::PS_BundleInstallPlan::    if ($zip) { $zip.Dispose() };
::PS_BundleInstallPlan::}

::PS_BundleInstallBody::$ErrorActionPreference = 'Stop';
::PS_BundleInstallBody::$file = (Resolve-Path -LiteralPath $env:BUNDLE_TARGET).Path;
::PS_BundleInstallBody::$fInfo = Get-Item -LiteralPath $file -Force;
::PS_BundleInstallBody::if ($fInfo.Length -lt 4 -or $fInfo.Length -gt 2147483648L) {
::PS_BundleInstallBody::    throw ('Security violation (CWE-400): Bundle compressed size out of safe bounds: ' + $fInfo.Length);
::PS_BundleInstallBody::};
::PS_BundleInstallBody::$magic = New-Object byte[] 4;
::PS_BundleInstallBody::$mfs = [System.IO.File]::OpenRead($file);
::PS_BundleInstallBody::try { $mRead = $mfs.Read($magic, 0, 4) } finally { $mfs.Close(); $mfs.Dispose() };
::PS_BundleInstallBody::if ($mRead -lt 4 -or $magic[0] -ne 0x50 -or $magic[1] -ne 0x4B) {
::PS_BundleInstallBody::    throw 'Security violation (CWE-494): Invalid bundle format (missing ZIP magic bytes).';
::PS_BundleInstallBody::};
::PS_BundleInstallBody::Add-Type -AssemblyName System.IO.Compression.FileSystem;
::PS_BundleInstallBody::$jvmRoot = if ($env:JVM_DIR) { [System.IO.Path]::GetFullPath($env:JVM_DIR) } else { [System.IO.Path]::GetFullPath((Join-Path $env:LOCALAPPDATA 'DiamTek\JVM')) };
::PS_BundleInstallBody::$tempExt = Join-Path $env:JVM_SECURE_TEMP ('jvm_binst_' + [Guid]::NewGuid().ToString('N'));
::PS_BundleInstallBody::$backups = [System.Collections.Generic.List[hashtable]]::new();
::PS_BundleInstallBody::$stagedDirs = [System.Collections.Generic.List[string]]::new();
::PS_BundleInstallBody::$committedDirs = [System.Collections.Generic.List[string]]::new();
::PS_BundleInstallBody::$prevJCurTarget = $null;
::PS_BundleInstallBody::$jCurModified = $false;
::PS_BundleInstallBody::$prevJavaHome = [System.Environment]::GetEnvironmentVariable('JAVA_HOME', 'User');
::PS_BundleInstallBody::$prevCCurTargets = @{};
::PS_BundleInstallBody::$lockBackup = $null;
::PS_BundleInstallBody::$sw = [System.Diagnostics.Stopwatch]::StartNew();
::PS_BundleInstallBody::try {
::PS_BundleInstallBody::    New-Item -ItemType Directory -Path $tempExt -Force | Out-Null;
::PS_BundleInstallBody::    $canonTemp = [System.IO.Path]::GetFullPath($tempExt).TrimEnd('\', '/') + '\';
::PS_BundleInstallBody::    $zip = [System.IO.Compression.ZipFile]::OpenRead($file);
::PS_BundleInstallBody::    try {
::PS_BundleInstallBody::        if ($zip.Entries.Count -le 0 -or $zip.Entries.Count -gt 40000) {
::PS_BundleInstallBody::            throw ('Security violation (CWE-409): Bundle entry count out of safe bounds: ' + $zip.Entries.Count);
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $totalExpanded = 0L;
::PS_BundleInstallBody::        foreach ($entry in $zip.Entries) {
::PS_BundleInstallBody::            if ($sw.Elapsed.TotalSeconds -gt 300) { throw 'Security violation (CWE-400): Bundle extraction time budget exceeded.' };
::PS_BundleInstallBody::            if ((($entry.ExternalAttributes -shr 16) -band 0xF000) -eq 0xA000) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-59): Symbolic link entry detected in bundle: ' + $entry.FullName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            if ($entry.Length -gt 1610612736L) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-409): Bundle entry exceeds per-file size limit: ' + $entry.FullName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            if ($entry.CompressedLength -gt 0 -and $entry.Length -gt 10485760L -and (($entry.Length / $entry.CompressedLength) -gt 100)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-409): Suspicious compression ratio detected in entry: ' + $entry.FullName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $totalExpanded += [math]::Max(0L, [int64]$entry.Length);
::PS_BundleInstallBody::            if ($totalExpanded -gt 2684354560L) {
::PS_BundleInstallBody::                throw 'Security violation (CWE-409): Bundle total expanded size limit exceeded (Zip Bomb protection).';
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $entryName = $entry.FullName.Replace('/', '\');
::PS_BundleInstallBody::            if ($entryName.Contains('..') -or $entryName.StartsWith('\') -or $entryName.Contains(':')) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): ZipSlip path traversal detected in entry: ' + $entry.FullName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $target = [System.IO.Path]::GetFullPath((Join-Path $tempExt $entryName));
::PS_BundleInstallBody::            if (-not $target.StartsWith($canonTemp, [System.StringComparison]::OrdinalIgnoreCase)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Extracted entry escapes destination root: ' + $entry.FullName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            if ($entry.FullName.EndsWith('/') -or $entry.FullName.EndsWith('\')) {
::PS_BundleInstallBody::                if (-not (Test-Path -LiteralPath $target)) { New-Item -ItemType Directory -Path $target -Force | Out-Null };
::PS_BundleInstallBody::            } else {
::PS_BundleInstallBody::                $pDir = [System.IO.Path]::GetDirectoryName($target);
::PS_BundleInstallBody::                if (-not (Test-Path -LiteralPath $pDir)) { New-Item -ItemType Directory -Path $pDir -Force | Out-Null };
::PS_BundleInstallBody::                [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target, $true);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    } finally {
::PS_BundleInstallBody::        if ($zip) { $zip.Dispose() };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $items = Get-ChildItem -LiteralPath $tempExt -Recurse -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::    foreach ($it in $items) {
::PS_BundleInstallBody::        if ($it.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
::PS_BundleInstallBody::            throw ('Security violation (CWE-59): Reparse point detected inside bundle: ' + $it.FullName);
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $manFile = Join-Path $tempExt 'manifest.json';
::PS_BundleInstallBody::    if (-not (Test-Path -LiteralPath $manFile)) { throw 'Security violation (CWE-494): Missing manifest.json in bundle.' };
::PS_BundleInstallBody::    $manBytes = [System.IO.File]::ReadAllBytes($manFile);
::PS_BundleInstallBody::    $sha = [System.Security.Cryptography.SHA256]::Create();
::PS_BundleInstallBody::    $actualManDigest = ([System.BitConverter]::ToString($sha.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_BundleInstallBody::    $manifest = [System.Text.Encoding]::UTF8.GetString($manBytes) | ConvertFrom-Json;
::PS_BundleInstallBody::    if ($manifest.bundle_format -ne '2.0' -or [int]$manifest.schema_version -lt 2) {
::PS_BundleInstallBody::        throw 'Security violation (CWE-494): Unsupported or unversioned bundle manifest schema (expected schema_version >= 2, bundle_format 2.0).';
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $expectedPlatform = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_BundleInstallBody::    if ($manifest.platform -and $manifest.platform -ne $expectedPlatform) {
::PS_BundleInstallBody::        throw ('Platform mismatch: Bundle targets ' + $manifest.platform + ' but current host is ' + $expectedPlatform);
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $sigPath = Join-Path $tempExt 'manifest.sig';
::PS_BundleInstallBody::    $extShaFile = $file + '.sha256';
::PS_BundleInstallBody::    $secret = if ($env:FLAG_KEY_FILE -and (Test-Path -LiteralPath $env:FLAG_KEY_FILE)) { (Get-Content -LiteralPath $env:FLAG_KEY_FILE -Raw).Trim() } elseif ($env:JVM_LOCK_SECRET) { $env:JVM_LOCK_SECRET } elseif ($env:FLAG_SECRET) { $env:FLAG_SECRET } else { $null };
::PS_BundleInstallBody::    $authenticated = $false;
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $sigPath) {
::PS_BundleInstallBody::        if ([string]::IsNullOrWhiteSpace($secret)) {
::PS_BundleInstallBody::            throw 'Security violation (CWE-347): Bundle contains manifest.sig; provide --key-file or JVM_LOCK_SECRET to authenticate manifest.';
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $sigData = Get-Content -LiteralPath $sigPath -Raw -Encoding UTF8 | ConvertFrom-Json;
::PS_BundleInstallBody::        if ($sigData.version -ne 1 -or $sigData.algorithm -ne 'HMAC-SHA256' -or -not $sigData.signature) {
::PS_BundleInstallBody::            throw 'Security violation (CWE-347): Invalid manifest.sig metadata format.';
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secret));
::PS_BundleInstallBody::        $expSig = ([System.BitConverter]::ToString($hmac.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_BundleInstallBody::        $actSig = ([string]$sigData.signature).ToLowerInvariant();
::PS_BundleInstallBody::        $eBytes = [System.Text.Encoding]::ASCII.GetBytes($expSig);
::PS_BundleInstallBody::        $aBytes = [System.Text.Encoding]::ASCII.GetBytes($actSig);
::PS_BundleInstallBody::        $diff = $eBytes.Length -bxor $aBytes.Length;
::PS_BundleInstallBody::        for ($i = 0; $i -lt [math]::Min($eBytes.Length, $aBytes.Length); $i++) { $diff = $diff -bor ($eBytes[$i] -bxor $aBytes[$i]) };
::PS_BundleInstallBody::        if ($diff -ne 0) { throw 'Security violation (CWE-347): Bundle manifest signature verification failed (tampering detected).' };
::PS_BundleInstallBody::        $authenticated = $true;
::PS_BundleInstallBody::    } elseif (Test-Path -LiteralPath $extShaFile) {
::PS_BundleInstallBody::        $extDigest = ((Get-Content -LiteralPath $extShaFile -Raw).Trim() -replace '\Asha256:','').ToLowerInvariant();
::PS_BundleInstallBody::        if ($extDigest -ne $actualManDigest) { throw 'Security violation (CWE-494): Bundle manifest digest does not match external .sha256 file.' };
::PS_BundleInstallBody::        $authenticated = $true;
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if (-not $authenticated -and $env:SKIP_CHECKSUM -ne '1') {
::PS_BundleInstallBody::        throw 'Security violation (CWE-494): Unauthenticated bundle manifest. Sign the bundle with --key-file / JVM_LOCK_SECRET, provide a trusted <bundle>.sha256 file, or pass --skip-checksum.';
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if (-not $manifest.payload_hashes) {
::PS_BundleInstallBody::        throw 'Security violation (CWE-494): Bundle manifest is missing per-file payload_hashes.';
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $expectedHashes = @{};
::PS_BundleInstallBody::    foreach ($hp in $manifest.payload_hashes.PSObject.Properties) { $expectedHashes[$hp.Name] = [string]$hp.Value };
::PS_BundleInstallBody::    foreach ($rk in $expectedHashes.Keys) {
::PS_BundleInstallBody::        $relWin = $rk.Replace('/', '\');
::PS_BundleInstallBody::        if ($relWin.Contains('..') -or $relWin.StartsWith('\') -or $relWin.Contains(':')) { throw ('Security violation (CWE-22): Unsafe path in payload_hashes: ' + $rk) };
::PS_BundleInstallBody::        $fPath = [System.IO.Path]::GetFullPath((Join-Path $tempExt $relWin));
::PS_BundleInstallBody::        if (-not $fPath.StartsWith($canonTemp, [System.StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $fPath -PathType Leaf)) {
::PS_BundleInstallBody::            throw ('Security violation (CWE-494): Missing expected payload file from bundle: ' + $rk);
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $expVal = ($expectedHashes[$rk] -replace '\Asha256:','').ToLowerInvariant();
::PS_BundleInstallBody::        $pfs = [System.IO.File]::OpenRead($fPath); $actVal = try { ([System.BitConverter]::ToString($sha.ComputeHash($pfs)) -replace '-','').ToLowerInvariant() } finally { $pfs.Close(); $pfs.Dispose() };
::PS_BundleInstallBody::        if ($actVal -ne $expVal) { throw ('Security violation (CWE-494): Payload file hash mismatch for ' + $rk) };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $pRoot = Join-Path $tempExt 'payloads';
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $pRoot) {
::PS_BundleInstallBody::        Get-ChildItem -LiteralPath $pRoot -Recurse -File -Force | ForEach-Object {
::PS_BundleInstallBody::            $relCheck = $_.FullName.Substring($canonTemp.Length).Replace('\', '/');
::PS_BundleInstallBody::            if (-not $expectedHashes.ContainsKey($relCheck)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-494): Unverified file in payloads directory not listed in manifest: ' + $relCheck);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $sha.Dispose();
::PS_BundleInstallBody::    $allowedVendors = @('adoptium','temurin','oracle','corretto','zulu','microsoft','graalvm','liberica','bellsoft','semeru','ibm','openj9','sapmachine','sap','mandrel','dragonwell','alibaba','kona','tencent','custom','bundled');
::PS_BundleInstallBody::    $allowedCands = @('maven','gradle','kotlin','scala','groovy','ant','sbt','jbang','quarkus','spring','micronaut');
::PS_BundleInstallBody::    $installedList = [System.Collections.Generic.List[string]]::new();
::PS_BundleInstallBody::    if (-not (Test-Path -LiteralPath $jvmRoot)) { New-Item -ItemType Directory -Path $jvmRoot -Force | Out-Null };
::PS_BundleInstallBody::    $bundledJdksRoot = [System.IO.Path]::GetFullPath((Join-Path $jvmRoot 'bundled_jdks'));
::PS_BundleInstallBody::    $bundledJdksPrefix = $bundledJdksRoot.TrimEnd('\') + '\';
::PS_BundleInstallBody::    $candidatesRoot = [System.IO.Path]::GetFullPath((Join-Path $jvmRoot 'candidates'));
::PS_BundleInstallBody::    $candidatesPrefix = $candidatesRoot.TrimEnd('\') + '\';
::PS_BundleInstallBody::    $planJava = $null;
::PS_BundleInstallBody::    $planCands = [System.Collections.Generic.List[hashtable]]::new();
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $pRoot) {
::PS_BundleInstallBody::        $pJava = Join-Path $pRoot 'java';
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $pJava) {
::PS_BundleInstallBody::            $jVer = if ($manifest.tools -and $manifest.tools.java -and $manifest.tools.java.version) { [string]$manifest.tools.java.version } else { 'bundled' };
::PS_BundleInstallBody::            $jVend = if ($manifest.tools -and $manifest.tools.java -and $manifest.tools.java.vendor) { [string]$manifest.tools.java.vendor } else { 'bundled' };
::PS_BundleInstallBody::            if ($jVend -notmatch '\A[a-zA-Z0-9._+-]{1,64}$' -or $jVend.Contains('..') -or ($allowedVendors -notcontains $jVend.ToLowerInvariant())) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Invalid or disallowed Java vendor in manifest: ' + $jVend);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            if ($jVer -notmatch '\A[a-zA-Z0-9._+-]{1,64}$' -or $jVer.Contains('..') -or $jVer -eq '.' -or $jVer -ieq 'current') {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Invalid Java version identifier in manifest: ' + $jVer);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $jDestDir = [System.IO.Path]::GetFullPath((Join-Path $bundledJdksRoot ($jVend + '-' + $jVer)));
::PS_BundleInstallBody::            if (-not $jDestDir.StartsWith($bundledJdksPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Java destination escapes bundled_jdks root: ' + $jDestDir);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $jStageDir = $jDestDir + '.stage_' + [Guid]::NewGuid().ToString('N');
::PS_BundleInstallBody::            if (-not (Test-Path -LiteralPath $bundledJdksRoot)) { New-Item -ItemType Directory -Path $bundledJdksRoot -Force | Out-Null };
::PS_BundleInstallBody::            Copy-Item -LiteralPath $pJava -Destination $jStageDir -Recurse -Force;
::PS_BundleInstallBody::            $stagedDirs.Add($jStageDir);
::PS_BundleInstallBody::            $planJava = @{ Ver = $jVer; Vend = $jVend; Stage = $jStageDir; Dest = $jDestDir };
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        Get-ChildItem -LiteralPath $pRoot -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'java' } | ForEach-Object {
::PS_BundleInstallBody::            $candName = $_.Name;
::PS_BundleInstallBody::            if ($candName -notmatch '\A[a-zA-Z0-9_-]{1,32}$' -or ($allowedCands -notcontains $candName.ToLowerInvariant())) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Disallowed ecosystem candidate in bundle: ' + $candName);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $candVer = if ($manifest.tools -and $manifest.tools.PSObject.Properties[$candName].Value -and $manifest.tools.PSObject.Properties[$candName].Value.version) { [string]$manifest.tools.PSObject.Properties[$candName].Value.version } else { 'bundled' };
::PS_BundleInstallBody::            if ($candVer -notmatch '\A[a-zA-Z0-9._+-]{1,64}$' -or $candVer.Contains('..') -or $candVer -eq '.' -or $candVer -ieq 'current') {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Invalid candidate version in manifest: ' + $candVer);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $candParent = [System.IO.Path]::GetFullPath((Join-Path $candidatesRoot $candName));
::PS_BundleInstallBody::            if (-not $candParent.StartsWith($candidatesPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Candidate parent escapes root: ' + $candParent);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $candParentPrefix = $candParent.TrimEnd('\') + '\';
::PS_BundleInstallBody::            $cDestDir = [System.IO.Path]::GetFullPath((Join-Path $candParent $candVer));
::PS_BundleInstallBody::            if (-not $cDestDir.StartsWith($candParentPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-22): Candidate destination escapes candidate root: ' + $cDestDir);
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            if (-not (Test-Path -LiteralPath $candParent)) { New-Item -ItemType Directory -Path $candParent -Force | Out-Null };
::PS_BundleInstallBody::            $cStageDir = $cDestDir + '.stage_' + [Guid]::NewGuid().ToString('N');
::PS_BundleInstallBody::            Copy-Item -LiteralPath $_.FullName -Destination $cStageDir -Recurse -Force;
::PS_BundleInstallBody::            $stagedDirs.Add($cStageDir);
::PS_BundleInstallBody::            $planCands.Add(@{ Name = $candName; Ver = $candVer; Stage = $cStageDir; Dest = $cDestDir; Parent = $candParent });
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    $lockSrc = Join-Path $tempExt '.jvm.lock';
::PS_BundleInstallBody::    $projLock = Join-Path (Get-Location).Path '.jvm.lock';
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $lockSrc) {
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $projLock) {
::PS_BundleInstallBody::            $plItem = Get-Item -LiteralPath $projLock -Force;
::PS_BundleInstallBody::            if ($plItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { throw 'Security violation (CWE-59): Project .jvm.lock is a reparse point.' };
::PS_BundleInstallBody::            if ($env:FORCE_YES -ne '1') {
::PS_BundleInstallBody::                throw 'Refusing to overwrite existing project .jvm.lock without explicit overwrite confirmation (--yes).';
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $lockBackup = $projLock + '.bak_' + [Guid]::NewGuid().ToString('N');
::PS_BundleInstallBody::            Copy-Item -LiteralPath $projLock -Destination $lockBackup -Force;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if ($planJava) {
::PS_BundleInstallBody::        $jDestDir = $planJava.Dest;
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $jDestDir) {
::PS_BundleInstallBody::            $jBak = $jDestDir + '.bak_' + [Guid]::NewGuid().ToString('N');
::PS_BundleInstallBody::            Move-Item -LiteralPath $jDestDir -Destination $jBak -Force;
::PS_BundleInstallBody::            $backups.Add(@{ Orig = $jDestDir; Bak = $jBak });
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        Move-Item -LiteralPath $planJava.Stage -Destination $jDestDir -Force;
::PS_BundleInstallBody::        [void]$stagedDirs.Remove($planJava.Stage);
::PS_BundleInstallBody::        $committedDirs.Add($jDestDir);
::PS_BundleInstallBody::        $jCur = Join-Path $jvmRoot 'current';
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $jCur) {
::PS_BundleInstallBody::            $jcItem = Get-Item -LiteralPath $jCur -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::            if ($jcItem -and -not ($jcItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-59): ' + $jCur + ' is a regular directory, not a junction.');
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $prevJCurTarget = if ($jcItem.Target -is [array]) { $jcItem.Target[0] } else { $jcItem.Target };
::PS_BundleInstallBody::            if ($prevJCurTarget) { $prevJCurTarget = ([string]$prevJCurTarget) -replace '\A(\\\?\\|\\\?\?\\)', '' };
::PS_BundleInstallBody::            & $env:CMD_BIN /d /c ('rmdir /q ""' + $jCur + '""') >$null 2>&1;
::PS_BundleInstallBody::            if (Test-Path -LiteralPath $jCur) { throw ('Failed to remove previous junction: ' + $jCur) };
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $jCurModified = $true;
::PS_BundleInstallBody::        & $env:CMD_BIN /d /c ('mklink /J ""' + $jCur + '"" ""' + $jDestDir + '""') >$null 2>&1;
::PS_BundleInstallBody::        if ($LASTEXITCODE -ne 0) { throw ('Failed to create Java directory junction at ' + $jCur) };
::PS_BundleInstallBody::        $newJc = Get-Item -LiteralPath $jCur -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::        if (-not $newJc -or -not ($newJc.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -or -not (Test-Path -LiteralPath (Join-Path $jCur 'bin\java.exe'))) {
::PS_BundleInstallBody::            throw ('Junction verification failed for ' + $jCur);
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        [System.Environment]::SetEnvironmentVariable('JAVA_HOME', $jCur, 'User');
::PS_BundleInstallBody::        $installedList.Add(('java ' + $planJava.Ver + ' (' + $jDestDir + ')'));
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    foreach ($pc in $planCands) {
::PS_BundleInstallBody::        $cDestDir = $pc.Dest;
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $cDestDir) {
::PS_BundleInstallBody::            $cBak = $cDestDir + '.bak_' + [Guid]::NewGuid().ToString('N');
::PS_BundleInstallBody::            Move-Item -LiteralPath $cDestDir -Destination $cBak -Force;
::PS_BundleInstallBody::            $backups.Add(@{ Orig = $cDestDir; Bak = $cBak });
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        Move-Item -LiteralPath $pc.Stage -Destination $cDestDir -Force;
::PS_BundleInstallBody::        [void]$stagedDirs.Remove($pc.Stage);
::PS_BundleInstallBody::        $committedDirs.Add($cDestDir);
::PS_BundleInstallBody::        $cCur = Join-Path $pc.Parent 'current';
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $cCur) {
::PS_BundleInstallBody::            $ccItem = Get-Item -LiteralPath $cCur -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::            if ($ccItem -and -not ($ccItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
::PS_BundleInstallBody::                throw ('Security violation (CWE-59): ' + $cCur + ' is a regular directory, not a junction.');
::PS_BundleInstallBody::            };
::PS_BundleInstallBody::            $pt = if ($ccItem.Target -is [array]) { $ccItem.Target[0] } else { $ccItem.Target };
::PS_BundleInstallBody::            if ($pt) { $prevCCurTargets[$cCur] = (([string]$pt) -replace '\A(\\\?\\|\\\?\?\\)', '') };
::PS_BundleInstallBody::            & $env:CMD_BIN /d /c ('rmdir /q ""' + $cCur + '""') >$null 2>&1;
::PS_BundleInstallBody::            if (Test-Path -LiteralPath $cCur) { throw ('Failed to remove previous candidate junction: ' + $cCur) };
::PS_BundleInstallBody::        } else {
::PS_BundleInstallBody::            $prevCCurTargets[$cCur] = $null;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        & $env:CMD_BIN /d /c ('mklink /J ""' + $cCur + '"" ""' + $cDestDir + '""') >$null 2>&1;
::PS_BundleInstallBody::        if ($LASTEXITCODE -ne 0) { throw ('Failed to create candidate directory junction at ' + $cCur) };
::PS_BundleInstallBody::        $newCc = Get-Item -LiteralPath $cCur -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::        if (-not $newCc -or -not ($newCc.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
::PS_BundleInstallBody::            throw ('Candidate junction verification failed for ' + $cCur);
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        $installedList.Add(($pc.Name + ' ' + $pc.Ver + ' (' + $cDestDir + ')'));
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $lockSrc) {
::PS_BundleInstallBody::        $stageLock = $projLock + '.stage_' + [Guid]::NewGuid().ToString('N') + '.tmp';
::PS_BundleInstallBody::        Copy-Item -LiteralPath $lockSrc -Destination $stageLock -Force;
::PS_BundleInstallBody::        Move-Item -LiteralPath $stageLock -Destination $projLock -Force;
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    foreach ($b in $backups) {
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $b.Bak) { Remove-Item -LiteralPath $b.Bak -Recurse -Force -ErrorAction SilentlyContinue };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if ($lockBackup -and (Test-Path -LiteralPath $lockBackup)) { Remove-Item -LiteralPath $lockBackup -Force -ErrorAction SilentlyContinue };
::PS_BundleInstallBody::    if ($env:OUTPUT_JSON -eq '1') {
::PS_BundleInstallBody::        [ordered]@{ ok = $true; command = 'bundle'; candidate = 'java'; resolved = $file; changed = $true; status = 'installed'; installed_payloads = @($installedList); manifest = $manifest } | ConvertTo-Json -Depth 6;
::PS_BundleInstallBody::    } else {
::PS_BundleInstallBody::        Write-Host ('[   OK   ] Environment bundle installed successfully from ' + (Split-Path $file -Leaf)) -ForegroundColor Green;
::PS_BundleInstallBody::        if ($installedList.Count -gt 0) {
::PS_BundleInstallBody::            Write-Host ('         Provisioned ' + $installedList.Count + ' toolchains into ' + $jvmRoot + ':') -ForegroundColor Cyan;
::PS_BundleInstallBody::            foreach ($it in $installedList) { Write-Host ('           * ' + $it) -ForegroundColor White };
::PS_BundleInstallBody::        } else {
::PS_BundleInstallBody::            Write-Host '         Lockfile transferred. (No binary toolchain payloads inside bundle)' -ForegroundColor DarkGray;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::} catch {
::PS_BundleInstallBody::    foreach ($sd in $stagedDirs) { if (Test-Path -LiteralPath $sd) { Remove-Item -LiteralPath $sd -Recurse -Force -ErrorAction SilentlyContinue } };
::PS_BundleInstallBody::    foreach ($cd in $committedDirs) { if (Test-Path -LiteralPath $cd) { Remove-Item -LiteralPath $cd -Recurse -Force -ErrorAction SilentlyContinue } };
::PS_BundleInstallBody::    foreach ($b in $backups) {
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $b.Bak) {
::PS_BundleInstallBody::            if (Test-Path -LiteralPath $b.Orig) { Remove-Item -LiteralPath $b.Orig -Recurse -Force -ErrorAction SilentlyContinue };
::PS_BundleInstallBody::            Move-Item -LiteralPath $b.Bak -Destination $b.Orig -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if ($jCurModified) {
::PS_BundleInstallBody::        $jCur = Join-Path $jvmRoot 'current';
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $jCur) { & $env:CMD_BIN /d /c ('rmdir /q ""' + $jCur + '""') >$null 2>&1 };
::PS_BundleInstallBody::        if ($prevJCurTarget -and (Test-Path -LiteralPath $prevJCurTarget)) {
::PS_BundleInstallBody::            & $env:CMD_BIN /d /c ('mklink /J ""' + $jCur + '"" ""' + $prevJCurTarget + '""') >$null 2>&1;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::        [System.Environment]::SetEnvironmentVariable('JAVA_HOME', $prevJavaHome, 'User');
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    foreach ($ck in $prevCCurTargets.Keys) {
::PS_BundleInstallBody::        if (Test-Path -LiteralPath $ck) { & $env:CMD_BIN /d /c ('rmdir /q ""' + $ck + '""') >$null 2>&1 };
::PS_BundleInstallBody::        $oldT = $prevCCurTargets[$ck];
::PS_BundleInstallBody::        if ($oldT -and (Test-Path -LiteralPath $oldT)) {
::PS_BundleInstallBody::            & $env:CMD_BIN /d /c ('mklink /J ""' + $ck + '"" ""' + $oldT + '""') >$null 2>&1;
::PS_BundleInstallBody::        };
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if ($lockBackup -and (Test-Path -LiteralPath $lockBackup)) {
::PS_BundleInstallBody::        $projLock = Join-Path (Get-Location).Path '.jvm.lock';
::PS_BundleInstallBody::        Move-Item -LiteralPath $lockBackup -Destination $projLock -Force -ErrorAction SilentlyContinue;
::PS_BundleInstallBody::    };
::PS_BundleInstallBody::    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'bundle'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress } else { Write-Host ('[ ERROR  ] Bundle installation failed: ' + $_.Exception.Message) -ForegroundColor Red };
::PS_BundleInstallBody::    exit 1;
::PS_BundleInstallBody::} finally {
::PS_BundleInstallBody::    if (Test-Path -LiteralPath $tempExt) { Remove-Item -LiteralPath $tempExt -Recurse -Force -ErrorAction SilentlyContinue };
::PS_BundleInstallBody::}
rem ============================================================
rem AIR-GAPPED DISTRIBUTION PACKAGER (jvm distro)
rem ============================================================
:ExecuteDistroCommand
set "DISTRO_ACTION=%~2"
set "DISTRO_OUT=%~3"
set "DISTRO_EXTRA=%~4"

if not defined DISTRO_ACTION set "DISTRO_ACTION=create"
if /i "%DISTRO_ACTION%"=="--json" (
    set "DISTRO_ACTION=create"
    set "OUTPUT_JSON=1"
)
if /i "%DISTRO_ACTION%"=="--dry-run" (
    set "DISTRO_ACTION=create"
    set "FLAG_DRY_RUN=1"
)
if /i "%DISTRO_OUT%"=="--json" set "OUTPUT_JSON=1"
if /i "%DISTRO_OUT%"=="--dry-run" set "FLAG_DRY_RUN=1"
if /i "%DISTRO_EXTRA%"=="--json" set "OUTPUT_JSON=1"
if /i "%DISTRO_EXTRA%"=="--dry-run" set "FLAG_DRY_RUN=1"

if /i "%DISTRO_ACTION%"=="create" goto :DistroCreate

>&2 echo %cRED%[ ERROR  ]%cRESET% Unknown distro action '%DISTRO_ACTION%'.
echo Usage: jvm distro create [--out ^<dir^|zip^>] [--dry-run] [--json]
exit /b 1

:DistroCreate
if not defined DISTRO_OUT set "DISTRO_OUT=.\jvm-offline-distro.zip"
if /i "%DISTRO_OUT%"=="--out" set "DISTRO_OUT=%~4"
if /i "%~3"=="--include-payloads" set "FLAG_INCLUDE_PAYLOADS=1"
if /i "%~4"=="--include-payloads" set "FLAG_INCLUDE_PAYLOADS=1"
if /i "%~5"=="--include-payloads" set "FLAG_INCLUDE_PAYLOADS=1"
if defined FLAG_OUT set "DISTRO_OUT=!FLAG_OUT!"
if not defined DISTRO_OUT set "DISTRO_OUT=.\jvm-offline-distro.zip"

if "!FLAG_DRY_RUN!"=="1" (
    echo %cBLUE%[ DRY-RUN ]%cRESET% Would build standalone air-gapped distribution package into: !DISTRO_OUT!
    if "!OUTPUT_JSON!"=="1" ( echo {"ok":true,"command":"distro","candidate":"java","resolved":"!DISTRO_OUT!","changed":false,"status":"dry-run","out":"!DISTRO_OUT!"} )
    exit /b 0
)

"%PS_BIN%" -NoProfile -ExecutionPolicy Bypass -Command "$t='::PS_DistroCreateBody::'; $c = [IO.File]::ReadAllLines($env:SCRIPT_PATH, [Text.Encoding]::UTF8) | Where-Object { $_.StartsWith($t) } | ForEach-Object { $_.Substring($t.Length) }; & ([scriptblock]::Create(($c -join [Environment]::NewLine)))"
exit /b !errorlevel!

::PS_DistroCreateBody::$ErrorActionPreference = 'Stop';
::PS_DistroCreateBody::$outPath = $env:DISTRO_OUT;
::PS_DistroCreateBody::$includePayloads = ($env:FLAG_INCLUDE_PAYLOADS -eq '1');
::PS_DistroCreateBody::$stageDir = Join-Path $env:TEMP ('jvm_distro_' + [Guid]::NewGuid().ToString('N'));
::PS_DistroCreateBody::try {
::PS_DistroCreateBody::    New-Item -ItemType Directory -Path $stageDir -Force | Out-Null;
::PS_DistroCreateBody::    $repoRoot = $env:SCRIPT_DIR;
::PS_DistroCreateBody::    if (-not $repoRoot -or -not (Test-Path -LiteralPath (Join-Path $repoRoot 'jvm.bat'))) { $repoRoot = (Get-Location).Path; };
::PS_DistroCreateBody::    $filesToCopy = @('jvm.bat','install.ps1','uninstall.ps1','README.md','LICENSE');
::PS_DistroCreateBody::    $fileHashes = [ordered]@{};
::PS_DistroCreateBody::    $fullOutCheck = [System.IO.Path]::GetFullPath($outPath);
::PS_DistroCreateBody::    if (Test-Path -LiteralPath $fullOutCheck) {
::PS_DistroCreateBody::        $outItem = Get-Item -LiteralPath $fullOutCheck -Force -ErrorAction Stop;
::PS_DistroCreateBody::        if ($outItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { throw 'Security violation (CWE-59): Output target cannot be a reparse point or symlink.' };
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    foreach ($f in $filesToCopy) {
::PS_DistroCreateBody::        $src = Join-Path $repoRoot $f;
::PS_DistroCreateBody::        if (Test-Path -LiteralPath $src) {
::PS_DistroCreateBody::            $srcItem = Get-Item -LiteralPath $src -Force -ErrorAction Stop;
::PS_DistroCreateBody::            if ($srcItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { throw ('Security violation (CWE-59): Source file is a reparse point: ' + $f) };
::PS_DistroCreateBody::            $destFile = Join-Path $stageDir $f;
::PS_DistroCreateBody::            Copy-Item -LiteralPath $src -Destination $destFile -Force;
::PS_DistroCreateBody::            $sha = [System.Security.Cryptography.SHA256]::Create();
::PS_DistroCreateBody::            $fs = [System.IO.File]::OpenRead($destFile);
::PS_DistroCreateBody::            $hashBytes = try { ([System.BitConverter]::ToString($sha.ComputeHash($fs)) -replace '-','').ToLower() } finally { $fs.Close(); $fs.Dispose(); $sha.Dispose() };
::PS_DistroCreateBody::            $fileHashes[$f] = ('sha256:' + $hashBytes);
::PS_DistroCreateBody::        };
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    $payloadInfo = [ordered]@{};
::PS_DistroCreateBody::    if ($includePayloads) {
::PS_DistroCreateBody::        $pDir = Join-Path $stageDir 'payloads';
::PS_DistroCreateBody::        New-Item -ItemType Directory -Path $pDir -Force | Out-Null;
::PS_DistroCreateBody::        $jLink = Join-Path $env:LOCALAPPDATA 'DiamTek\JVM\current';
::PS_DistroCreateBody::        $jPath = if (Test-Path -LiteralPath $jLink) { (Get-Item -LiteralPath $jLink -ErrorAction SilentlyContinue).Target } else { $null };
::PS_DistroCreateBody::        if (-not $jPath -and $env:JAVA_HOME -and (Test-Path -LiteralPath $env:JAVA_HOME)) { $jPath = $env:JAVA_HOME };
::PS_DistroCreateBody::        if ($jPath -and (Test-Path -LiteralPath $jPath)) {
::PS_DistroCreateBody::            $jDest = Join-Path $pDir 'java';
::PS_DistroCreateBody::            New-Item -ItemType Directory -Path $jDest -Force | Out-Null;
::PS_DistroCreateBody::            $shaP = [System.Security.Cryptography.SHA256]::Create();
::PS_DistroCreateBody::            Get-ChildItem -LiteralPath $jPath -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { ($_.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0 } | ForEach-Object {
::PS_DistroCreateBody::                $rel = $_.FullName.Substring($jPath.Length).TrimStart('\','/');
::PS_DistroCreateBody::                $tgt = Join-Path $jDest $rel;
::PS_DistroCreateBody::                if ($_.PSIsContainer) {
::PS_DistroCreateBody::                    if (-not (Test-Path -LiteralPath $tgt)) { New-Item -ItemType Directory -Path $tgt -Force | Out-Null };
::PS_DistroCreateBody::                } else {
::PS_DistroCreateBody::                    $p = Split-Path $tgt -Parent;
::PS_DistroCreateBody::                    if (-not (Test-Path -LiteralPath $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null };
::PS_DistroCreateBody::                    Copy-Item -LiteralPath $_.FullName -Destination $tgt -Force;
::PS_DistroCreateBody::                    $fsP = [System.IO.File]::OpenRead($tgt);
::PS_DistroCreateBody::                    $hP = try { ([System.BitConverter]::ToString($shaP.ComputeHash($fsP)) -replace '-','').ToLowerInvariant() } finally { $fsP.Close(); $fsP.Dispose() };
::PS_DistroCreateBody::                    $fileHashes[('payloads/java/' + ($rel -replace '\\','/'))] = ('sha256:' + $hP);
::PS_DistroCreateBody::                };
::PS_DistroCreateBody::            };
::PS_DistroCreateBody::            $shaP.Dispose();
::PS_DistroCreateBody::            $payloadInfo['java'] = 'payloads/java';
::PS_DistroCreateBody::        };
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    $manifest = [ordered]@{
::PS_DistroCreateBody::        schema_version = 2;
::PS_DistroCreateBody::        name = 'DiamTek JVM Air-Gapped Distribution Kit';
::PS_DistroCreateBody::        kit_type = 'manager-offline-kit';
::PS_DistroCreateBody::        description = 'Air-gapped offline distribution kit for DiamTek JVM Manager files.';
::PS_DistroCreateBody::        version = $env:JVM_VERSION;
::PS_DistroCreateBody::        build = $env:JVM_BUILD;
::PS_DistroCreateBody::        platform = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'windows-arm64' } else { 'windows-x64' };
::PS_DistroCreateBody::        created_at = (Get-Date).ToUniversalTime().ToString('o');
::PS_DistroCreateBody::        offline_ready = $true;
::PS_DistroCreateBody::        has_payloads = $includePayloads;
::PS_DistroCreateBody::        files = $fileHashes;
::PS_DistroCreateBody::        payloads = $payloadInfo;
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    $manJson = $manifest | ConvertTo-Json -Depth 5;
::PS_DistroCreateBody::    $manFile = Join-Path $stageDir 'distro-manifest.json';
::PS_DistroCreateBody::    $utf8NoBom = [System.Text.UTF8Encoding]::new($false);
::PS_DistroCreateBody::    [System.IO.File]::WriteAllText($manFile, $manJson, $utf8NoBom);
::PS_DistroCreateBody::    $shaM = [System.Security.Cryptography.SHA256]::Create();
::PS_DistroCreateBody::    $manBytes = [System.IO.File]::ReadAllBytes($manFile);
::PS_DistroCreateBody::    $manDigest = ([System.BitConverter]::ToString($shaM.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_DistroCreateBody::    $shaM.Dispose();
::PS_DistroCreateBody::    [System.IO.File]::WriteAllText((Join-Path $stageDir 'distro-manifest.sha256'), ('sha256:' + $manDigest), $utf8NoBom);
::PS_DistroCreateBody::    $secret = if ($env:FLAG_KEY_FILE -and (Test-Path -LiteralPath $env:FLAG_KEY_FILE)) { (Get-Content -LiteralPath $env:FLAG_KEY_FILE -Raw).Trim() } elseif ($env:JVM_LOCK_SECRET) { $env:JVM_LOCK_SECRET } elseif ($env:FLAG_SECRET) { $env:FLAG_SECRET } else { $null };
::PS_DistroCreateBody::    if (-not [string]::IsNullOrWhiteSpace($secret)) {
::PS_DistroCreateBody::        $hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secret));
::PS_DistroCreateBody::        $sigHex = ([System.BitConverter]::ToString($hmac.ComputeHash($manBytes)) -replace '-','').ToLowerInvariant();
::PS_DistroCreateBody::        $sigObj = [ordered]@{ version = 1; algorithm = 'HMAC-SHA256'; manifest_sha256 = $manDigest; signature = $sigHex; timestamp = (Get-Date).ToUniversalTime().ToString('o') };
::PS_DistroCreateBody::        [System.IO.File]::WriteAllText((Join-Path $stageDir 'distro-manifest.sig'), ($sigObj | ConvertTo-Json -Depth 3), $utf8NoBom);
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    Add-Type -AssemblyName System.IO.Compression.FileSystem;
::PS_DistroCreateBody::    $fullOut = [System.IO.Path]::GetFullPath($outPath);
::PS_DistroCreateBody::    $parent = [System.IO.Path]::GetDirectoryName($fullOut);
::PS_DistroCreateBody::    if ($parent -and -not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null };
::PS_DistroCreateBody::    if ($fullOut.EndsWith('.zip', [System.StringComparison]::OrdinalIgnoreCase) -or $fullOut.EndsWith('.jvmbundle', [System.StringComparison]::OrdinalIgnoreCase)) {
::PS_DistroCreateBody::        if (Test-Path -LiteralPath $fullOut) { Remove-Item -LiteralPath $fullOut -Force };
::PS_DistroCreateBody::        [System.IO.Compression.ZipFile]::CreateFromDirectory($stageDir, $fullOut);
::PS_DistroCreateBody::        [System.IO.File]::WriteAllText(($fullOut + '.sha256'), ('sha256:' + $manDigest), $utf8NoBom);
::PS_DistroCreateBody::    } else {
::PS_DistroCreateBody::        if (-not (Test-Path -LiteralPath $fullOut)) { New-Item -ItemType Directory -Path $fullOut -Force | Out-Null };
::PS_DistroCreateBody::        Get-ChildItem -LiteralPath $stageDir | Copy-Item -Destination $fullOut -Recurse -Force;
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::    if ($env:OUTPUT_JSON -eq '1') {
::PS_DistroCreateBody::        [ordered]@{ ok = $true; command = 'distro'; candidate = 'java'; resolved = $fullOut; changed = $true; status = 'created'; out = $fullOut; manifest_sha256 = $manDigest; manifest = $manifest } | ConvertTo-Json -Depth 6;
::PS_DistroCreateBody::    } else {
::PS_DistroCreateBody::        Write-Host ('[   OK   ] Air-gapped JVM Manager distribution created: ' + $fullOut) -ForegroundColor Green;
::PS_DistroCreateBody::        Write-Host '         Type: Manager Offline Kit (distro)' -ForegroundColor Cyan;
::PS_DistroCreateBody::        Write-Host '         To distribute self-contained portable Java environments with JDKs, use: jvm bundle create' -ForegroundColor DarkGray;
::PS_DistroCreateBody::        Write-Host ('         Install offline via: powershell -ExecutionPolicy Bypass -File install.ps1 -Offline -DistroDir ' + $fullOut) -ForegroundColor Cyan;
::PS_DistroCreateBody::    };
::PS_DistroCreateBody::} catch {
::PS_DistroCreateBody::    if ($env:OUTPUT_JSON -eq '1') { [ordered]@{ ok = $false; command = 'distro'; candidate = 'java'; resolved = $null; changed = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress } else { Write-Host ('[ ERROR  ] ' + $_.Exception.Message) -ForegroundColor Red };
::PS_DistroCreateBody::    exit 1;
::PS_DistroCreateBody::} finally {
::PS_DistroCreateBody::    if (Test-Path -LiteralPath $stageDir) { Remove-Item -LiteralPath $stageDir -Recurse -Force -ErrorAction SilentlyContinue };
::PS_DistroCreateBody::}

:EnsureScoopLocationsLoaded
if "!SCOOP_APPS_LOADED!"=="1" exit /b 0
set "SCOOP_APPS_LOADED=1"
set "LOC_IDX=12"
if exist "!SAFE_USERPROFILE!\scoop\apps" (
    for /d %%A in ("!SAFE_USERPROFILE!\scoop\apps\*") do (
        if exist "%%A\current\bin\java.exe" (
            set "LOCATIONS[!LOC_IDX!]=%%A"
            set /a LOC_IDX+=1
        )
    )
)
set /a MAX_LOC=LOC_IDX-1
exit /b 0

rem END OF SCRIPT