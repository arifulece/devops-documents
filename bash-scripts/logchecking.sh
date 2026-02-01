#!/bin/bash
LOG="/var/log/httpd/error_log"

log(){
	echo "$(date) : $1"
}
