#!/bin/bash
read -p "Enter disk usage: " usage
if [ $usage -ge 80 ]; then
	echo "Warning! disk usage high"
else
	echo "Disk usage normal"
fi
