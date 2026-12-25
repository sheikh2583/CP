#!/bin/bash

# Move to script's directory
cd "$(dirname "$0")"

# Get current timestamp
timestamp=$(date "+%Y-%m-%d %H:%M:%S")
msg="${1:-Auto update at $timestamp}"

# Git operations
git add .
git commit -m "$msg"
git pull --rebase origin main
git push

# Log commit to local file
echo "[$timestamp] $msg" >> .gitlog.txt

