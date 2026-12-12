<!-- APPLICATION PREVIEW -->

<div align="center">

  <h1>ThetSphere</h1>

  <p>
    A custom-built Windows client for detecting, diagnosing, and repairing 5G USB tethering speed &amp; stability issues.
  </p>

  <img
    src="assets/thetsphere-preview.png"
    alt="ThetSphere Application Interface"
    width="100%"
  />

  <br><br>

</div>

## Quick Download & Install (PowerShell)

Run this one-line command in **PowerShell** to download the latest release, verify its SHA-256 checksum, install to `%LOCALAPPDATA%\ThetSphere`, create a Desktop shortcut, and launch **ThetSphere**:

```powershell
irm https://raw.githubusercontent.com/PRAGYANKALITA/ThetSphere/main/install.ps1 | iex
```

> [!NOTE]
> ThetSphere automatically requests **Administrator** privileges on launch because adjusting `powercfg`, WMI USB hub power settings, DNS, and `netsh` MTU requires elevation.

### Manual Download (Without Installer Script)

- **Latest Release Page:** https://github.com/PRAGYANKALITA/ThetSphere/releases/latest
- **Direct ZIP Download (`v1.2.0`):** [`ThetSphere_v1.2.0_Downloadable.zip`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/ThetSphere_v1.2.0_Downloadable.zip)
- **Direct EXE Download:** [`ThetSphere.exe`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/ThetSphere.exe)
- **Standalone Script:** [`5G_USB_Tethering_Speed_Fix.bat`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/5G_USB_Tethering_Speed_Fix.bat)
- **Checksums:** [`SHA256SUMS.txt`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/SHA256SUMS.txt)

Download directly to your `Downloads` folder via PowerShell:

```powershell
Invoke-WebRequest -Uri "https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/ThetSphere_v1.2.0_Downloadable.zip" -OutFile "$HOME\Downloads\ThetSphere_v1.2.0_Downloadable.zip"
```

---

## What ThetSphere Does

ThetSphere checks your Windows USB tethering configuration and helps resolve common network-related issues through a single client interface (with one-click **REVERT** to restore DHCP DNS & MTU `1500`).

<table>
  <tr>
    <td width="50%">
      <h3>01 / USB Adapter Detection</h3>
      Detects active USB tethering adapters (<code>SAMSUNG.*NDIS|Remote NDIS</code>) and checks connection status and link speed.
    </td>
    <td width="50%">
      <h3>02 / DNS Diagnostics</h3>
      Configures reliable IPv4 DNS servers (<code>1.1.1.1</code> / <code>1.0.0.1</code>) and flushes the Windows DNS resolver cache.
    </td>
  </tr>
  <tr>
    <td>
      <h3>03 / IPv6 Configuration</h3>
      Enables IPv6 adapter binding (<code>ms_tcpip6</code>) on the active USB tethering interface.
    </td>
    <td>
      <h3>04 / MTU Configuration</h3>
      Sets persistent IPv4 MTU (<code>1372</code>) on the USB adapter to reduce packet fragmentation and throughput drops.
    </td>
  </tr>
  <tr>
    <td>
      <h3>05 / USB Power Management</h3>
      Disables AC/DC USB selective suspend via <code>powercfg</code> and hub/controller power-saving via WMI <code>MSPower_DeviceEnable</code>.
    </td>
    <td>
      <h3>06 / Connection Verification</h3>
      Runs gateway ping diagnostics and a multi-threaded HTTPS speed test after applying fixes.
    </td>
  </tr>
</table>

## Repair Workflow

<div align="center">

  <b>Disable USB Selective Suspend &amp; Hub Power Saving</b>
  <br>↓<br>
  <b>Detect Active USB Tethering Adapter (RNDIS)</b>
  <br>↓<br>
  <b>Enable IPv6, Set DNS &amp; Persistent MTU (1372)</b>
  <br>↓<br>
  <b>Ping USB Gateway &amp; Run Multi-Threaded Speed Test</b>

</div>

---

## Security & Architecture

- **Process Hardening:** Restricts DLL search order to `System32` (`LOAD_LIBRARY_SEARCH_SYSTEM32`) and invokes Windows tools (`powercfg.exe`, `netsh.exe`, `ipconfig.exe`, `powershell.exe`) via explicit System32 paths.
- **Transport Security:** Enforces TLS 1.2 with certificate revocation checks and HTTPS-only speed test URLs.
- **Asset Integrity:** Verifies SHA-256 hashes of cached embedded resources and release binaries (`ThetSphere.exe` SHA-256: `7e8cdead1f1d8a013d637e1a27caf0009d45b6d91a8ea815d070ae8b5ca7bae1`).
- **Single Instance & Input Validation:** Mutex lock prevents duplicate instances; adapter names and IPv4 addresses are sanitized before system command execution.
