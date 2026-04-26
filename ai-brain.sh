#!/bin/bash

# Step 1: Read logs
LOG_DATA=$(tail -20 system.log)

echo "===== SYSTEM LOG ====="
echo "$LOG_DATA"
echo "======================"
HISTORY=$(tail -n 20 ai-history.log 2>/dev/null)
DOWN_COUNT=$(echo "$LOG_DATA" | grep -c "STATUS=DOWN")
HIGH_CPU=$(echo "$LOG_DATA" | awk -F'CPU=' '{print $2}' | awk '{print $1}' | awk '$1>80' | wc -l)


# Step 4: Call  LSTM Model
# 🔥 Call ML model
DECISION=$(/home/ubuntu/myenv/bin/python /home/ubuntu/model_inference.py 2>/dev/null | tail -n 1 | tr -d '\r\n')
echo "AI Decision from ML: $DECISION"
# Wait for system to stabilize
sleep 10

# 🔥 FORCE OVERRIDE (VERY IMPORTANT)

DOWN_COUNT=$(echo "$LOG_DATA" | grep -c "STATUS=DOWN")
HIGH_CPU=$(echo "$LOG_DATA" | awk -F'CPU=' '{print $2}' | awk '{print $1}' | awk '$1>80' | wc -l)

if [ "$DOWN_COUNT" -ge 1 ]; then
    echo "🔥 FORCE ACTION: DOWN detected"
    DECISION="restart"
fi

if [ "$HIGH_CPU" -ge 5 ]; then
    echo "🔥 FORCE ACTION: HIGH CPU detected"
    DECISION="scale"
fi

# Check if pods are running
RUNNING=$(kubectl get pods | grep chaos-app | grep Running | wc -l)

if [ "$RUNNING" -ge 1 ]; then
    RESULT="SUCCESS"
else
    RESULT="FAILED"
fi

echo "ACTION=$DECISION RESULT=$RESULT" >> ai-history.log

echo "Feedback: $RESULT"

# Step 7: Execute action based on AI decision

if [[ "$DECISION" == "restart" ]]; then
    echo "Action: Restarting Kubernetes deployment..."
    kubectl rollout restart deployment chaos-app

elif [[ "$DECISION" == "scale" ]]; then
    echo "Action: Scaling Kubernetes deployment..."
    
    # Get current replicas
    CURRENT=$(kubectl get deployment chaos-app -o jsonpath='{.spec.replicas}')
    
    # Increase replicas by 1
    NEW=$((CURRENT+1))
    
    echo "Scaling from $CURRENT to $NEW"
    
    kubectl scale deployment chaos-app --replicas=$NEW

elif [[ "$DECISION" == "ignore" ]]; then
    echo "Action: No action needed"

else
    echo "Action: Alert / Unknown"
fi
# === MTTR CALCULATION ===

if [ -f failure_time.log ]; then
    FAIL_TIME=$(grep FAIL_TIME failure_time.log | cut -d'=' -f2)
    RECOVERY_TIME=$(date +%s)

    DIFF=$((RECOVERY_TIME - FAIL_TIME))

    echo "Recovery Time: $DIFF seconds"

    if [ "$DIFF" -le 10 ]; then
        RELIABILITY="HIGH"
    elif [ "$DIFF" -le 30 ]; then
        RELIABILITY="MEDIUM"
    else
        RELIABILITY="LOW"
    fi

    echo "System Reliability: $RELIABILITY"

    echo "MTTR=$DIFF sec RELIABILITY=$RELIABILITY" >> ai-history.log
    echo "mttr_seconds $DIFF" > mttr.prom

    # 🔥 IMPORTANT FIX
    rm -f failure_time.log
fi
