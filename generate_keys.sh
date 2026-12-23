#!/bin/bash
# Creates demo SSH key pairs for the three sample employees.
# Run from the project folder:  bash generate_keys.sh
set -e
mkdir -p files/keys
for u in rahul priya amit; do
  if [ ! -f "files/keys/$u" ]; then
    ssh-keygen -t ed25519 -f "files/keys/$u" -N "" -C "$u@lab"
  else
    echo "files/keys/$u already exists, skipping"
  fi
done
ls -l files/keys
