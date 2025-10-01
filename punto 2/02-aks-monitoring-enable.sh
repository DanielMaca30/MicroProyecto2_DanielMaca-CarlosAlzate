#!/usr/bin/env bash
set -euo pipefail
RG="Microproyecto2"
AKS="aks-micro2"
LAW_NAME="law-micro2"      # Log Analytics en chilecentral (ya creado)
AMW_NAME="amw-micro2"      # Azure Monitor Workspace (se creará si no existe)
AMW_REGION="brazilsouth"   # Cambia si tu suscripción permite otra región soportada

# Providers por si acaso
az provider register --namespace Microsoft.Insights
az provider register --namespace Microsoft.Monitor
az provider register --namespace Microsoft.OperationalInsights

# Vincular logs al LAW (si no quedó)
LAW_ID=$(az monitor log-analytics workspace show -g "$RG" -n "$LAW_NAME" --query id -o tsv)
az aks enable-addons -g "$RG" -n "$AKS" -a monitoring --workspace-resource-id "$LAW_ID" || true

# Métricas Prometheus administradas (crear AMW si falta)
if ! az monitor account show -g "$RG" -n "$AMW_NAME" &>/dev/null; then
  az monitor account create -g "$RG" -n "$AMW_NAME" -l "$AMW_REGION"
fi
AMW_ID=$(az monitor account show -g "$RG" -n "$AMW_NAME" --query id -o tsv)

# Activar métricas administradas apuntando al AMW explícito
az aks update -g "$RG" -n "$AKS" --enable-azure-monitor-metrics --azure-monitor-workspace-resource-id "$AMW_ID"

echo "Listo. Revisa Portal → AKS → Monitoring → Insights y Logs."
