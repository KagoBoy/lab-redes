#!/bin/bash
# Backup diário do NutriColeta (banco + arquivos enviados) para o HD externo
# cron (sudo crontab -e):  0 2 * * * /opt/nutricoleta/iac/backup.sh
set -e
cd "$(dirname "$0")"
source .env
DESTINO=/mnt/backup/nutricoleta
DATA=$(date +%Y-%m-%d)
mkdir -p "$DESTINO"
docker exec nutricoleta_db mariadb-dump -u root -p"$DB_ROOT_PASSWORD" --single-transaction "$DB_NAME" | gzip > "$DESTINO/banco-$DATA.sql.gz"
docker run --rm -v iac_uploads:/dados:ro -v "$DESTINO":/destino alpine tar czf "/destino/uploads-$DATA.tar.gz" -C /dados .
find "$DESTINO" -name "*.gz" -mtime +30 -delete
echo "Backup concluído em $DESTINO"
