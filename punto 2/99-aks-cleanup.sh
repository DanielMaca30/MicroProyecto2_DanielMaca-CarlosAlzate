#!/usr/bin/env bash
set -euo pipefail
RG="Microproyecto2"
NS="demo"

# Eliminar la app/namespace del punto 2
kubectl delete ns "$NS" --ignore-not-found=true

# Si quieres borrar TODO el grupo (cuidado):
# az group delete --name "$RG" --yes --no-wait
