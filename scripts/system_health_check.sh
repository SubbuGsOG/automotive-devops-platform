
#!/bin/bash

# Automotive DevOps Platform
# Linux System Health Check

set -euo pipefail

# Project directory
PROJECT_DIR="$HOME/automotive-devops-platform"

# Log directory
LOG_DIR="$PROJECT_DIR/logs"

mkdir -p "$LOG_DIR"

# Log file
LOG_FILE="$LOG_DIR/system_health.log"

# Send terminal output to both screen and log
exec > >(tee -a "$LOG_FILE") 2>&1

echo "========================================"
echo " AUTOMOTIVE DEVOPS SYSTEM HEALTH CHECK"
echo "========================================"

echo "Execution Time : $(date)"
echo "Hostname       : $(hostname)"
echo "Operating OS   : $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Kernel Version : $(uname -r)"
echo "CPU Cores      : $(nproc)"

echo ""
echo "---------- MEMORY USAGE ----------"
free -h

echo ""
echo "---------- DISK USAGE ------------"
df -h /

echo ""
echo "---------- SYSTEM UPTIME ---------"
uptime

echo ""
echo "---------- SYSTEM INFORMATION ----"
uname -a

echo ""
echo "System health check completed."

echo "Log saved to: $LOG_FILE"

echo "========================================"
