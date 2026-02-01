#!/bin/bash
read -p "Enter your service name: " service

if systemctl is-active --quiet $service; then
	echo "$service is running"
else
	echo "$service is stopped"
fi

read -p "Enter the disk threshold (%): " limit
disk=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ $disk -gt $limit ]; then
	echo " Disk usage exceeded: $disk%"
else
	echo "Disk usage ok : $disk%"
fi
