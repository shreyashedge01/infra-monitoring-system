Infrastructure Monitoring & Self-Healing System

Overview
This project demonstrates a infrastructure monitoring system built using Linux, Bash, networking, and system engineering concepts.

The system simulates a distributed backend infrastructure with load balancing, centralized logging, real-time monitoring, and automated failure recovery.

It was designed as a hands-on system engineering project to demonstrate Linux administration, networking, monitoring, and automation skills.


Infrastructure Architecture
Client → Load Balancer → Backend Servers → Monitoring Node

lb01 – Nginx Load Balancer

app01 – Flask Backend Server

app02 – Flask Backend Server

monitor01 – Monitoring, Logging, and Alerting Server


Network Design
Private infrastructure network:
192.168.74.0/24

Server IP mapping:

Server	        Role	                 IP
lb01	        Load Balancer	        192.168.74.10
app01	        Backend Server	        192.168.74.11
app02	        Backend Server	        192.168.74.12
monitor01	Monitoring Server	192.168.74.13


Technology Stack
Operating System
Linux (Ubuntu)

Virtualization
VMware Workstation

Web Framework
Python Flask

Load Balancing
Nginx

Monitoring
Netdata

Logging
rsyslog

Automation
Bash scripting

Service Management
systemd

Remote Management
SSH


System Features
1] Load Balancing
Nginx distributes incoming requests across backend servers using a round-robin algorithm.


2]Self-Healing Infrastructure
The monitoring server continuously checks backend health.
If a backend service fails, the system automatically restarts it using SSH.

3]Centralized Logging

All server logs are forwarded to the monitoring node using rsyslog.
Logs are stored at:
/var/log/central/


4]Real-Time Monitoring Dashboard

The monitoring server runs Netdata, providing a real-time infrastructure dashboard showing:
CPU usage
Memory usage
Network traffic
Disk I/O
system load
process activity

Dashboard access:
http://192.168.74.13:19999


5]Failure Alert System
The monitoring node detects service failure and performs automatic recovery.


Process:
Service failure → Monitoring detects issue → Alert triggered → Service restarted → Incident logged


Project Scripts:

scripts/
health_check.sh
Checks backend availability.

continuous_monitor.sh
Continuously monitors backend health.

alert_manager.sh
Triggers alerts and automatically restarts failed services.


Observability Components

Monitoring → Netdata
Logging → rsyslog
Alerting → Bash automation
Service Recovery → SSH + systemd


Example Failure Recovery

If backend service crashes:
Monitoring server detects failure
Alert manager triggers recovery
SSH command restarts backend service
Incident logged in alerts.log
System automatically restores service availability.


Skills Demonstrated

Linux system administration
Networking fundamentals
Load balancing architecture
Infrastructure monitoring
Centralized logging systems
Automation using Bash
Service management with systemd
Distributed infrastructure design


Use Case
This project simulates a real-world infrastructure monitoring and reliability system, similar to environments managed by system engineers and DevOps teams.

It demonstrates key principles of observability, resilience, and automated recovery.


Author
Shreya Yogesh Shedge
