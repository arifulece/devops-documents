#!/bin/bash
check_disk(){
df -h /
}
check_memory(){
free -m
}
check_cpu(){
uptime
}

check_disk
check_memory
check_cpu
