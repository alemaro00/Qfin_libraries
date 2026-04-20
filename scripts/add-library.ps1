param(
    [Parameter(Mandatory = $true)]
    [string]$Package,

    [Parameter(Mandatory = $true)]
    [ValidateSet("base", "data-science", "web", "dev-tools")]
    [string]$Group
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$target = Join-Path $repoRoot "requirements/$Group.txt"

if (-not (Test-Path $target)) {
    throw "Requirements file not found: $target"
}

$existing = Get-Content $target |
    ForEach-Object { $_.Trim() } |
    Where-Object { $_ -and -not $_.StartsWith("#") }

$allPackages = @($existing + $Package) |
    Sort-Object -Unique

$header = Get-Content $target |
    Where-Object { $_.Trim().StartsWith("#") }

$final = @()
if ($header.Count -gt 0) {
    $final += $header
}
$final += $allPackages

Set-Content -Path $target -Value $final -Encoding UTF8
Write-Host "Added '$Package' to $target"
