#! /bin/bash

echo "=============================="
echo "checking system health"
echo "=============================="


  cpuIdle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}'| cut -d'%' -f1)
  cpu_usage=$(awk "BEGIN {print 100 - $cpuIdle}")
  echo "The idle cpu percentage is $cpuIdle"
  echo "The cpu usage percentage is $cpu_usage"

 ##########################################
# Memory Usage
##########################################

memory_total=$(free -m | awk '/Mem:/ {print $2}')
memory_used=$(free -m | awk '/Mem:/ {print $3}')
memory_free=$(free -m | awk '/Mem:/ {print $4}')
memory_perc=$(awk "BEGIN {printf \"%.2f\", ($memory_used/$memory_total)*100}")

echo "========== MEMORY =========="
echo "Total Memory : ${memory_total} MB"
echo "Used Memory  : ${memory_used} MB"
echo "Free Memory  : ${memory_free} MB"
echo "Usage        : ${memory_perc}%"
echo

##########################################
# Disk Usage
##########################################

DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')
DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')
DISK_PERCENT=$(df -h / | awk 'NR ==2 {print $5}')

echo "========== DISK =========="
echo "Total Disk : $DISK_TOTAL"
echo "Used Disk  : $DISK_USED"
echo "Free Disk  : $DISK_FREE"
echo "Usage      : $DISK_PERCENT"
echo


##########################################
# Load Average
##########################################

echo "========== LOAD AVERAGE =========="
uptime | awk -F 'load average:' '{print $2}'



##########################################
# Top 5 CPU Processes
##########################################
echo "========== TOP 5 PROCESSES BY CPU =========="
ps -eo pid,user,comm,%cpu --sort=-%cpu | head -6

##########################################
# Top 5 Memory Processes
##########################################

echo "========== TOP 5 PROCESSES BY MEMORY =========="
ps -eo pid,user,comm,%mem --sort=-%mem | head -6
echo

##########################################
# Failed Login Attempts
##########################################

echo "========== FAILED LOGIN ATTEMPTS =========="

