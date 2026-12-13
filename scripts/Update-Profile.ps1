# Run with PowerShell 7. Only the marked fields in the profile are generated.
$ErrorActionPreference = 'Stop'
$readme = Join-Path $PSScriptRoot '../README.md'
$original = Get-Content -LiteralPath $readme -Raw
$fields = @{}

function Get-ProjectFile([string] $Repository, [string] $Path) {
    (Invoke-WebRequest "https://raw.githubusercontent.com/AnthonyPWatts/$Repository/main/$Path" -TimeoutSec 30).Content
}

function Get-ProjectVersion([string] $Text, [string] $Pattern) {
    if ($Text -notmatch $Pattern) { throw "Expected a version matching $Pattern" }
    $Matches[1]
}

function Get-PackageTargets([string[]] $Paths) {
    # Only direct compile/runtime assemblies count. Exclude satellite DLLs and computed compatibility.
    $frameworks = foreach ($path in $Paths) {
        if ($path -match '^(?:lib|ref)/([a-z0-9.-]+)/[^/]+\.dll$') { $Matches[1] }
    }
    if (!$frameworks) { throw 'No target assemblies found in the package.' }
    foreach ($tfm in ($frameworks | Sort-Object -Unique)) {
        switch -Regex ($tfm) {
            '^netstandard(\d+\.\d+)$' { ".NET Standard $($Matches[1])" }
            '^net(\d+\.\d+)$'         { ".NET $($Matches[1])" }
            default                    { $tfm }
        }
    }
}

# Resolve listed stable versions, then read the actual files from each .nupkg without extracting it.
$index = Invoke-RestMethod 'https://api.nuget.org/v3/index.json' -TimeoutSec 30
$search = ($index.resources | Where-Object { $_.'@type' -eq 'SearchQueryService' })[0].'@id'
$sampleSdks = foreach ($library in 'Addressing', 'Countries', 'Currency') {
    $id = "isocodex.$library".ToLowerInvariant()
    $result = Invoke-RestMethod "${search}?q=packageid:$id&prerelease=false&semVerLevel=2.0.0" -TimeoutSec 30
    $version = ($result.data | Where-Object id -eq $id).version
    if ($version -notmatch '^\d+(\.\d+){2,3}$') { throw "Missing stable version for $id" }

    $package = Invoke-WebRequest "https://api.nuget.org/v3-flatcontainer/$id/$version/$id.$version.nupkg" -TimeoutSec 30
    $archive = [IO.Compression.ZipArchive]::new($package.RawContentStream)
    try {
        $targets = (Get-PackageTargets $archive.Entries.FullName) -join ', '
    } finally {
        $archive.Dispose()
    }

    $label = [uri]::EscapeDataString($targets.Replace('-', '--'))
    $badge = "https://img.shields.io/badge/v$version-$label-512BD4?logo=nuget&logoColor=white&labelColor=005a9e"
    $fields[$library] = "[![v$version · $targets]($badge)](https://www.nuget.org/packages/ISOCodex.$library/$version#supportedframeworks-body-tab)"
    Write-Host "ISOCodex.$library $version · $targets"

    $config = Get-ProjectFile "ISOCodex.$library.Docs" global.json | ConvertFrom-Json
    Get-ProjectVersion $config.sdk.version '^(\d+\.\d+\.\d+)$'
}
$fields['sdks'] = ($sampleSdks | Sort-Object -Unique) -join ', '

foreach ($provider in 'sqlserver', 'postgres', 'mysql') {
    $dockerfile = Get-ProjectFile SQLParcel "providers/$provider/Dockerfile"
    $fields[$provider] = Get-ProjectVersion $dockerfile '(?m)^FROM \S+:([0-9.]+)(?:-latest)?\s*$'
}

$lock = Get-ProjectFile Despoilerize package-lock.json | ConvertFrom-Json -AsHashtable
foreach ($tool in 'typescript', 'vite') {
    $fields[$tool] = Get-ProjectVersion $lock.packages["node_modules/$tool"].version '^(\d+\.\d+\.\d+)$'
}

$requirements = Get-ProjectFile imperial-capstone requirements.txt
$fields['python'] = Get-ProjectVersion $requirements 'Validated with 64-bit Python ([0-9.]+)'
$fields['catboost'] = Get-ProjectVersion $requirements '(?m)^catboost==([0-9.]+)\s*$'

# Fail before writing if a source or placeholder is missing. Leave the rest of the file untouched.
$updated = $original
foreach ($key in $fields.Keys) {
    $marker = [regex]"<!-- $key -->.*?<!-- /$key -->"
    if ($marker.Matches($updated).Count -ne 1) { throw "Expected exactly one $key field" }
    $updated = $marker.Replace($updated, "<!-- $key -->$($fields[$key])<!-- /$key -->")
}
if ($updated -cne $original) {
    Set-Content -LiteralPath $readme -Value $updated -NoNewline -Encoding utf8NoBOM
}
