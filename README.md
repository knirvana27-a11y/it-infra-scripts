# IT Infrastructure & SysAdmin Automation Scripts

Personal collection of practical scripts and lab utilities for **IT Infrastructure, Linux System Administration, Networking, and Automation**.

## Scripts Included
- `check-server.sh` — Ubuntu Linux health check script (Disk usage, RAM utilization, and Nginx service status).
- `.gitignore` — Security rule blocking `.env` files, API tokens, and credentials from being committed.

## Core Technical Highlights
- **Linux & Web Server:** Ubuntu Server, Nginx CLI configuration, `systemd`, log troubleshooting, file permissions (`chmod`), Bash scripting.
- **Windows & Automation:** PowerShell health-check & PC inventory scripts, automated off-site 3-2-1 backup, n8n AI ChatOps workflows.
- **Networking & Security:** SSH Key (`ed25519`), Tailscale Zero-Trust VPN, Firewall hardening, Pi-hole DNS, Docker.

## Usage
```bash
chmod +x check-server.sh
./check-server.sh
```
