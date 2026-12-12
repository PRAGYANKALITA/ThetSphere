# ThetSphere PowerShell Installer & Launcher
# Usage: irm https://raw.githubusercontent.com/PRAGYANKALITA/ThetSphere/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

function Install-ThetSphere {
    param(
        [switch]$NoLaunch
    )

    if ($env:THETSPHERE_NO_LAUNCH -eq "1") {
        $NoLaunch = $true
    }

    # Ensure TLS 1.2+ on Windows PowerShell 5.1
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    } catch {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    }

    $repo = "PRAGYANKALITA/ThetSphere"
    $apiLatestUrl = "https://api.github.com/repos/$repo/releases/latest"
    $directBaseUrl = "https://github.com/$repo/releases/latest/download"

    $installDir = Join-Path $env:LOCALAPPDATA "ThetSphere"
    $tempDir = Join-Path $env:TEMP ("ThetSphere_Install_" + [Guid]::NewGuid().ToString("N").Substring(0, 8))

    Write-Host ""
    Write-Host "==================================================" -ForegroundColor Magenta
    Write-Host "  ThetSphere Installer (5G USB Tethering Speed Fix)" -ForegroundColor White
    Write-Host "==================================================" -ForegroundColor Magenta
    Write-Host ""

    while ($true) {
        Write-Host "Do you want to install ThetSphere? (Y/N): " -NoNewline -ForegroundColor White
        $choice = Read-Host
        if ($null -eq $choice) {
            Write-Host "Installation cancelled." -ForegroundColor Yellow
            return
        }
        $normalized = $choice.Trim().ToUpperInvariant()
        if ($normalized -eq "Y" -or $normalized -eq "YES") {
            break
        }
        if ($normalized -eq "N" -or $normalized -eq "NO") {
            Write-Host "Installation cancelled." -ForegroundColor Yellow
            return
        }
        Write-Host "Please enter Y or N." -ForegroundColor Yellow
    }
    Write-Host ""

    New-Item -ItemType Directory -Force -Path $tempDir | Out-Null

    try {
        $releaseTag = "latest"
        $exeAssetUrl = "$directBaseUrl/ThetSphere.exe"
        $sumsAssetUrl = "$directBaseUrl/SHA256SUMS.txt"
        $apiDigest = $null

        Write-Host "[1/5] Checking latest release from GitHub..." -ForegroundColor Cyan
        try {
            $headers = @{ "User-Agent" = "ThetSphere-PowerShell-Installer" }
            $release = Invoke-RestMethod -Uri $apiLatestUrl -Headers $headers -TimeoutSec 15 -UseBasicParsing
            if ($release.tag_name) {
                $releaseTag = $release.tag_name
            }
            if ($release.assets) {
                $exeAsset = $release.assets | Where-Object { $_.name -eq "ThetSphere.exe" } | Select-Object -First 1
                $sumsAsset = $release.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1

                if ($exeAsset) {
                    $exeAssetUrl = $exeAsset.browser_download_url
                    if ($exeAsset.digest -and $exeAsset.digest -match '^sha256:([0-9a-fA-F]{64})$') {
                        $apiDigest = $Matches[1].ToLowerInvariant()
                    }
                }
                if ($sumsAsset) {
                    $sumsAssetUrl = $sumsAsset.browser_download_url
                }
            }
        } catch {
            Write-Host "      GitHub API unavailable or rate-limited; using direct release links." -ForegroundColor Yellow
        }

        Write-Host "      Target release: $releaseTag" -ForegroundColor Gray

        # Download only ThetSphere.exe and SHA256SUMS.txt
        Write-Host "[2/5] Downloading ThetSphere.exe..." -ForegroundColor Cyan
        $sumsPath = Join-Path $tempDir "SHA256SUMS.txt"
        $stagedExe = Join-Path $tempDir "ThetSphere.exe"
        Invoke-WebRequest -Uri $sumsAssetUrl -OutFile $sumsPath -UseBasicParsing
        Invoke-WebRequest -Uri $exeAssetUrl -OutFile $stagedExe -UseBasicParsing

        if (-not (Test-Path $stagedExe)) {
            throw "Failed to download ThetSphere.exe."
        }

        # Verify SHA-256 against SHA256SUMS.txt (and GitHub API digest if available)
        Write-Host "[3/5] Verifying SHA-256 integrity..." -ForegroundColor Cyan
        $sumsLines = Get-Content -Path $sumsPath -ErrorAction Stop
        $expectedHash = $null
        foreach ($line in $sumsLines) {
            if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?ThetSphere\.exe\s*$') {
                $expectedHash = $Matches[1].ToLowerInvariant()
                break
            }
        }
        if (-not $expectedHash) {
            throw "Could not find a valid SHA-256 entry for ThetSphere.exe in SHA256SUMS.txt."
        }
        if ($apiDigest -and ($apiDigest -ne $expectedHash)) {
            throw "Release checksum mismatch between SHA256SUMS.txt and GitHub API digest. Aborting."
        }

        $actualHash = (Get-FileHash -Path $stagedExe -Algorithm SHA256).Hash.ToLowerInvariant()
        if ($actualHash -ne $expectedHash) {
            throw "SHA-256 verification FAILED! Expected $expectedHash, got $actualHash. Aborting installation."
        }
        Write-Host "      SHA-256 verified: $actualHash" -ForegroundColor Green

        # Stop running instance if open
        $running = Get-Process -Name "ThetSphere" -ErrorAction SilentlyContinue
        if ($running) {
            Write-Host "      Stopping running ThetSphere instance..." -ForegroundColor Yellow
            $running | Stop-Process -Force -ErrorAction SilentlyContinue
            Start-Sleep -Milliseconds 500
        }

        # Install only ThetSphere.exe to LocalAppData\ThetSphere
        Write-Host "[4/5] Installing ThetSphere.exe to $installDir..." -ForegroundColor Cyan
        New-Item -ItemType Directory -Force -Path $installDir | Out-Null
        $installedExe = Join-Path $installDir "ThetSphere.exe"
        Copy-Item -Path $stagedExe -Destination $installedExe -Force

        # Create Desktop shortcut
        Write-Host "[5/5] Creating Desktop shortcut..." -ForegroundColor Cyan
        $desktopDir = [Environment]::GetFolderPath("Desktop")
        if ($desktopDir -and (Test-Path $desktopDir)) {
            $shortcutPath = Join-Path $desktopDir "ThetSphere.lnk"
            $wsh = New-Object -ComObject WScript.Shell
            $shortcut = $wsh.CreateShortcut($shortcutPath)
            $shortcut.TargetPath = $installedExe
            $shortcut.WorkingDirectory = $installDir
            $shortcut.IconLocation = "$installedExe,0"
            $shortcut.Description = "ThetSphere - 5G USB Tethering Speed Fix"
            $shortcut.Save()
            Write-Host "      Shortcut created: $shortcutPath" -ForegroundColor Gray
        }

        Write-Host ""
        Write-Host "ThetSphere ($releaseTag) installed successfully!" -ForegroundColor Green
        Write-Host "Location : $installedExe" -ForegroundColor Gray

        if (-not $NoLaunch) {
            Write-Host "Launching ThetSphere (accept UAC prompt for Administrator rights)..." -ForegroundColor Magenta
            try {
                Start-Process -FilePath $installedExe
            } catch {
                Write-Host "Launch skipped or UAC cancelled. You can open ThetSphere from your Desktop shortcut." -ForegroundColor Yellow
            }
        }
    } finally {
        if (Test-Path $tempDir) {
            Remove-Item -Path $tempDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

Install-ThetSphere
