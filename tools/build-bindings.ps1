[CmdletBinding()]
param(
    [string]$AndroidSdk = "$env:LOCALAPPDATA\Android\Sdk",
    [string]$AndroidNdk = "",
    [string]$NdkVersion = "",
    [string]$SdlVersion = "3.4.20",
    [string]$TtfVersion = "3.2.2",
    [string]$MixerVersion = "3.2.4",
    [string]$ImageVersion = "3.4.8",
    [switch]$ReuseAst
)

$ErrorActionPreference = "Stop"
$projectRoot = Split-Path -Parent $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($AndroidSdk)) { $AndroidSdk = "$env:USERPROFILE\AppData\Local\Android\Sdk" }
$ndkRoot = Join-Path $AndroidSdk "ndk"
if ([string]::IsNullOrWhiteSpace($AndroidNdk)) {
    if ($env:ANDROID_NDK_HOME) { $AndroidNdk = $env:ANDROID_NDK_HOME }
    elseif ($env:ANDROID_NDK_ROOT) { $AndroidNdk = $env:ANDROID_NDK_ROOT }
}
if ([string]::IsNullOrWhiteSpace($AndroidNdk) -and -not [string]::IsNullOrWhiteSpace($NdkVersion)) {
    $AndroidNdk = Join-Path $ndkRoot $NdkVersion
}
if ([string]::IsNullOrWhiteSpace($AndroidNdk)) {
    $installed = @(Get-ChildItem $ndkRoot -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^\d+\.\d+\.\d+$' } |
        Sort-Object { [version]$_.Name } -Descending)
    if ($installed.Count -eq 0) { throw "No Android NDK found under $ndkRoot; pass -AndroidNdk" }
    $AndroidNdk = $installed[0].FullName
}
$AndroidNdk = (Resolve-Path $AndroidNdk).Path
$toolchain = Join-Path $AndroidNdk "toolchains\llvm\prebuilt\windows-x86_64"
$clangxx = Join-Path $toolchain "bin\clang++.exe"
$clang = Join-Path $toolchain "bin\clang.exe"
if (-not (Test-Path $clangxx)) { throw "NDK clang++ not found at $clangxx" }

$sdlInclude = Join-Path $projectRoot "third_party\SDL3\include"
$ttfInclude = Join-Path $projectRoot "third_party\SDL_ttf\include"
$mixerInclude = Join-Path $projectRoot "third_party\SDL_mixer\include"
$imageInclude = Join-Path $projectRoot "third_party\SDL_image\include"
$versionHeader = Get-Content (Join-Path $sdlInclude "SDL3\SDL_version.h") -Raw
$major = [regex]::Match($versionHeader, '#define\s+SDL_MAJOR_VERSION\s+(\d+)').Groups[1].Value
$minor = [regex]::Match($versionHeader, '#define\s+SDL_MINOR_VERSION\s+(\d+)').Groups[1].Value
$micro = [regex]::Match($versionHeader, '#define\s+SDL_MICRO_VERSION\s+(\d+)').Groups[1].Value
$actualVersion = "$major.$minor.$micro"
if ($actualVersion -ne $SdlVersion) { throw "Expected SDL3 $SdlVersion, found $actualVersion" }

$ttfVersionHeader = Get-Content (Join-Path $ttfInclude "SDL3_ttf\SDL_ttf.h") -Raw
$ttfMajor = [regex]::Match($ttfVersionHeader, '#define\s+SDL_TTF_MAJOR_VERSION\s+(\d+)').Groups[1].Value
$ttfMinor = [regex]::Match($ttfVersionHeader, '#define\s+SDL_TTF_MINOR_VERSION\s+(\d+)').Groups[1].Value
$ttfMicro = [regex]::Match($ttfVersionHeader, '#define\s+SDL_TTF_MICRO_VERSION\s+(\d+)').Groups[1].Value
$actualTtfVersion = "$ttfMajor.$ttfMinor.$ttfMicro"
if ($actualTtfVersion -ne $TtfVersion) { throw "Expected SDL_ttf $TtfVersion, found $actualTtfVersion" }

$mixerVersionHeader = Get-Content (Join-Path $mixerInclude "SDL3_mixer\SDL_mixer.h") -Raw
$mixerMajor = [regex]::Match($mixerVersionHeader, '#define\s+SDL_MIXER_MAJOR_VERSION\s+(\d+)').Groups[1].Value
$mixerMinor = [regex]::Match($mixerVersionHeader, '#define\s+SDL_MIXER_MINOR_VERSION\s+(\d+)').Groups[1].Value
$mixerMicro = [regex]::Match($mixerVersionHeader, '#define\s+SDL_MIXER_MICRO_VERSION\s+(\d+)').Groups[1].Value
$actualMixerVersion = "$mixerMajor.$mixerMinor.$mixerMicro"
if ($actualMixerVersion -ne $MixerVersion) { throw "Expected SDL_mixer $MixerVersion, found $actualMixerVersion" }

$imageVersionHeader = Get-Content (Join-Path $imageInclude "SDL3_image\SDL_image.h") -Raw
$imageMajor = [regex]::Match($imageVersionHeader, '#define\s+SDL_IMAGE_MAJOR_VERSION\s+(\d+)').Groups[1].Value
$imageMinor = [regex]::Match($imageVersionHeader, '#define\s+SDL_IMAGE_MINOR_VERSION\s+(\d+)').Groups[1].Value
$imageMicro = [regex]::Match($imageVersionHeader, '#define\s+SDL_IMAGE_MICRO_VERSION\s+(\d+)').Groups[1].Value
$actualImageVersion = "$imageMajor.$imageMinor.$imageMicro"
if ($actualImageVersion -ne $ImageVersion) { throw "Expected SDL_image $ImageVersion, found $actualImageVersion" }

