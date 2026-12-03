#!/bin/sh
set -eu

BOOKINGS_URL="${BOOKINGS_URL:-}"

# Escape characters that break JS string literals.
escaped=$(printf '%s' "$BOOKINGS_URL" | sed 's/\\/\\\\/g; s/"/\\"/g')

sed "s|__BOOKINGS_URL__|${escaped}|g" /usr/share/nginx/html/config.js.template \
  > /usr/share/nginx/html/config.js

exec nginx -g 'daemon off;'
