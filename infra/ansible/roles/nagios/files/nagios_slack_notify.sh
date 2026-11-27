#!/bin/bash
# nagios_slack_notify.sh - Sends alert notifications to Slack or logs them
MESSAGE="$1"
LOGFILE="/var/log/nagios4/slack_notifications.log"

mkdir -p /var/log/nagios4
echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" >> "$LOGFILE"

if [ -n "$SLACK_WEBHOOK_URL" ]; then
    PAYLOAD=$(printf '{"text": "%s"}' "$MESSAGE")
    curl -s -X POST -H 'Content-type: application/json' --data "$PAYLOAD" "$SLACK_WEBHOOK_URL" >> "$LOGFILE" 2>&1
fi

exit 0
