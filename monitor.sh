#!/bin/bash
# Description: This script monitors the health of a Docker container and restarts it if it goes down.
# It simulates a basic fault tolerance mechanism using Linux Command Line and Docker.

CONTAINER_NAME="app_container"
LOG_FILE="/var/log/container_monitor.log"

echo "$(date): Starting container monitor for $CONTAINER_NAME..." | tee -a $LOG_FILE

while true; do
  # Check if the container is running
  if ! docker ps | grep -q $CONTAINER_NAME; then
    echo "$(date): WARNING - Container $CONTAINER_NAME is not running! Attempting to restart..." | tee -a $LOG_FILE
    
    # Attempt to restart the container
    docker start $CONTAINER_NAME
    
    if [ $? -eq 0 ]; then
      echo "$(date): SUCCESS - Container $CONTAINER_NAME restarted successfully." | tee -a $LOG_FILE
    else
      echo "$(date): ERROR - Failed to restart container $CONTAINER_NAME." | tee -a $LOG_FILE
      # Here you could add AWS CLI commands to trigger an SNS alert or launch a new EC2 instance
    fi
  fi
  sleep 10
done
