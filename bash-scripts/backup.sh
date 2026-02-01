#!/bin/bash
BACKUP_DIR="/backup"
LOG="/var/log/backup.log"
DATE=$(date +%F)

mkdir -p $BACKUP_DIR

log(){
	echo "$(date) : $1" >> $LOG
}

log "Backup started"

tar -czf $BACKUP_DIR/etc_backup_$DATE.tar.gz /etc

if [ $? -eq 0 ]; then
	log "Backup successful : etc_backup_$DATE.tar.gz"
else
	log "Backup failed"
fi

log "Backup compeleted"
