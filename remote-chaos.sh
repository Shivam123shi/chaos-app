#!/bin/bash

TARGET_IP="35.168.180.197"

while true
do
    echo "Injecting chaos on remote system..."

    ssh -i terraform-key.pem ubuntu@$TARGET_IP "docker stop chaos-container"

    sleep 30
done
