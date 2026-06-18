#!/bin/bash
LOG="/tmp/vaultedge_auth.log"
THRESHOLD=5
grep "Failed password" "$LOG" \
 | awk '{print $9}' \
 | sort \
 | uniq -c \
 | sort -rn \
 | while read count user; do
     if [ "$count" -gt "$THRESHOLD" ]; then
       echo "BREACH: $user ($count failures)"
     fi
   done