$vsBaseCandidates = @(
    'C:\Program Files (x86)\Microsoft Visual Studio',
    "${env:ProgramFiles(x86)}\Microsoft Visual Studio",
    "$env:ProgramFiles\Microsoft Visual Studio"
)
$msvcRoots = @($vsBaseCandidates | ForEach-Object {
    if (Test-Path $_) {
        Get-ChildItem $_ -Directory | ForEach-Object {
            $editionRoots = @($_.FullName, (Join-Path $_.FullName 'BuildTools'))
            foreach ($editionRoot in $editionRoots) {
                $msvcDir = Join-Path $editionRoot 'VC\Tools\MSVC'
                if (Test-Path $msvcDir) { Get-ChildItem $msvcDir -Directory }
            }
        }
    }
})
if ($msvcRoots.Count -eq 0) { throw "MSVC build tools not found; install Desktop development with C++" }
$msvc = $msvcRoots | Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
$msvcBin = Join-Path $msvc.FullName "bin\Hostx64\x64"
$link = Join-Path $msvcBin "link.exe"
if (-not (Test-Path $link)) { throw "MSVC link.exe not found at $link" }

$sdkRoot = "C:\Program Files (x86)\Windows Kits\10"
$sdkIncludeRoot = Join-Path $sdkRoot "Include"
$sdkVersion = Get-ChildItem $sdkIncludeRoot -Directory | Sort-Object Name -Descending | Select-Object -First 1
$sdkLibRoot = Join-Path $sdkRoot "Lib\$($sdkVersion.Name)"
if (-not $sdkVersion) { throw "Windows SDK not found under $sdkIncludeRoot" }
$env:INCLUDE = "$($msvc.FullName)\include;$sdkIncludeRoot\$($sdkVersion.Name)\ucrt;$sdkIncludeRoot\$($sdkVersion.Name)\shared;$sdkIncludeRoot\$($sdkVersion.Name)\um"
$env:LIB = "$($msvc.FullName)\lib\x64;$sdkLibRoot\ucrt\x64;$sdkLibRoot\um\x64"
$env:PATH = "$msvcBin;$env:PATH"

$buildDir = Join-Path $projectRoot "build"
$astDir = Join-Path $buildDir "ast"
$sourceDir = Join-Path $projectRoot "src"
New-Item -ItemType Directory -Force -Path $buildDir, $astDir, $sourceDir | Out-Null
$generator = Join-Path $buildDir "GenerateBindings.exe"
$source = Join-Path $PSScriptRoot "GenerateBindings.cpp"

Write-Host "SDL3:       $actualVersion"
Write-Host "SDL_ttf:    $actualTtfVersion"
Write-Host "SDL_mixer:  $actualMixerVersion"
Write-Host "SDL_image:  $actualImageVersion"
Write-Host "NDK:        $AndroidNdk"
Write-Host "Clang++:    $clangxx"
Write-Host "Linker:     $link"
Write-Host "Generator:  $generator"

& $clangxx --target=x86_64-pc-windows-msvc -std=c++11 -O2 -D_CRT_SECURE_NO_WARNINGS $source -o $generator
if ($LASTEXITCODE -ne 0) { throw "Failed to compile GenerateBindings.cpp ($LASTEXITCODE)" }

if (-not $ReuseAst) {
    $wrappers = @(
        @{ Name = "sdl3"; Header = "SDL3/SDL.h" },
        @{ Name = "main"; Header = "SDL3/SDL_main.h" },
        @{ Name = "ttf"; Header = "SDL3_ttf/SDL_textengine.h" },
        @{ Name = "mixer"; Header = "SDL3_mixer/SDL_mixer.h" },
        @{ Name = "image"; Header = "SDL3_image/SDL_image.h" }
    )
    foreach ($wrapper in $wrappers) {
        $wrapperPath = Join-Path $astDir "$($wrapper.Name).c"
        $outputPath = Join-Path $astDir "$($wrapper.Name)-print.c"
        [IO.File]::WriteAllText($wrapperPath, "#include <$($wrapper.Header)>`n", (New-Object Text.UTF8Encoding($false)))
        $astText = & $clang --target=x86_64-linux-android21 --sysroot="$AndroidNdk\sysroot" -I $sdlInclude -I $ttfInclude -I $mixerInclude -I $imageInclude -Xclang -ast-print -fsyntax-only -x c $wrapperPath | Out-String
        if ($LASTEXITCODE -ne 0) { throw "Clang failed to parse $($wrapper.Header) ($LASTEXITCODE)" }
        [IO.File]::WriteAllText($outputPath, $astText, (New-Object Text.UTF8Encoding($false)))
        Write-Host "Parsed $($wrapper.Header) -> $outputPath"
    }
}

& $generator $projectRoot
if ($LASTEXITCODE -ne 0) { throw "SDL3 binding generation failed ($LASTEXITCODE)" }
& $generator $projectRoot ttf
if ($LASTEXITCODE -ne 0) { throw "SDL_ttf binding generation failed ($LASTEXITCODE)" }
& $generator $projectRoot mixer
if ($LASTEXITCODE -ne 0) { throw "SDL_mixer binding generation failed ($LASTEXITCODE)" }
& $generator $projectRoot image
if ($LASTEXITCODE -ne 0) { throw "SDL_image binding generation failed ($LASTEXITCODE)" }
Write-Host "Generated $sourceDir\SDL3.bf, $sourceDir\SDL_ttf.bf, $sourceDir\SDL_mixer.bf and $sourceDir\SDL_image.bf" -ForegroundColor Green
