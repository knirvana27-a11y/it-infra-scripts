#!/bin/bash
echo "=== Server Health Check ==="
date
echo "--- Disk Usage ---"
df -h /
echo "--- RAM Usage ---"
free -h
echo "--- Nginx Status ---"
systemctl is-active nginx
