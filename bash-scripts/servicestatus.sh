#!/bin/bash
check_service(){
systemctl is-active --quiet $1

if [ $? -eq 0 ]; then
	echo "$1 ir running"
else
	echo "$1 is stopped"
fi
}

check_service httpd
check_service nginx
check_service docker


