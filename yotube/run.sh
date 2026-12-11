#!/bin/sh
# Add-on entrypoint: load the options, prepare /data, then run Yotube as its own user.
set -eu

OPTIONS=/data/options.json
if [ -f "$OPTIONS" ]; then
  eval "$(python /usr/local/lib/options_env.py "$OPTIONS")"
fi
export DATA_DIR=/data PORT=8080 HOME=/home/yotube
# Yoto only accepts http callbacks on localhost: the login ends on a page that does not
# load, and Yotube's Settings page asks for that page's address to finish connecting.
export YOTO_REDIRECT_URI="${YOTO_REDIRECT_URI:-http://localhost:8080/auth/callback}"
# Home Assistant sets TZ for every add-on; keep the image default only if it did not.
export TZ="${TZ:-UTC}"

# One-time import of an existing Yotube database (e.g. from a Docker install):
# put yotube.db in the Home Assistant "share" folder under yotube-import/.
IMPORT=/share/yotube-import/yotube.db
if [ ! -f /data/yotube.db ] && [ -f "$IMPORT" ]; then
  echo "Importing existing Yotube data from $IMPORT"
  cp "$IMPORT" /data/yotube.db
fi

# Home Assistant creates /data as root; Yotube runs as uid 1000.
chown -R 1000:1000 /data

exec setpriv --reuid=1000 --regid=1000 --init-groups /usr/local/bin/entrypoint.sh
