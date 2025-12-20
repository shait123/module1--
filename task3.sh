#!/bin/bash

SERVICE="httpd"
CPU_THRESHOLD=80
CHECK_INTERVAL=10
LOGFILE="/var/log/service_watchdog.log"

echo "Starting watchdog for $SERVICE..." >> "$LOGFILE"

while true; do
    # Check if service is running
    systemctl is-active --quiet "$SERVICE"
    if [ $? -ne 0 ]; then
        echo "$(date): $SERVICE is DOWN. Restarting..." >> "$LOGFILE"
        systemctl restart "$SERVICE"
        sleep "$CHECK_INTERVAL"
        continue
    fi

    # Get PID of service
    PID=$(pidof $SERVICE)

    if [ -n "$PID" ]; then
        CPU=$(ps -p $PID -o %cpu --no-headers | awk '{print int($1)}')

        if [ "$CPU" -gt "$CPU_THRESHOLD" ]; then
            echo "$(date): $SERVICE CPU usage $CPU% > $CPU_THRESHOLD%. Restarting..." >> "$LOGFILE"
            systemctl restart "$SERVICE"
        fi
    fi

    sleep "$CHECK_INTERVAL"
done



#create a monitoring daemon that auto-restarts a specific 
#service (like httpd) if it crashes or consume > 80 % cpu