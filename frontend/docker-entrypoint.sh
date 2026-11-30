#!/bin/sh
set -eu

BACKEND="${API_PROXY_TARGET:-http://api:8000}"
BACKEND=$(printf '%s' "$BACKEND" | sed 's|/*$||')

sed -i "s|__API_PROXY_TARGET__|$BACKEND|g" /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
