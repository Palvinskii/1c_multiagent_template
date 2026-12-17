[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidatePattern('\A[A-Za-z0-9][A-Za-z0-9_-]{0,79}\z')]
    [string]$Id
)

$ErrorActionPreference = 'Stop'
if ($Id -match '^(CON|PRN|AUX|NUL|COM[0-9]|LPT[0-9])$') {
    throw "Reserved task ID: $Id"
}
$root = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.Parent.FullName
$source = Join-Path $root 'ai/global/workflows/task/template'
$tasks = Join-Path $root 'tasks'
$target = Join-Path $tasks $Id
$required = 'TASK.md','ROADMAP.md','DECISIONS.md'
foreach ($file in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $source $file) -PathType Leaf)) {
        throw "Incomplete task template: $file"
    }
}
if (-not (Test-Path -LiteralPath $tasks)) {
    New-Item -ItemType Directory -Path $tasks | Out-Null
}
if ((Get-Item -LiteralPath $tasks -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
    throw "Expected a regular tasks directory: $tasks"
}
# Reserve the ID exclusively. Never merge into a running task.
New-Item -ItemType Directory -Path $target | Out-Null
foreach ($file in $required) {
    Copy-Item -LiteralPath (Join-Path $source $file) -Destination $target
}
foreach ($role in 'developer','qa') {
    $folder = New-Item -ItemType Directory -Path (Join-Path $target "artifacts/$role")
    New-Item -ItemType File -Path (Join-Path $folder.FullName '.gitkeep') | Out-Null
}
Write-Output (Join-Path $target 'ROADMAP.md')
