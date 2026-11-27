#!/bin/bash
# check_mem.sh - Simple Nagios plugin to check memory usage
WARN=${1:-85}
CRIT=${2:-95}

MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')

if [ -z "$MEM_TOTAL" ] || [ "$MEM_TOTAL" -eq 0 ]; then
    echo "UNKNOWN - Unable to determine memory metrics"
    exit 3
fi

MEM_PCT=$(( 100 * MEM_USED / MEM_TOTAL ))

if [ "$MEM_PCT" -ge "$CRIT" ]; then
    echo "CRITICAL - Memory usage is ${MEM_PCT}% (${MEM_USED}MB of ${MEM_TOTAL}MB) | mem_pct=${MEM_PCT}%;${WARN};${CRIT};0;100"
    exit 2
elif [ "$MEM_PCT" -ge "$WARN" ]; then
    echo "WARNING - Memory usage is ${MEM_PCT}% (${MEM_USED}MB of ${MEM_TOTAL}MB) | mem_pct=${MEM_PCT}%;${WARN};${CRIT};0;100"
    exit 1
else
    echo "OK - Memory usage is ${MEM_PCT}% (${MEM_USED}MB of ${MEM_TOTAL}MB) | mem_pct=${MEM_PCT}%;${WARN};${CRIT};0;100"
    exit 0
fi
