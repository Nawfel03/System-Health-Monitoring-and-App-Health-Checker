#!/bin/bash

# Threshold limits (in percentage)
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
PROC_THRESHOLD=300
LOG_FILE="system_health.log"

# Get current date and time
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Collect system metrics
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)
MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100}' | cut -d. -f1)
DISK_USAGE=$(df / | grep / | awk '{print $5}' | tr -d '%')
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "=== System Health Check [$TIMESTAMP] ===" | tee -a "$LOG_FILE"
echo "CPU Usage: ${CPU_USAGE}% | Memory Usage: ${MEM_USAGE}% | Disk Usage: ${DISK_USAGE}% | Processes: ${PROCESS_COUNT}" | tee -a "$LOG_FILE"

# Check CPU
if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: High CPU usage detected (${CPU_USAGE}%)" | tee -a "$LOG_FILE"
fi

# Check Memory
if [ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]; then
    echo "ALERT: High Memory usage detected (${MEM_USAGE}%)" | tee -a "$LOG_FILE"
fi

# Check Disk
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: High Disk usage detected (${DISK_USAGE}%)" | tee -a "$LOG_FILE"
fi

# Check Running Processes
if [ "$PROCESS_COUNT" -gt "$PROC_THRESHOLD" ]; then
    echo "ALERT: High number of running processes (${PROCESS_COUNT})" | tee -a "$LOG_FILE"
fi

echo "" >> "$LOG_FILE"
