[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug',
    [switch]$Precompile,
    [string]$TargetFrameworkRootPath
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$vswhere = Join-Path ([Environment]::GetFolderPath('ProgramFilesX86')) 'Microsoft Visual Studio\Installer\vswhere.exe'
if (!(Test-Path -LiteralPath $vswhere)) {
    throw 'Install Visual Studio with the ASP.NET and web development workload.'
}

$msbuild = & $vswhere -latest -products '*' -requires Microsoft.Component.MSBuild -find 'MSBuild\Current\Bin\MSBuild.exe' |
    Select-Object -First 1
if (!$msbuild) {
    throw 'Visual Studio MSBuild was not found.'
}

$buildArguments = @(
    (Join-Path $repo 'CampusStaff.sln'),
    '-restore',
    '-p:RestorePackagesConfig=true',
    "-p:Configuration=$Configuration",
    '-m',
    '-v:minimal'
)
if ($TargetFrameworkRootPath) {
    $buildArguments += "-p:TargetFrameworkRootPath=$((Resolve-Path -LiteralPath $TargetFrameworkRootPath).Path)"
}

& $msbuild @buildArguments
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

if ($Precompile) {
    $compiler = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\aspnet_compiler.exe'
    & $compiler -v / -p (Join-Path $repo 'src/CampusStaff') -errorstack
    exit $LASTEXITCODE
}
