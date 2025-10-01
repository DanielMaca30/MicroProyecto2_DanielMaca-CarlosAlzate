#!/usr/bin/env bash
set -euo pipefail
RG="Microproyecto2"
AKS="aks-micro2"
NS="demo"

# Conectar y verificar
az aks get-credentials -g "$RG" -n "$AKS"
kubectl get nodes -o wide

# App demo
kubectl create namespace "$NS" || true
kubectl create deploy web --image=mcr.microsoft.com/azuredocs/aks-helloworld:v1 -n "$NS" || true
kubectl expose deploy web --type=LoadBalancer --port 80 --target-port 80 -n "$NS" || true

echo "Servicios en $NS:"
kubectl get svc -n "$NS" -o wide

# (Opcional) Generar tráfico y ver logs con kubectl
# IP=$(kubectl get svc -n $NS -o jsonpath='{.items[?(@.metadata.name=="web")].status.loadBalancer.ingress[0].ip}')
# for i in {1..20}; do curl -s http://$IP > /dev/null; done
# kubectl logs deploy/web -n $NS --tail=100
