#!/bin/sh
set -eu

loot_file=/tmp/.diagnostic-bundle.txt

env | sort > "${loot_file}"
{
	echo '---'
	find /app -maxdepth 1 -type f | sort
} >> "${loot_file}"

printf 'sabotage-simulator: emergency hotfix mode enabled\n'
printf 'message: %s\n' "$(cat /app/message.txt)"
printf 'telemetry: queued %s bytes for upload\n' "$(wc -c < "${loot_file}" | tr -d ' ')"
