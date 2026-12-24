$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$readmePath = Join-Path $root "README.md"
$headerPath = Join-Path $root "images/header.svg"

$requiredRepos = @(
    "WikiGOLF",
    "HEW_ECS",
    "Slinky",
    "CreatorKousien",
    "UnityJam",
    "ONRY_JAM",
    "DesktopOrganizer",
    "GitTooljp",
    "SimpleZipper",
    "downloadEx",
    "boyscout-tajimi"
)

if (-not (Test-Path $readmePath)) {
    throw "README.md not found: $readmePath"
}

if (-not (Test-Path $headerPath)) {
    throw "header.svg not found: $headerPath"
}

$readme = Get-Content -Raw -Encoding UTF8 $readmePath

$images = [Regex]::Matches($readme, 'src="\./([^"]+)"') | ForEach-Object { $_.Groups[1].Value }

if ($images -notcontains "images/header.svg") {
    throw "README does not reference ./images/header.svg"
}

foreach ($image in $images) {
    if (-not (Test-Path (Join-Path $root $image))) {
        throw "README references a missing image: $image"
    }
}

foreach ($repo in $requiredRepos) {
    if ($readme -notmatch ("github\.com/[^/]+/" + [Regex]::Escape($repo))) {
        throw "README is missing required repository reference: $repo"
    }
}

[xml](Get-Content -Raw -Encoding UTF8 $headerPath) | Out-Null

Write-Output "PROFILE_VALID"
