#!/usr/bin/env bash
# Run on the server from ANY directory:
#   bash ~/domains/oryxjo.com/app/deploy-fix-live.sh
set -euo pipefail

APP="$HOME/domains/oryxjo.com/app"
DOMAIN="$HOME/domains/oryxjo.com"

cd "$APP"

echo "==> App: $APP"

# Ensure public_html points at Laravel public
if [ ! -L "$DOMAIN/public_html" ] || [ "$(readlink -f "$DOMAIN/public_html")" != "$(readlink -f "$APP/public")" ]; then
  echo "==> Fixing public_html symlink"
  rm -rf "$DOMAIN/public_html"
  ln -s "$APP/public" "$DOMAIN/public_html"
fi
ls -la "$DOMAIN/public_html"

# Theme + storage asset links (relative, portable)
echo "==> Fixing theme/storage symlinks"
mkdir -p public/themes/admin public/themes/frontend storage/app/public
rm -f public/themes/admin/zenix public/themes/frontend/oryx public/themes/frontend/lemars public/storage
ln -s ../../../themes/admin/zenix/public public/themes/admin/zenix
ln -s ../../../themes/frontend/oryx/public public/themes/frontend/oryx
ln -s ../../../themes/frontend/lemars/public public/themes/frontend/lemars
ln -s ../storage/app/public public/storage

mkdir -p storage/framework/{cache,sessions,views} storage/logs bootstrap/cache
chmod -R ug+rwx storage bootstrap/cache

# Env
if [ ! -f .env ]; then
  cp .env.example .env
  php artisan key:generate --force || true
  echo "==> Created .env — edit DB_* values now"
fi

composer dump-autoload -o || true
php artisan package:discover || true
php artisan config:clear || true
php artisan cache:clear || true
php artisan view:clear || true

echo
echo "NEXT:"
echo "1) Edit DB settings:  nano $APP/.env"
echo "2) Import dump into that DB (phpMyAdmin): storage/backups/oryx-live-20261201.sql"
echo "3) Then run:"
echo "   cd $APP && php artisan config:cache && php artisan route:cache && php artisan view:cache"
echo "4) Open https://oryxjo.com"
