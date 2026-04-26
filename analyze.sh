#!/bin/bash

echo "---- SYSTEM ANALYSIS ----"

# -------------------------------
# 🔁 GLOBAL COOLDOWN FOR RESTART
# -------------------------------

LAST_TIME=$(grep "ACTION=FORCED_RESTART" system.log | tail -1 | awk '{print $4}')
CURRENT_TIME=$(date +%s)

SKIP_RESTART=false

if [ ! -z "$LAST_TIME" ]
then
    LAST_SECONDS=$(date -d "$LAST_TIME" +%s 2>/dev/null)
    DIFF=$((CURRENT_TIME - LAST_SECONDS))

    if [ "$DIFF" -lt 60 ]
    then
        echo "⏳ Restart cooldown active..."
        SKIP_RESTART=true
    fi
fi


# -------------------------------
# 🔁 RESTART ANALYSIS
# -------------------------------

RESTARTS=$(grep "ACTION=RESTART" system.log | wc -l)

if [ "$RESTARTS" -gt 5 ] && [ "$SKIP_RESTART" = false ]
then
    echo "⚠ Too many restarts ($RESTARTS) → Taking action"

    docker rm -f chaos-container 2>/dev/null
    docker run -d -p 8086:80 --name chaos-container chaos-app

    echo "$(date) | ACTION=FORCED_RESTART" >> system.log
else
    echo "✅ Restart count normal ($RESTARTS)"
fi


# -------------------------------
# 🔥 CPU ANALYSIS (SPIKE BASED)
# -------------------------------

RECENT_CPU=$(tail -10 system.log | awk -F'CPU=' '{print $2}' | awk '{print $1}' | awk '$1 > 50' | wc -l)

if [ "$RECENT_CPU" -ge 1 ]
then
    echo "⚠ High CPU spike detected"

    echo "$(date) | ACTION=CPU_ALERT" >> system.log
    echo "$(date) | SUGGESTION=Scale system (add more instances)" >> system.log

else
    echo "✅ CPU usage normal"
fi


# -------------------------------
# 💾 MEMORY ANALYSIS (SMART + COOLDOWN)
# -------------------------------

RECENT_MEM=$(tail -10 system.log | awk -F'MEM=' '{print $2}' | awk '{print $1}' | awk '$1 > 70' | wc -l)

LAST_MEM_ACTION=$(grep "ACTION=MEMORY_RESTART" system.log | tail -1 | awk '{print $4}')

SKIP_MEMORY=false

if [ ! -z "$LAST_MEM_ACTION" ]
then
    LAST_SECONDS=$(date -d "$LAST_MEM_ACTION" +%s 2>/dev/null)
    DIFF=$((CURRENT_TIME - LAST_SECONDS))

    if [ "$DIFF" -lt 60 ]
    then
        echo "⏳ Memory cooldown active..."
        SKIP_MEMORY=true
    fi
fi

if [ "$RECENT_MEM" -ge 2 ] && [ "$SKIP_MEMORY" = false ]
then
    echo "⚠ High Memory → Restarting container"

    docker rm -f chaos-container 2>/dev/null
    docker run -d -p 8086:80 --name chaos-container chaos-app

    echo "$(date) | ACTION=MEMORY_RESTART" >> system.log

else
    echo "✅ Memory usage normal"
fi


# -------------------------------
# 📦 DISK ANALYSIS
# -------------------------------

DISK=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ "$DISK" -gt 80 ]
then
    echo "⚠ Disk full → Cleaning up"

    rm -f temp_file

    echo "$(date) | ACTION=DISK_CLEANUP" >> system.log
else
    echo "✅ Disk usage normal"
fi
