#!/bin/bash
# =====================================================
# Container Health and Log Monitoring Script
# Project: BrokenCrystals
# Description: Checks container health and aggregates logs.
# =====================================================

# Set project name (change if needed)
PROJECT_NAME="brokencrystals"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/${PROJECT_NAME}_logs_$TIMESTAMP.txt"

# Create logs directory if not exists
mkdir -p "$LOG_DIR"

echo "=====================================================" | tee -a "$LOG_FILE"
echo "🩺  Container Health and Log Monitoring - $TIMESTAMP" | tee -a "$LOG_FILE"
echo "=====================================================" | tee -a "$LOG_FILE"

echo -e "\n Checking running containers..." | tee -a "$LOG_FILE"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | tee -a "$LOG_FILE"

echo -e "\n Inspecting health status for $PROJECT_NAME container..." | tee -a "$LOG_FILE"
if docker ps --format '{{.Names}}' | grep -q "^$PROJECT_NAME$"; then
    docker inspect --format='Name: {{.Name}} | Health: {{.State.Health.Status}}' "$PROJECT_NAME" 2>/dev/null | tee -a "$LOG_FILE"
else
    echo " Container '$PROJECT_NAME' not running!" | tee -a "$LOG_FILE"
fi

echo -e "\n Collecting logs from all containers..." | tee -a "$LOG_FILE"
for container in $(docker ps -q); do
    cname=$(docker inspect --format='{{.Name}}' "$container" | sed 's/^\/ //')
    echo -e "\n----- Logs for $cname -----" | tee -a "$LOG_FILE"
    docker logs --tail 50 "$container" 2>&1 | tee -a "$LOG_FILE"
done

echo -e "\n Monitoring complete. Logs saved to: $LOG_FILE"
