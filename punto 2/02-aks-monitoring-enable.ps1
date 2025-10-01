Param(
  [string]$RG = "Microproyecto2",
  [string]$AKS = "aks-micro2",
  [string]$LogAnalytics = "law-micro2",
  [string]$AmwName = "amw-micro2",
  [string]$AmwRegion = "brazilsouth"
)
az provider register --namespace Microsoft.Insights | Out-Null
az provider register --namespace Microsoft.Monitor | Out-Null
az provider register --namespace Microsoft.OperationalInsights | Out-Null
$lawId = az monitor log-analytics workspace show -g $RG -n $LogAnalytics --query id -o tsv
az aks enable-addons -g $RG -n $AKS -a monitoring --workspace-resource-id $lawId 2>$null
if ((az monitor account list -g $RG --query "[?name=='$AmwName']|length(@)" -o tsv) -eq "0") {
  az monitor account create -g $RG -n $AmwName -l $AmwRegion | Out-Null
}
$amwId = az monitor account show -g $RG -n $AmwName --query id -o tsv
az aks update -g $RG -n $AKS --enable-azure-monitor-metrics --azure-monitor-workspace-resource-id $amwId
