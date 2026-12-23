#!/usr/bin/env bash
set -euo pipefail
read -rsp "Nabou988 : " PGPW; echo
kubectl create secret generic db-secret -n ex-411252293 \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$PGPW" \
  --from-literal=POSTGRES_DB=isi_411252293 \
  --dry-run=client -o yaml | kubectl apply -f -
unset PGPW
