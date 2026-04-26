#!/bin/bash

echo "🔥 Starting CONTROLLED CHAOS TEST..."

# -------------------------------
# STEP 1: POD DELETE (FAILURE)
# -------------------------------
echo "💥 [STEP 1] Pod Failure (DELETE)"

POD=$(kubectl get pods | grep chaos-app | awk '{print $1}' | head -1)

if [ -n "$POD" ]; then
    kubectl delete pod $POD
else
    echo "⚠️ No pod found"
fi

# 🔥 Give enough DOWN time
sleep 10


# -------------------------------
# STEP 2: CPU STRESS (SCALE)
# -------------------------------
echo "🔥 [STEP 2] CPU Stress (ALL CORES)"

CORES=$(nproc)

for i in $(seq 1 $CORES)
do
    timeout 40 bash -c "while :; do :; done" &
done

wait

echo "🔥 CPU Stress completed"
sleep 5


# -------------------------------
# STEP 3: MEMORY STRESS (SCALE)
# -------------------------------
echo "💾 [STEP 3] Memory Stress"

python3 -c "
a=[]
for i in range(6):
    a.append(' ' * (200 * 1024 * 1024))
import time
time.sleep(40)
"

echo "💾 Memory Stress completed"
sleep 5


# -------------------------------
# STEP 4: DISK CHAOS
# -------------------------------
echo "📦 [STEP 4] Disk Stress"

fallocate -l 300M temp_file 2>/dev/null
sleep 15
rm -f temp_file

echo "📦 Disk Stress completed"

echo "✅ FULL CHAOS TEST DONE"
