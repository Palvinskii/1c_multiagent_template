@echo off
setlocal EnableExtensions

REM Run from the directory containing this script.
pushd "%~dp0" || exit /b 1

REM Add agent-specific directories without modifying Bootstrap.
for %%D in (agents workflows standards) do (
    if not exist "%%D\" (
        mkdir "%%D" || goto :error
    )
)

REM Create missing documentation files only.
for %%F in (AGENTS.md PROJECT_RULES.md PROJECT_SUMMARY.md ARCHITECTURE.md ROADMAP.md DECISIONS.md) do (
    if not exist "%%F" (
        type nul > "%%F" || goto :error
    )
)

echo Agent project structure created successfully.
popd
exit /b 0

:error
echo ERROR: Could not create the agent project structure.
popd
exit /b 1
