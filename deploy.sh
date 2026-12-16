#!/bin/bash
set -euo pipefail

SERVER="$1"
OPTS="-o StrictHostKeyChecking=accept-new"

scp $OPTS target/demo-app.jar demo-app.service "$SERVER:/tmp/"

ssh $OPTS "$SERVER" '
  set -e
  mkdir -p ~/demo-app
  mv /tmp/demo-app.jar ~/demo-app/
  sudo mv /tmp/demo-app.service /etc/systemd/system/
  sudo systemctl daemon-reload
  sudo systemctl enable demo-app
  sudo systemctl restart demo-app
  curl --fail --retry 5 --retry-delay 2 --retry-connrefused http://localhost:8081
'
