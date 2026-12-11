"""Print `export` lines that turn Home Assistant add-on options into Yotube's env vars."""

import json
import shlex
import sys

ENV_NAMES = {
    "yoto_client_id": "YOTO_CLIENT_ID",
    "public_url": "PUBLIC_URL",
    "yoto_redirect_uri": "YOTO_REDIRECT_URI",
    "icon_source": "ICON_SOURCE",
    "sync_cron": "SYNC_CRON",
    "allowed_hosts": "ALLOWED_HOSTS",
    "anthropic_api_key": "ANTHROPIC_API_KEY",
    "log_level": "LOG_LEVEL",
}

with open(sys.argv[1], encoding="utf-8") as file:
    options = json.load(file)

for key, env in ENV_NAMES.items():
    value = options.get(key)
    if value is None or value == "":
        continue
    print(f"export {env}={shlex.quote(str(value))}")
