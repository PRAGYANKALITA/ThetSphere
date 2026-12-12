```html
<div align="center">

  <h1>◈ ThetSphere</h1>

  <p>
    <strong>Diagnose. Detect. Fix.</strong>
  </p>

  <p>
    A Windows utility for detecting, diagnosing and fixing
    common USB tethering performance issues.
  </p>

  <p>
    <img src="https://img.shields.io/badge/Platform-Windows-0078D4?style=flat-square&logo=windows&logoColor=white" alt="Windows">
    <img src="https://img.shields.io/badge/Network-USB_Tethering-555555?style=flat-square" alt="USB Tethering">
    <img src="https://img.shields.io/badge/Status-Under_Development-orange?style=flat-square" alt="Development">
  </p>

</div>

---

## About

**ThetSphere** is a Windows-based utility built to simplify USB tethering troubleshooting.

It detects active USB tethering adapters, examines network configurations, identifies potential bottlenecks and provides automated repair options through a dedicated client interface.

No need to manually search through Windows settings or execute multiple PowerShell commands.

---

## Features

<table>
  <tr>
    <td width="50%">
      <h3>01 / Auto Detection</h3>
      Automatically identifies active USB tethering network adapters.
    </td>
    <td width="50%">
      <h3>02 / Diagnostics</h3>
      Examines network configurations and detects potential issues.
    </td>
  </tr>
  <tr>
    <td>
      <h3>03 / Auto Repair</h3>
      Applies supported fixes through the client interface.
    </td>
    <td>
      <h3>04 / DNS Management</h3>
      Detects and corrects incorrect DNS configurations.
    </td>
  </tr>
  <tr>
    <td>
      <h3>05 / IPv6 & MTU</h3>
      Checks IPv6 configuration and applies appropriate MTU settings.
    </td>
    <td>
      <h3>06 / USB Power</h3>
      Manages USB power-saving configurations that may affect stability.
    </td>
  </tr>
</table>

---

## What It Addresses

| Problem | Solution |
|:--|:--|
| Incorrect DNS | DNS configuration repair |
| IPv6 connectivity issues | IPv6 configuration |
| MTU inconsistencies | MTU adjustment |
| USB selective suspend | Power management adjustment |
| Adapter instability | Network adapter diagnostics |
| Unexpected speed drops | Connectivity troubleshooting |

---

## How It Works

```text
  Connect Phone
       |
       v
  Enable USB Tethering
       |
       v
  Launch ThetSphere
       |
       v
  Detect USB Adapter
       |
       v
  Run Diagnostics
       |
       v
  Identify Issues
       |
       v
  Apply Available Fixes
       |
       v
  Verify Connection
```

---

## Background

ThetSphere originated from investigating an unexpected performance drop in 5G USB tethering on Windows 10.

During testing, a Samsung phone that previously achieved download speeds above 300 Mbps through USB tethering became limited to approximately 10–12 Mbps.

Further investigation highlighted several possible contributing factors:

- USB network adapter resets.
- Incorrect DNS configuration.
- IPv6 connectivity problems.
- MTU and path MTU inconsistencies.
- USB power management settings.

Switching to Wi-Fi using the same phone and SIM produced significantly better speeds, helping isolate the issue to the USB tethering connection.

These findings became the foundation for ThetSphere.

---

## Requirements

| Component | Requirement |
|:--|:--|
| Operating System | Windows 10 or later |
| Device | Android phone |
| Connection | USB data cable |
| Network | Active internet connection |
| Permissions | Administrator privileges for system repairs |

---

## Important

- Some repairs require administrator permissions.
- System-level settings may be modified during repair.
- Speed improvements are not guaranteed.
- Results depend on hardware, drivers, network conditions and Windows configuration.
- Windows Update rollback is not part of the standard repair process.

---

## Development

ThetSphere is currently under development.

More diagnostic checks, repair options and interface improvements are planned.

---

<div align="center">

  <h3>ThetSphere</h3>

  <p><i>Making USB tethering troubleshooting simpler.</i></p>

  <sub>Built for Windows. Focused on connectivity.</sub>

</div>
```
