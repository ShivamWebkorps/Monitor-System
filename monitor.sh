#!/bin/bash

LOGFILE="server.log"

echo "======================" >> "$LOGFILE"
echo "SERVER HEALTH CHECK" >> "$LOGFILE"
date >> "$LOGFILE"

echo "" >> "$LOGFILE"
echo "UPTIME:" >> "$LOGFILE"
uptime >> "$LOGFILE"

echo "" >> "$LOGFILE"
echo "DISK USAGE:" >> "$LOGFILE"
df -h / >> "$LOGFILE"

echo "" >> "$LOGFILE"

USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current disk usage: $USAGE%" >> "$LOGFILE"

if [ "$USAGE" -gt 80 ]
then
    echo "ALERT: Disk usage is above 80%!" | tee -a "$LOGFILE"
else
    echo "Disk usage is normal." >> "$LOGFILE"
fi

echo "======================" >> "$LOGFILE"

echo "Monitoring complete!"
