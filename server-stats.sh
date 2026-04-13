#!/bin/bash

# Server Performance Stats Analysis Script
# This script provides a quick overview of server health and resource usage.

# Colors for better readability
RESET='\033[0m'
BOLD='\033[1m'
CYAN='\033[36m'
GREEN='\033[32m'
YELLOW='\033[33m'
RED='\033[31m'

echo -e "${CYAN}${BOLD}================================================================${RESET}"
echo -e "${CYAN}${BOLD}                 SERVER PERFORMANCE STATISTICS                 ${RESET}"
echo -e "${CYAN}${BOLD}================================================================${RESET}"

# 1. Total CPU Usage
cpu_usage=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
echo -e "${GREEN}${BOLD}Total CPU Usage:${RESET} ${cpu_usage}%"

# 2. Total Memory Usage
echo -e "\n${GREEN}${BOLD}Total Memory Usage:${RESET}"
free -m | awk -v bold="$BOLD" -v reset="$RESET" 'NR==2{printf "  Used: %sMB / Total: %sMB (%.2f%%)\n  Free: %sMB\n", $3, $2, $3*100/$2, $4}'

# 3. Total Disk Usage
echo -e "\n${GREEN}${BOLD}Total Disk Usage:${RESET}"
df -h --total | grep 'total' | awk '{printf "  Used: %s / Total: %s (%s usage)\n", $3, $2, $5}'

# 4. Top 5 Processes by CPU Usage
echo -e "\n${GREEN}${BOLD}Top 5 Processes by CPU Usage:${RESET}"
echo -e "${YELLOW}  PID     USER      %CPU    COMMAND${RESET}"
ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6 | tail -n 5 | awk '{printf "  %-7s %-10s %-7s %s\n", $1, $2, $3, $4}'

# 5. Top 5 Processes by Memory Usage
echo -e "\n${GREEN}${BOLD}Top 5 Processes by Memory Usage:${RESET}"
echo -e "${YELLOW}  PID     USER      %MEM    COMMAND${RESET}"
ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6 | tail -n 5 | awk '{printf "  %-7s %-10s %-7s %s\n", $1, $2, $3, $4}'

# --- Stretch Goals ---
echo -e "\n${CYAN}${BOLD}------------------- Additional System Stats -------------------${RESET}"

# OS Version
os_version=$(grep "PRETTY_NAME" /etc/os-release | cut -d "=" -f 2 | tr -d '"')
echo -e "${GREEN}OS Version:${RESET}      $os_version"

# Uptime
uptime_info=$(uptime -p)
echo -e "${GREEN}Uptime:${RESET}          $uptime_info"

# Load Average
load_avg=$(uptime | awk -F'load average:' '{ print $2 }' | sed 's/^ //')
echo -e "${GREEN}Load Average:${RESET}    $load_avg"

# Logged in Users
users_count=$(who | wc -l)
echo -e "${GREEN}Logged Users:${RESET}    $users_count"

# Failed Login Attempts
if [ -f /var/log/auth.log ]; then
    failed_logins=$(grep "Failed password" /var/log/auth.log | wc -l)
elif [ -f /var/log/secure ]; then
    failed_logins=$(grep "Failed password" /var/log/secure | wc -l)
else
    failed_logins="N/A (Log file not found)"
fi
echo -e "${GREEN}Failed Logins:${RESET}   $failed_logins"

echo -e "${CYAN}${BOLD}================================================================${RESET}"
