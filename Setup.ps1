# Sporting CP 26/27 Jerseys Pack (v1.0) - Interactive Installer
# Uses only relative paths and user-selected folders. Never modifies original game archives.

$ErrorActionPreference = "Stop"

$ModDir     = $PSScriptRoot
$ModName    = "Sporting CP 26-27 Jerseys"
$VicRpfExe  = Join-Path $ModDir "tools\vicerpf.exe"
$Manifest   = Join-Path $ModDir "vicerpf-mod.json"

function Write-Header {
    Clear-Host
    Write-Host "==============================================================" -ForegroundColor Green
    Write-Host "  SPORTING CP 2026/2027 JERSEYS PACK (v1.0)" -ForegroundColor White
    Write-Host "  JASON 7 & LUCIA 7  |  Home / UCL Gold / 120th Anniversary" -ForegroundColor Gray
    Write-Host "==============================================================" -ForegroundColor Green
    Write-Host ""
}

function Test-PortFolder {
    param([string]$Path)
    if ([string]::IsNullOrWhiteSpace($Path) -or -not (Test-Path -LiteralPath $Path -PathType Container)) {
        return $false
    }
    $exes = @("vodka.exe", "larp.exe", "victory.exe", "darner.exe")
    foreach ($exe in $exes) {
        if (Test-Path -LiteralPath (Join-Path $Path $exe)) {
            return $true
        }
    }
    return $false
}

function Test-GameFolder {
    param([string]$Path)
    if ([string]::IsNullOrWhiteSpace($Path) -or -not (Test-Path -LiteralPath $Path -PathType Container)) {
        return $false
    }
    return (Test-Path -LiteralPath (Join-Path $Path "game_scarlett_master.exe"))
}

function Find-Ports {
    $candidates = New-Object System.Collections.Generic.List[string]
    $roots = @(
        $env:LOCALAPPDATA,
        "C:\", "D:\", "E:\", "F:\", "G:\"
    )
    $names = @("vodka", "Vodka", "larp", "LarpMoreBetter", "victory", "VIctory", "darner", "Darner")

    foreach ($root in $roots) {
        if ([string]::IsNullOrWhiteSpace($root) -or -not (Test-Path -LiteralPath $root)) { continue }
        foreach ($name in $names) {
            $p = Join-Path $root $name
            if (Test-PortFolder $p) {
                $full = (Resolve-Path -LiteralPath $p).Path
                if (-not $candidates.Contains($full)) { $candidates.Add($full) }
            }
        }
    }

    # Also check one level inside common launcher folders if present
    $launcherParents = @(
        (Join-Path $env:LOCALAPPDATA "AmericasLauncher"),
        (Join-Path $env:LOCALAPPDATA "AmericasLauncher\runners")
    )
    foreach ($lp in $launcherParents) {
        if (Test-Path -LiteralPath $lp) {
            Get-ChildItem -LiteralPath $lp -Directory -ErrorAction SilentlyContinue | ForEach-Object {
                if (Test-PortFolder $_.FullName) {
                    if (-not $candidates.Contains($_.FullName)) { $candidates.Add($_.FullName) }
                }
            }
        }
    }

    return $candidates
}

function Select-FolderDialog {
    param([string]$Description)
    Add-Type -AssemblyName System.Windows.Forms | Out-Null
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $dialog.Description = $Description
    $dialog.ShowNewFolderButton = $false
    $result = $dialog.ShowDialog()
    if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
        return $dialog.SelectedPath
    }
    return $null
}

function Assert-GameClosed {
    $running = Get-Process -Name "game_scarlett_master", "vodka", "larp", "victory", "darner" -ErrorAction SilentlyContinue
    if ($running) {
        Write-Host "[!] The game or port appears to be running:" -ForegroundColor Yellow
        $running | ForEach-Object { Write-Host "    - $($_.ProcessName) (PID $($_.Id))" -ForegroundColor Yellow }
        Write-Host "    Please close the game before continuing." -ForegroundColor Yellow
        Read-Host "Press Enter once closed (or Ctrl+C to cancel)"
    }
}

function Get-PortSelection {
    $found = @(Find-Ports)
    if ($found.Count -eq 1) {
        Write-Host "Detected port folder:" -ForegroundColor Cyan
        Write-Host "  $($found[0])" -ForegroundColor White
        $ans = Read-Host "Use this port folder? [Y/n] (n = browse manually)"
        if ([string]::IsNullOrWhiteSpace($ans) -or $ans -match "^[yY]") {
            return $found[0]
        }
    } elseif ($found.Count -gt 1) {
        Write-Host "Multiple port folders detected:" -ForegroundColor Cyan
        for ($i = 0; $i -lt $found.Count; $i++) {
            Write-Host "  [$($i + 1)] $($found[$i])"
        }
        Write-Host "  [0] Browse manually..."
        $choice = Read-Host "Select a number"
        $idx = -1
        if ([int]::TryParse($choice, [ref]$idx) -and $idx -ge 1 -and $idx -le $found.Count) {
            return $found[$idx - 1]
        }
    }

    Write-Host "Select your port folder (the folder with vodka.exe, larp.exe, victory.exe, or darner.exe)..." -ForegroundColor Cyan
    $picked = Select-FolderDialog "Select your PC port folder (contains vodka.exe / larp.exe / victory.exe)"
    if (-not (Test-PortFolder $picked)) {
        Write-Host "[ERROR] Selected folder does not contain a supported port executable." -ForegroundColor Red
        exit 1
    }
    return $picked
}

