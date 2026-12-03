#!/bin/sh
# wait for logs to appear
until [ -d /data/xnat/home/logs ]; do sleep 1; done
count=`ls -1 *.log 2>/dev/null |wc -l`
while [ "$count" -eq 0 ]; do
	sleep 5
	count=`ls -1 *.log 2>/dev/null |wc -l`
done
sleep 5
# Display logs to stdout
tail -F /data/xnat/home/logs/*.log
