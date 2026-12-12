<div align="center">

  <h1>
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/thetsphere-title-dark.svg">
      <img src="assets/thetsphere-title-light.svg" alt="ThetSphere" width="400">
    </picture>
  </h1>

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

<h2>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/heading-quick-download-dark.svg">
    <img src="assets/heading-quick-download-light.svg" alt="Quick Download &amp; Install (PowerShell)" width="711">
  </picture>
</h2>

Run this one-line command in **PowerShell** to download **`ThetSphere.exe`**, verify its SHA-256 checksum, install to `%LOCALAPPDATA%\ThetSphere\ThetSphere.exe`, create a Desktop shortcut, and launch **ThetSphere**:

```powershell
irm https://raw.githubusercontent.com/PRAGYANKALITA/ThetSphere/main/install.ps1 | iex
```

> [!NOTE]
> ThetSphere automatically requests **Administrator** privileges on launch because adjusting `powercfg`, WMI USB hub power settings, DNS, and `netsh` MTU requires elevation.

<h3>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/heading-manual-download-dark.svg">
    <img src="assets/heading-manual-download-light.svg" alt="Manual EXE Download (Without Installer Script)" width="734">
  </picture>
</h3>

- **Latest Release Page:** https://github.com/PRAGYANKALITA/ThetSphere/releases/latest
- **Direct EXE Download (`v1.2.0`):** [`ThetSphere.exe`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/ThetSphere.exe)
- **Checksums:** [`SHA256SUMS.txt`](https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/SHA256SUMS.txt)

Download **`ThetSphere.exe`** directly to your `Downloads` folder via PowerShell:

```powershell
Invoke-WebRequest -Uri "https://github.com/PRAGYANKALITA/ThetSphere/releases/latest/download/ThetSphere.exe" -OutFile "$HOME\Downloads\ThetSphere.exe"
```

---

<h2>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/heading-what-thetsphere-does-dark.svg">
    <img src="assets/heading-what-thetsphere-does-light.svg" alt="What ThetSphere Does" width="415">
  </picture>
</h2>

ThetSphere checks your Windows USB tethering configuration and helps resolve common network-related issues through a single client interface (with one-click **REVERT** to restore DHCP DNS & MTU `1500`).

<table>
  <tr>
    <td width="50%">
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-01-dark.svg">
          <img src="assets/heading-card-01-light.svg" alt="01 / USB Adapter Detection" width="353">
        </picture>
      </h3>
      Detects active USB tethering adapters (<code>SAMSUNG.*NDIS|Remote NDIS</code>) and checks connection status and link speed.
    </td>
    <td width="50%">
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-02-dark.svg">
          <img src="assets/heading-card-02-light.svg" alt="02 / DNS Diagnostics" width="275">
        </picture>
      </h3>
      Configures reliable IPv4 DNS servers (<code>1.1.1.1</code> / <code>1.0.0.1</code>) and flushes the Windows DNS resolver cache.
    </td>
  </tr>
  <tr>
    <td>
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-03-dark.svg">
          <img src="assets/heading-card-03-light.svg" alt="03 / IPv6 Configuration" width="302">
        </picture>
      </h3>
      Enables IPv6 adapter binding (<code>ms_tcpip6</code>) on the active USB tethering interface.
    </td>
    <td>
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-04-dark.svg">
          <img src="assets/heading-card-04-light.svg" alt="04 / MTU Configuration" width="297">
        </picture>
      </h3>
      Sets persistent IPv4 MTU (<code>1372</code>) on the USB adapter to reduce packet fragmentation and throughput drops.
    </td>
  </tr>
  <tr>
    <td>
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-05-dark.svg">
          <img src="assets/heading-card-05-light.svg" alt="05 / USB Power Management" width="378">
        </picture>
      </h3>
      Disables AC/DC USB selective suspend via <code>powercfg</code> and hub/controller power-saving via WMI <code>MSPower_DeviceEnable</code>.
    </td>
    <td>
      <h3>
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/heading-card-06-dark.svg">
          <img src="assets/heading-card-06-light.svg" alt="06 / Connection Verification" width="372">
        </picture>
      </h3>
      Runs gateway ping diagnostics and a multi-threaded HTTPS speed test after applying fixes.
    </td>
  </tr>
</table>

<h2>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/heading-repair-workflow-dark.svg">
    <img src="assets/heading-repair-workflow-light.svg" alt="Repair Workflow" width="306">
  </picture>
</h2>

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

<h2>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/heading-security-architecture-dark.svg">
    <img src="assets/heading-security-architecture-light.svg" alt="Security &amp; Architecture" width="434">
  </picture>
</h2>

- **Process Hardening:** Restricts DLL search order to `System32` (`LOAD_LIBRARY_SEARCH_SYSTEM32`) and invokes Windows tools (`powercfg.exe`, `netsh.exe`, `ipconfig.exe`, `powershell.exe`) via explicit System32 paths.
- **Transport Security:** Enforces TLS 1.2 with certificate revocation checks and HTTPS-only speed test URLs.
- **Asset Integrity:** Verifies SHA-256 hashes of cached embedded resources and `ThetSphere.exe` (`7e8cdead1f1d8a013d637e1a27caf0009d45b6d91a8ea815d070ae8b5ca7bae1`).
- **Single Instance & Input Validation:** Mutex lock prevents duplicate instances; adapter names and IPv4 addresses are sanitized before system command execution.
