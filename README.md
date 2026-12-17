# IT Infrastructure & SysAdmin Automation Scripts

Practical collection of cross-platform automation scripts and utilities for **IT Infrastructure, Linux/Windows System Administration, Networking, and Security**.

## Repository Structure
- `linux/check-server.sh` — Ubuntu Linux health check script (Disk usage, RAM utilization, and Nginx systemd status; Cronjob-ready).
- `windows/HealthCheck.ps1` — PowerShell network & service port probe (Router, AP, NAS SMB/Docker ports) with automated CSV export.
- `windows/PC-Inventory.ps1` — Automated Windows IT Asset Inventory collector (BIOS Serial, CPU, RAM, Disk, OS, IP, MAC) appending to Excel-ready CSV.
- `.gitignore` — Security rules blocking `.env`, `.key`, and `.csv` data files from being committed.

## Core Technical Highlights
- **Linux & Web Server:** Ubuntu Server, Nginx CLI & Reverse Proxy (`proxy_pass`), `systemd`, `Cronjob`, `journalctl`, log troubleshooting, file permissions (`chmod`), Bash scripting.
- **Windows & Enterprise IT:** PowerShell automation, Active Directory & GPO concepts, Windows 11 diagnostics (`winget`, Reliability Monitor), automated 3-2-1 off-site backup.
- **Networking & Security:** Cisco VLAN & Extended ACL, Tailscale Zero-Trust VPN (Auth Keys, ACLs, Serve HTTPS), Self-Hosted Vaultwarden (Docker Compose), SSH Key (`ed25519`), Firewall hardening, Pi-hole Local DNS, Docker, n8n AI ChatOps.

## Quick Usage
### Linux
```bash
chmod +x linux/check-server.sh
./linux/check-server.sh

```

### Windows (PowerShell)
```powershell
.\windows\HealthCheck.ps1
.\windows\PC-Inventory.ps1
```
