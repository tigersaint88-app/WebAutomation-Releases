param(
    [Parameter(Mandatory = $true)]
    [string]$Version,

    [Parameter(Mandatory = $true)]
    [string[]]$Assets
)

$ErrorActionPreference = "Stop"

if ($Version -notmatch '^\d+\.\d+\.\d+$') {
    throw "Version must be a release version such as 1.0.0, got: $Version"
}

$missing = $Assets | Where-Object { -not (Test-Path -LiteralPath $_) }
if ($missing) {
    throw ("Missing assets:`n" + ($missing -join "`n"))
}

$hashFile = Join-Path $PSScriptRoot "..\SHA256SUMS.txt"
$lines = foreach ($asset in $Assets) {
    $item = Get-Item -LiteralPath $asset
    "{0}  {1}" -f (Get-FileHash -LiteralPath $item.FullName -Algorithm SHA256).Hash.ToLowerInvariant(), $item.Name
}
$lines | Set-Content -LiteralPath $hashFile -Encoding ASCII

$tag = "v$Version"
gh release create $tag @Assets $hashFile --title "MARS Web Automation $Version" --generate-notes
if ($LASTEXITCODE -ne 0) {
    throw "gh release create failed with exit code $LASTEXITCODE"
}

Write-Host "Published $tag with $($Assets.Count) asset(s) and SHA256SUMS.txt"
