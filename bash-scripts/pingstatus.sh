#!/bin/bash
ping -c1 google.com > /dev/null
if [ $? -eq 0 ]; then
	echo "Internet ok"
else
	echo "Internet down"
fi

