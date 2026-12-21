@echo off
setlocal EnableExtensions

REM Use the template root or the directory containing a standalone copy.
pushd "%~dp0" || exit /b 1
for %%I in (".") do if /i "%%~nxI"=="script_templates" (
    cd /d .. || goto :error
)

REM Add agent-specific directories without modifying Bootstrap.
for %%D in (tasks doc\index ai\global\agents ai\global\skills ai\global\standards ai\global\workflows ai\global\tools ai\local\agents ai\local\skills ai\local\standards ai\local\tools ai\local\workflows\task) do (
    if not exist "%%D\" (
        mkdir "%%D" || goto :error
    )
)

REM Create missing documentation files only.
for %%F in (AGENTS.md ai\global\PROJECT_RULES.md doc\PROJECT_SUMMARY.md doc\ARCHITECTURE.md doc\ROADMAP.md doc\DECISIONS.md doc\index\INDEX.md ai\global\COMMON.md ai\global\TEAM.md ai\global\agents\super_architect.md ai\global\agents\designer.md ai\global\agents\developer.md ai\global\agents\micro_architect.md ai\global\agents\qa.md ai\global\agents\validator.md ai\local\COMMON.md ai\local\agents\super_architect.md ai\local\agents\designer.md ai\local\agents\developer.md ai\local\agents\micro_architect.md ai\local\agents\qa.md ai\local\agents\validator.md ai\local\workflows\task\README.md) do (
    if not exist "%%F" (
        type nul > "%%F" || goto :error
    )
)

REM Keep empty directories in Git.
for %%D in (ai\global\skills ai\global\standards ai\global\workflows ai\global\tools ai\local\skills ai\local\standards ai\local\tools) do (
    if not exist "%%D\.gitkeep" type nul > "%%D\.gitkeep" || goto :error
)

echo Agent project structure created successfully.
popd
exit /b 0

:error
echo ERROR: Could not create the agent project structure.
popd
exit /b 1
