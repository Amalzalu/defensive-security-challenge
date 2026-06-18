#!/bin/bash
LOG="/tmp/ghostledger_full.log"

UNIQUE_IPS=$(grep "Failed password" "$LOG" | awk '{print $11}' | sort -u)

for ip in $UNIQUE_IPS; do
    FAILURES=$(grep "Failed password" "$LOG" | grep "$ip" | wc -l | tr -d ' ')

    if grep "Accepted password" "$LOG" | grep -q "$ip"; then
        BREACH="YES"
    else
        BREACH="NO"
    fi

    echo "[IP] $ip | FAILURES: $FAILURES | BREACH: $BREACH"
done
