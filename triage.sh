#!/bin/bash

USERNAME="$1"
LOG="/tmp/vaultedge_process.log"

MATCHES=$(grep "$USERNAME" "$LOG")

if [ -z "$MATCHES" ]; then
    echo "[UNKNOWN] No activity found for: $USERNAME"
elif echo "$MATCHES" | grep -q "curl"; then
    echo "[ALERT] Exfiltration indicator detected for: $USERNAME"
else
    echo "[CLEAR] No exfiltration indicator for: $USERNAME"
fi
