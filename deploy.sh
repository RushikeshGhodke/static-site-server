#!/usr/bin/env bash

set -e

# ---- CONFIG ----
KEY="key.pem"
USER="ubuntu"
HOST="ec2-PUBLIC_IP.REGION.compute.amazonaws.com"
REMOTE_DIR="/var/www/html"
LOCAL_DIR="./"
# ----------------

echo "Deploying static site to $HOST..."

rsync -avz \
  --delete \
  -e "ssh -i $KEY" \
  --rsync-path="sudo rsync" \
  "$LOCAL_DIR" \
  "$USER@$HOST:$REMOTE_DIR"

echo "Deployment complete"

