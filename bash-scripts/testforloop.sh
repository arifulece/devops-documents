#!/bin/bash
for service in httpd sshd zabbix docker firewalld
do
	if systemctl is-active --quiet $service; then
		echo "$service is running"
	else
		echo "$service is stopped"
	fi
done
