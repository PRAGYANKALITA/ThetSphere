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
    $stageDir = Join-Path $tempDir "stage"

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

    New-Item -ItemType Directory -Force -Path $tempDir, $stageDir | Out-Null

    try {
        $releaseTag = "latest"
        $zipAssetUrl = $null
        $zipAssetName = $null
        $sumsAssetUrl = "$directBaseUrl/SHA256SUMS.txt"
        $exeAssetUrl = "$directBaseUrl/ThetSphere.exe"
        $batAssetUrl = "$directBaseUrl/5G_USB_Tethering_Speed_Fix.bat"

        Write-Host "[1/5] Checking latest release from GitHub..." -ForegroundColor Cyan
        try {
            $headers = @{ "User-Agent" = "ThetSphere-PowerShell-Installer" }
            $release = Invoke-RestMethod -Uri $apiLatestUrl -Headers $headers -TimeoutSec 15 -UseBasicParsing
            if ($release.tag_name) {
                $releaseTag = $release.tag_name
            }
            if ($release.assets) {
                $zipAsset = $release.assets | Where-Object { $_.name -like "*_Downloadable.zip" -or $_.name -like "*.zip" } | Select-Object -First 1
                $sumsAsset = $release.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
                $exeAsset = $release.assets | Where-Object { $_.name -eq "ThetSphere.exe" } | Select-Object -First 1
                $batAsset = $release.assets | Where-Object { $_.name -eq "5G_USB_Tethering_Speed_Fix.bat" } | Select-Object -First 1

                if ($zipAsset) {
                    $zipAssetUrl = $zipAsset.browser_download_url
                    $zipAssetName = $zipAsset.name
                }
                if ($sumsAsset) { $sumsAssetUrl = $sumsAsset.browser_download_url }
                if ($exeAsset) { $exeAssetUrl = $exeAsset.browser_download_url }
                if ($batAsset) { $batAssetUrl = $batAsset.browser_download_url }
            }
        } catch {
            Write-Host "      GitHub API unavailable or rate-limited; using direct release links." -ForegroundColor Yellow
        }

        Write-Host "      Target release: $releaseTag" -ForegroundColor Gray

        # Download SHA256SUMS.txt from GitHub Release
        Write-Host "[2/5] Downloading release package & checksums..." -ForegroundColor Cyan
        $sumsPath = Join-Path $tempDir "SHA256SUMS.txt"
        Invoke-WebRequest -Uri $sumsAssetUrl -OutFile $sumsPath -UseBasicParsing

        if ($zipAssetUrl) {
            $zipPath = Join-Path $tempDir $zipAssetName
            Write-Host "      Downloading $zipAssetName..." -ForegroundColor Gray
            Invoke-WebRequest -Uri $zipAssetUrl -OutFile $zipPath -UseBasicParsing
            Expand-Archive -Path $zipPath -DestinationPath $stageDir -Force
        } else {
            Write-Host "      Downloading ThetSphere.exe..." -ForegroundColor Gray
            Invoke-WebRequest -Uri $exeAssetUrl -OutFile (Join-Path $stageDir "ThetSphere.exe") -UseBasicParsing
            try {
                Invoke-WebRequest -Uri $batAssetUrl -OutFile (Join-Path $stageDir "5G_USB_Tethering_Speed_Fix.bat") -UseBasicParsing
            } catch {
            }
            Copy-Item -Path $sumsPath -Destination (Join-Path $stageDir "SHA256SUMS.txt") -Force
        }

        $stagedExe = Join-Path $stageDir "ThetSphere.exe"
        if (-not (Test-Path $stagedExe)) {
            $foundExe = Get-ChildItem -Path $stageDir -Filter "ThetSphere.exe" -Recurse -File | Select-Object -First 1
            if ($foundExe) {
                $stageDir = $foundExe.DirectoryName
                $stagedExe = $foundExe.FullName
            } else {
                throw "ThetSphere.exe was not found in the downloaded release package."
            }
        }

        # Verify SHA-256 against SHA256SUMS.txt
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

        # Install to LocalAppData\ThetSphere
        Write-Host "[4/5] Installing to $installDir..." -ForegroundColor Cyan
        New-Item -ItemType Directory -Force -Path $installDir | Out-Null
        Get-ChildItem -Path $stageDir -File | ForEach-Object {
            Copy-Item -Path $_.FullName -Destination (Join-Path $installDir $_.Name) -Force
        }

        $installedExe = Join-Path $installDir "ThetSphere.exe"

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
