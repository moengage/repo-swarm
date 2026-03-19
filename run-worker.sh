#!/bin/bash
set -euo pipefail

PYTHON=/home/ubuntu/repo-swarm/.venv/bin/python

# Load env
set -a
source /home/ubuntu/repo-swarm/.env.local
set +a

cd /home/ubuntu/repo-swarm/src

echo "=== Starting Temporal Worker ==="
exec $PYTHON -m investigate_worker
