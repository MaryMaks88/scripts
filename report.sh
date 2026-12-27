#!/bin/bash
mkdir -p report
ls ~/Documents/study > report/files.txt
grep ' install ' /var/log/dpkg.log > report/install.txt
echo "Встановлень: $(wc -l < report/install.txt)"



