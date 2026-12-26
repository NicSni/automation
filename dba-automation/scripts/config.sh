#!/usr/bin/env bash

CONFIG_FILE="${1:-config/database.conf}"
if [[ ! -f "$CONFIG_FILE" || ! -r "$CONFIG_FILE"  ]]; then
    echo "ERROR: file not found or unreadable."
    exit 1
fi

if grep -q '^backup_enabled=false$' "$CONFIG_FILE"; then
    sed -i 's/^backup_enabled=false$/backup_enabled=true/' "$CONFIG_FILE"
    echo "Backup enabled."
    exit 0
elif grep -q '^backup_enabled=true$' "$CONFIG_FILE"; then
    echo "Backup already enabled."
    exit 0
else
    echo "ERROR: backup_enabled setting not found."
    exit 1
fi

