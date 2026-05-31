# Automated Self-Healing Container Pipeline

A practical DevOps project migrating a legacy application monitoring system into a cloud-native, containerized infrastructure.

## Project Overview
This project demonstrates a shift from a traditional Network Operations Center (NOC) manual monitoring mindset to an automated DevOps/Site Reliability Engineering (SRE) approach. 

Instead of waiting for system alerts and manually restarting failed web servers, this project utilizes a custom automated Bash script tied to a Linux system cron schedule to ensure continuous uptime of an application running inside an isolated environment.

### Infrastructure & Tools Used
* **OS Environment:** Ubuntu Linux (CLI)
* **Containerization:** Docker (Nginx Web Server Image)
* **Automation/Scheduling:** Linux Cron Engine
* **Scripting:** Bash (CURL health-checks & container lifecycle handling)
* **Version Control:** Git & GitHub

## How It Works
1. **The Infrastructure:** An Nginx web server is deployed in a detached state inside a Docker container, mapping traffic to host port 80.
2. **The Health Check:** A Bash script (`monitor.sh`) uses `curl` to dynamically check the HTTP status code of the server. 
3. **The Auto-Healing Mechanism:** The script runs automatically every 60 seconds via `crontab`. If the Nginx container crashes or stops (returning a non-200 status code), the automation catches the failure, logs the alert payload with a timestamp, executes a `docker start`, and verifies recovery.
