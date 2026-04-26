#!/bin/bash

# 🔥 Prevent multiple instances
if pgrep -f monitor.sh | grep -v $$ > /dev/null; then
    echo "Monitor already running. Exiting."
    exit 1
fi

PREV_PODS=""

while true
do
    TIMESTAMP=$(date)

    # CPU & MEM
    CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    MEM=$(free | awk '/Mem:/ {printf("%.2f"), $3/$2 * 100}')

    # 🔥 SAFE kubectl (avoid hang)
    CURRENT_PODS=$(timeout 2 kubectl get pods -o name 2>/dev/null | grep chaos-app | sort)

    # If kubectl fails → skip loop
    if [ -z "$CURRENT_PODS" ]; then
        echo "$TIMESTAMP | WARNING=kubectl_failed" >> system.log
        sleep 2
        continue
    fi

    # 🔥 DETECTION
    if [ "$CURRENT_PODS" != "$PREV_PODS" ] && [ -n "$PREV_PODS" ]
    then
        echo "DEBUG: Pod change detected"

        # 🔥 ALWAYS SET FAILURE TIME (CORRECT)
        FAIL_TIME=$(date +%s)
        echo "FAIL_TIME=$FAIL_TIME" > failure_time.log

        echo "$TIMESTAMP | STATUS=DOWN | CPU=$CPU | MEM=$MEM | EVENT=POD_CHANGED" >> system.log
    else
        echo "$TIMESTAMP | STATUS=RUNNING | CPU=$CPU | MEM=$MEM" >> system.log
    fi
    PREV_PODS="$CURRENT_PODS"

    sleep 2
done
