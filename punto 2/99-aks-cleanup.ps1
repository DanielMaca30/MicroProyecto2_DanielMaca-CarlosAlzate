Param(
  [string]$RG = "Microproyecto2",
  [string]$NS = "demo"
)
kubectl delete ns $NS --ignore-not-found=true
# Para borrar todo el grupo (CUIDADO):
# az group delete --name $RG --yes --no-wait
