[CmdletBinding()]
param([string]$OneRomCli = "tools/onerom-v0.6.0-hud1.exe")
$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$cliPath = (Resolve-Path (Join-Path $repoRoot $OneRomCli)).Path
$configPath = Join-Path $repoRoot 'roms/configs/C64-Fire24F-Public-DOS-Menu-v0.8.2.json'
$outputPath = Join-Path $repoRoot 'releases/onerom-C64-Fire-24-F-public-dos-menu-v0.8.2.bin'
Push-Location $repoRoot
try {
    & $cliPath firmware build --config $configPath --board fire-24-f --version 0.8.2 --output $outputPath --plugin system/usb,version=0.3.5 --plugin user/host-control,version=0.1.8 --addr-mon-min-cs-act-ns 140 --logging false
    if ($LASTEXITCODE -ne 0) { throw "Build failed with exit code $LASTEXITCODE" }
    & $cliPath firmware inspect --firmware $outputPath
    if ($LASTEXITCODE -ne 0) { throw "Inspect failed with exit code $LASTEXITCODE" }
    $image = Get-Item -LiteralPath $outputPath
    $hash = (Get-FileHash -LiteralPath $outputPath -Algorithm SHA256).Hash
    if ($image.Length -ne 229376 -or $hash -ne '1C28958A96E8A4E00094A0866CBEA34ED5D65A468302A5ED451B56C3FBDEFBF3') {
        throw 'Rebuilt public image differs from the recorded v0.8.2 image.'
    }
    Write-Host "Reproduced public image: $hash"
} finally { Pop-Location }
