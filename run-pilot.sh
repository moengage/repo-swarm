#!/bin/bash
set -euo pipefail

PYTHON=/home/ubuntu/repo-swarm/.venv/bin/python

# Load env
set -a
source /home/ubuntu/repo-swarm/.env.local
set +a

cd /home/ubuntu/repo-swarm/src

echo "=== Starting Temporal Worker ==="
$PYTHON -m investigate_worker > /tmp/worker.log 2>&1 &
WORKER_PID=$!
echo "Worker PID: $WORKER_PID"
sleep 5

echo "=== Starting Investigation Client ==="
$PYTHON -m client investigate 2>&1
CLIENT_EXIT=$?

echo "=== Client exited with code $CLIENT_EXIT ==="
echo "Stopping worker..."
kill $WORKER_PID 2>/dev/null || true

echo "Done. Check /home/ubuntu/repo-swarm/temp/ for results."
