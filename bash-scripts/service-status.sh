#!/bin/bash
if systemctl is-active --quiet httpd; then
	echo "Apache is running"
else
	echo "Apache is stoped"
fi
	if systemctl is-active --quiet ssh; then
		echo " SSH is running"
	else
		echo "SSH is stoped"
	fi
		if systemctl is-active --quiet docker; then
			echo "Docker is running"
		else
			echo "Docker is stoped"
fi
