param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("base", "data-science", "web", "dev-tools", "project-template")]
    [string]$Group
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$target = Join-Path $repoRoot "requirements/$Group.txt"

if (-not (Test-Path $target)) {
    throw "Requirements file not found: $target"
}

Write-Host "Installing packages from $target"
pip install -r $target
