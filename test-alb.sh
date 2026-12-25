#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <alb-dns-name>" >&2
  exit 2
fi
url="http://$1"
for i in {1..10}; do
  printf '\nRequest %02d: ' "$i"
  curl --fail --silent --show-error --max-time 10 "$url/"
  sleep 1
done
