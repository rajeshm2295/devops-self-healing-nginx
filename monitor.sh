#!/bin/bash

# Define variables
URL="http://localhost"
LOG_FILE="$HOME/devops_project/monitor.log"
TIMESTAMP=$(date "+%y--%m-%d %H:%M:%S")
STATUS=$(curl --silent --output /dev/null --write-out "%{http_code}" "$URL")
#check if the status code is NOT 200
if [ "$STATUS" -ne 200 ]; then
	echo "[$TIMESTAMP] ALERT: Nginx is dow (Statu: $STATUS). Attempting restart..." >> "$LOG_FILE"

	#Try to restart Nginx (using sudo without password) 
	docker start my-devops-container >> "$LOG_FILE" 2>&1

	 #Double check if it started successfully
	NEW_STATUS=$(curl --silent --output /dev/null --write-out "%{http_code}" "$URL")
	if [ "$NEW_STATUS" -eq 200 ]; then
		echo "[$TIMESTAMP] SUCCESS: Nginx successfully restarted." >> "$LOG_FILE"
	else
		echo "[$TIMESTAMP] CRITTCAL: Restart failed. Manual intervention needed." >> "$LOG_FILE"
	fi
else
	# Optional: log  that everthing is fine  (Good for testing, delete leter so logs don't get huge)
	echo "[$TIMESTAMP] HEALTHY: Nginx is running fine." >> "$LOG_FILE"
	fi

	
