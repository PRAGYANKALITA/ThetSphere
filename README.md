<div align="center">

  <h1>◈ ThetSphere</h1>

  <p><strong>Diagnose. Detect. Fix.</strong></p>

  <p>
    A Windows utility to detect, diagnose and automatically fix
    common USB tethering performance issues.
  </p>

  <img src="https://img.shields.io/badge/Platform-Windows-0078D4?style=flat-square&logo=windows&logoColor=white">
  <img src="https://img.shields.io/badge/Network-USB_Tethering-555555?style=flat-square">
  <img src="https://img.shields.io/badge/Status-Under_Development-orange?style=flat-square">

</div>

---

## About

**ThetSphere** is a Windows utility designed to simplify USB tethering troubleshooting.

It detects active USB tethering adapters, analyzes network configurations, identifies potential bottlenecks and applies available fixes through a dedicated client interface.

No need to manually navigate Windows settings or execute multiple PowerShell commands.

---

## Features

<table>
  <tr>
    <td width="50%">
      <h3>01 / Auto Detection</h3>
      Automatically identifies active USB tethering adapters.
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
      Checks IPv6 connectivity and applies appropriate MTU settings.
    </td>
    <td>
      <h3>06 / USB Power Management</h3>
      Adjusts USB power-saving configurations.
    </td>
  </tr>
</table>

---

## Issues It Addresses

| Problem | Solution |
|:--|:--|
| Incorrect DNS | DNS configuration repair |
| IPv6 connectivity | IPv6 configuration |
| MTU inconsistencies | MTU adjustment |
| USB selective suspend | Power management adjustment |
| Adapter instability | Network diagnostics |
| Unexpected speed drops | Connectivity troubleshooting |

---

## How It Works

<div align="center">

  <b>01</b> &nbsp; Connect your phone

  ↓

  <b>02</b> &nbsp; Enable USB tethering

  ↓

  <b>03</b> &nbsp; Launch ThetSphere

  ↓

  <b>04</b> &nbsp; Detect USB adapter

  ↓

  <b>05</b> &nbsp; Run diagnostics

  ↓

  <b>06</b> &nbsp; Apply available fixes

  ↓

  <b>07</b> &nbsp; Verify connection

</div>

---

## Background

ThetSphere originated from investigating an unexpected performance drop in 5G USB tethering on Windows 10.

During testing, a Samsung phone that previously achieved download speeds above 300 Mbps through USB tethering became limited to approximately 10–12 Mbps.

Further investigation identified several potential contributing factors:

- USB network adapter resets.
- Incorrect DNS configuration.
- IPv6 connectivity issues.
- MTU and path MTU inconsistencies.
- USB power management settings.

Switching to Wi-Fi using the same phone and SIM produced significantly better speeds, helping isolate the problem to the USB tethering path.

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

## Important Notes

- Some operations require administrator privileges.
- System-level configurations may be modified.
- Speed improvements are not guaranteed.
- Results depend on hardware, drivers and network conditions.
- Windows Update rollback is not included in standard repairs.

---

## Development Status

ThetSphere is currently under development.

More diagnostic checks, repair options and client interface improvements are planned.

---

<div align="center">

  <h3>◈ ThetSphere</h3>

  <i>Making USB tethering troubleshooting simpler.</i>

  <br><br>

  <sub>Built for Windows. Focused on connectivity.</sub>

</div>
