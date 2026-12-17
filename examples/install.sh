#!/usr/bin/env bash
set -euo pipefail

cd /app
mkdir -p private/files
if [ ! -f private/hash_salt.txt ]; then
  openssl rand -hex 32 > private/hash_salt.txt
fi

/usr/local/bin/composer install
if [ "${1:-}" = "--force" ]; then
  /app/vendor/bin/drush sql:drop -y --extra=--skip-ssl
fi
if [ "$(/app/vendor/bin/drush status --field=bootstrap 2>/dev/null || true)" != "Successful" ]; then
  /app/vendor/bin/drush site:install --existing-config -y
fi
/app/vendor/bin/drush cr
