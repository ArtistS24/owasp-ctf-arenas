#!/bin/bash
set -euo pipefail

# Run from script directory so Docker build context always resolves cleanly
cd "$(dirname "$0")"

IMAGE="corplink-lab"
CONTAINER="corplink-lab"
PORT=8080

docker rm -f "$CONTAINER" >/dev/null 2>&1 || true
echo "[*] Building image..."
docker build -t "$IMAGE" .
echo "[*] Starting on 127.0.0.1:$PORT..."
# Bind strictly to localhost to match SECURITY.md lab isolation policy
docker run -d --name "$CONTAINER" -p "127.0.0.1:$PORT:80" "$IMAGE"
echo ""
echo "[+] CorpLink PHP Lab running at http://localhost:$PORT"
echo "[*] To stop: bash stop.sh"
