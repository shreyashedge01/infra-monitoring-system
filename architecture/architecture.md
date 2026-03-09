# Infrastructure Architecture

Client → Load Balancer → Backend Servers → Monitoring Node

Load Balancer
lb01
192.168.74.10
Nginx

Backend Servers
app01
192.168.74.11

app02
192.168.74.12

Monitoring Server
monitor01
192.168.74.13

Features running on monitor01
- Netdata monitoring dashboard
- Centralized logging using rsyslog
- Alerting system
- Automated service recovery
