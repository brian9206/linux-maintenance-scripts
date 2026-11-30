#!/bin/sh

cat << 'EOF' | sudo tee /etc/update-motd.d/99-sysinfo
#!/bin/bash

BOLD="\e[1m"
CYAN="\e[36m"
GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
RESET="\e[0m"

HOSTNAME=$(hostname -f 2>/dev/null || hostname)
IP_ADDR=$(hostname -I | awk '{print $1}')
UPTIME=$(uptime -p | sed 's/^up //')
LOAD=$(awk '{print $1", "$2", "$3}' /proc/loadavg)
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')
MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
DISK_INFO=$(df -h / | awk 'NR==2 {print $3"/"$2" ("$5")"}')

echo -e "${BOLD}${CYAN}==================================================${RESET}"
echo -e " ${BOLD}Host:${RESET}   ${GREEN}${HOSTNAME}${RESET} (${IP_ADDR})"
echo -e " ${BOLD}Uptime:${RESET} ${UPTIME}  |  ${BOLD}Load:${RESET} ${LOAD}"
echo -e " ${BOLD}Memory:${RESET} ${MEM_USED} / ${MEM_TOTAL}  |  ${BOLD}Disk (/):${RESET} ${DISK_INFO}"

if command -v docker >/dev/null 2>&1; then
    RUNNING=$(docker ps -q 2>/dev/null | wc -l)
    TOTAL=$(docker ps -aq 2>/dev/null | wc -l)
    echo -e " ${BOLD}Docker:${RESET} ${RUNNING} running / ${TOTAL} total containers"
fi

if [ -f /var/run/reboot-required ]; then
    echo -e " ${BOLD}${YELLOW}[!] System reboot required${RESET}"
fi
echo -e "${BOLD}${CYAN}==================================================${RESET}"
EOF

sudo chmod +x /etc/update-motd.d/99-sysinfo