function Get-GameSelection {
    Write-Host "Select your game folder (the folder containing game_scarlett_master.exe)..." -ForegroundColor Cyan
    $picked = Select-FolderDialog "Select your game folder (contains game_scarlett_master.exe)"
    if (-not (Test-GameFolder $picked)) {
        Write-Host "[ERROR] Selected folder does not contain game_scarlett_master.exe." -ForegroundColor Red
        exit 1
    }
    return $picked
}

function Ensure-ModLoader {
    param([string]$ModsDir)
    New-Item -ItemType Directory -Force -Path $ModsDir | Out-Null
    $loaderPath = Join-Path $ModsDir "vicerpf_mods.dll"
    if (Test-Path -LiteralPath $loaderPath) {
        Write-Host "[OK] vicerpf_mods.dll is already installed." -ForegroundColor Green
        return
    }

    Write-Host ""
    Write-Host "[!] vicerpf_mods.dll was not found in:" -ForegroundColor Yellow
    Write-Host "    $ModsDir" -ForegroundColor Gray
    $ans = Read-Host "Download vicerpf_mods.dll from GitHub (SHA-256 verified)? [Y/n]"
    if ($ans -match "^[nN]") {
        Write-Host "Skipped mod loader download. You must install vicerpf_mods.dll manually for the mod to load." -ForegroundColor Yellow
        return
    }

    Write-Host "Downloading vicerpf_mods.dll..." -ForegroundColor Cyan
    & $VicRpfExe mod loader --mods $ModsDir --yes
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[ERROR] Failed to download vicerpf_mods.dll. You can install it manually from:" -ForegroundColor Red
        Write-Host "        https://github.com/0x000NULL/vicerpf-modloader/releases" -ForegroundColor Gray
        exit 1
    }
}

Write-Header

if (-not (Test-Path -LiteralPath $Manifest) -or -not (Test-Path -LiteralPath $VicRpfExe)) {
    Write-Host "[ERROR] Required files are missing. Make sure you extracted the entire ZIP archive first." -ForegroundColor Red
    exit 1
}

Write-Host "  [1] Install / Update Sporting CP 26/27 Jerseys"
Write-Host "  [2] Uninstall Sporting CP 26/27 Jerseys"
Write-Host "  [3] Exit"
Write-Host ""
$action = Read-Host "Type 1, 2, or 3 and press Enter"

if ($action -eq "3" -or [string]::IsNullOrWhiteSpace($action)) {
    exit 0
}

if ($action -ne "1" -and $action -ne "2") {
    Write-Host "[ERROR] Invalid choice." -ForegroundColor Red
    exit 1
}

Assert-GameClosed
Write-Host ""

$PortDir = Get-PortSelection
$ModsDir = Join-Path $PortDir "mods"
Write-Host ""
$GameDir = Get-GameSelection
Write-Host ""

if ($action -eq "1") {
    Ensure-ModLoader -ModsDir $ModsDir
    Write-Host ""
    Write-Host "Installing $ModName into:" -ForegroundColor Cyan
    Write-Host "  $ModsDir\rpf" -ForegroundColor White
    Write-Host "(Original game archives are never modified.)" -ForegroundColor Gray
    Write-Host ""

    & $VicRpfExe mod install $GameDir $ModDir --mods $ModsDir
    if ($LASTEXITCODE -ne 0) {
        Write-Host ""
        Write-Host "[ERROR] Installation failed. No original game files were modified." -ForegroundColor Red
        Write-Host "If your game build version differs, see README_INSTALL.txt for the manual --force option." -ForegroundColor Yellow
        exit $LASTEXITCODE
    }

    Write-Host ""
    Write-Host "==============================================================" -ForegroundColor Green
    Write-Host "  INSTALLED SUCCESSFULLY!" -ForegroundColor Green
    Write-Host "==============================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Select under TOPS -> T-SHIRTS (or via ViceLiving Boutique phone app):" -ForegroundColor White
    Write-Host "  JASON (JASON 7):" -ForegroundColor Cyan
    Write-Host "    Home 26/27        -> MID Strike Twice T-Shirt (Black / Classic Blue / Dark Green)"
    Write-Host "    UCL Gold          -> Adorn Desert Race T-Shirt (Burgundy)"
    Write-Host "    120th Anniversary -> Adorn Desert Race T-Shirt (White)"
    Write-Host "  LUCIA (LUCIA 7):" -ForegroundColor Cyan
    Write-Host "    Home 26/27        -> Falco Ammunition T-Shirt (White)"
    Write-Host "    UCL Gold          -> Falco Ammunition T-Shirt (Ruby Red)"
    Write-Host "    120th Anniversary -> Handgun Diversity T-Shirt (White)"
    Write-Host ""
} else {
    Write-Host "Removing $ModName from:" -ForegroundColor Cyan
    Write-Host "  $ModsDir\rpf" -ForegroundColor White
    Write-Host ""

    & $VicRpfExe mod uninstall $GameDir $ModName --mods $ModsDir
    if ($LASTEXITCODE -ne 0) {
        Write-Host ""
        Write-Host "[ERROR] Uninstall failed." -ForegroundColor Red
        exit $LASTEXITCODE
    }

    Write-Host ""
    Write-Host "[OK] $ModName removed cleanly." -ForegroundColor Green
}
