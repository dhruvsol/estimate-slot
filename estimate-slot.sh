#!/usr/bin/env bash

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --url) RPC_URL="$2"; shift ;;
        --slot) TARGET_SLOT="$2"; shift ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

if [[ -z "$RPC_URL" || -z "$TARGET_SLOT" ]]; then
    echo "Usage: $0 --url <RPC_URL> --slot <TARGET_SLOT>"
    exit 1
fi

CURRENT_SLOT=$(solana slot --url "$RPC_URL" 2>/dev/null)
if [[ -z "$CURRENT_SLOT" ]]; then
    echo "Failed to fetch current slot."
    exit 1
fi

SLOT_TIME_SEC="0.4"
SLOT_DIFF=$((TARGET_SLOT - CURRENT_SLOT))

if [[ "$SLOT_DIFF" -lt 0 ]]; then
    echo "The target slot has already passed."
    exit 0
fi

SECONDS_UNTIL=$(echo "$SLOT_DIFF * $SLOT_TIME_SEC" | bc)

DAYS=$(echo "$SECONDS_UNTIL/86400" | bc)
HOURS=$(echo "($SECONDS_UNTIL%86400)/3600" | bc)
MINUTES=$(echo "($SECONDS_UNTIL%3600)/60" | bc)

echo "Time from now: ${DAYS}d ${HOURS}h ${MINUTES}m"

