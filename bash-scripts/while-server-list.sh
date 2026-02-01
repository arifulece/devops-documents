#!/bin/bash
for server in $(cat serveriplist.txt)
do
	echo "==========Enter $server====="
	ping -c 2 $server
done
