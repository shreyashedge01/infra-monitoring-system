#!/bin/bash

LOGFILE=~/monitoring/alerts.log

alert() {

SERVER=$1
MESSAGE=$2

echo "[$(date)] ALERT: $SERVER -> $MESSAGE" | tee -a $LOGFILE

}

check_server() {

SERVER_IP=$1
SERVER_NAME=$2

STATUS=$(curl -s --max-time 2 http://$SERVER_IP:5000)

if [[ "$STATUS" == "" ]]; then

alert "$SERVER_NAME" "SERVER DOWN"

ssh infra@$SERVER_IP "sudo systemctl restart flask-backend"

alert "$SERVER_NAME" "SERVICE RESTART TRIGGERED"

else

echo "[$(date)] $SERVER_NAME healthy" >> $LOGFILE

fi

}

check_server 192.168.74.11 app01
check_server 192.168.74.12 app02
