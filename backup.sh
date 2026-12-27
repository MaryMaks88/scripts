#!/bin/bash
if [ ! -d "$1" ]; then
	echo "Wrong path"
	exit 1
fi
mkdir -p ~/backups
archive=~/backups/backup_"$(date +%F)".tar.gz
tar -czf "$archive" -C "$(dirname "$1")" "$(basename "$1")"

echo "Назва архіву: $(basename "$archive")"
echo "Розмір архіву: $(du -h "$archive" | cut -f1)"
