#!/bin/bash
LOG="/var/log/system_health.sh"

log(){
	echo "$(date) : $1" >> $LOG
}

check_disk(){
	usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
	if [ $usage -gt 80 ]; then
		log "Disk usage high: $usage%"
		echo "Disk usage high: $usage%"
	else
		log "Disk ok: $usage%"
		echo "Disk ok: $usage%"
	fi
}

check_memory(){
	mem=$(free -m | awk 'NR==2 {print $3}')
	if [ $mem -gt 2000 ]; then
		log "Memory usage high: $mem"
		echo "Memory usage high: $mem"
	else
		log "Memory usage normal: $mem"
		echo "Memory usage normal: $mem"
	fi
}

check_service(){
systemctl is-active --quiet $1
if [ $? -eq 0 ]; then
	log "$1 service is running"
	echo "$1 service is running"
else
	log "$1 service is stopped"
	echo "$1 service is stopped"
fi
}

main(){
check_disk
check_memory
check_service httpd
check_service nginx
check_service docker
}

main

