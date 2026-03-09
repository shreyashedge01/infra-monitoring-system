#!/bin/bash

APP1="192.168.74.11"
APP2="192.168.74.12"

check_server () {
    SERVER=$1
    RESPONSE=$(curl -s --max-time 2 http://$SERVER:5000)

    if [[ -z "$RESPONSE" ]]; then
        echo "[$(date)] $SERVER DOWN - restarting service"

        ssh infra@$SERVER "sudo systemctl restart flask-backend"

    else
        echo "[$(date)] $SERVER OK"
    fi
}

check_server $APP1
check_server $APP2
