#!/bin/bash

whoami=$(whoami)
hostname=$(hostname)
osname=$(cat /etc/os-release |sed -n 1p | cut -d'=' -f2 | tr -d '"')
CPUMODEL=$(lscpu | awk -F: '/^Model name/ {gsub(/^ +/,"",$2); print$2}')
totalram=$(free -h | awk '/^Mem/ {print $2}')
usedram=$(free -h | awk '/^Mem/ {print $3}')
echo "USERNAME : $whoami"
echo "HOSTNAME : $hostname"
echo "OS : $osname"
echo "KERNEL :  $(uname -r)"
echo "CPU MODEL : $CPUMODEL"
echo "ARCHITECTURE : $(uname -m)"
echo "MEMORY : $usedram/$totalram"
echo "UPTIME : $(uptime -p)"
 
