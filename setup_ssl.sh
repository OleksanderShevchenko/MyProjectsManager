#!/bin/sh
set -e

DOMAIN="2.31.179.244.sslip.io"

echo "=== 1. Creating directories for SSL certificates ==="
mkdir -p certbot/conf certbot/www

echo "=== 2. Temporarily stopping nginx container to free port 80 ==="
docker compose stop nginx || true

echo "=== 3. Obtaining Let's Encrypt certificate for $DOMAIN ==="
docker run --rm \
  -p 80:80 \
  -v "$(pwd)/certbot/conf:/etc/letsencrypt" \
  -v "$(pwd)/certbot/www:/var/www/certbot" \
  certbot/certbot certonly --standalone \
  -d "$DOMAIN" \
  --agree-tos \
  --register-unsafely-without-email \
  --non-interactive

echo "=== 4. Starting all containers with HTTPS enabled ==="
docker compose up -d --build web
docker compose up -d nginx

echo "=== SUCCESS! SSL certificate installed. ==="
echo "Open your site securely at: https://$DOMAIN/"
