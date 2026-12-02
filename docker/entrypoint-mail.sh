#!/bin/bash
# Custom entrypoint: create mail account on first boot, then exec original DMS entrypoint
set -e

echo "[colaya] Pre-creating mail account admin@colaya.pu.gy ..."

# Only create if not exists
if ! setup email list 2>/dev/null | grep -q "admin@colaya.pu.gy"; then
    setup email add admin@colaya.pu.gy ColayaMail2026! || echo "[colaya] Account may already exist, continuing..."
fi

echo "[colaya] Account setup done. Starting DMS..."

# Pass through to the original entrypoint
exec /usr/local/bin/entrypoint.sh "$@"
