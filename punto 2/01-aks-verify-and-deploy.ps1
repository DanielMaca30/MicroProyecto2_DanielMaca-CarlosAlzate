Param(
  [string]$RG = "Microproyecto2",
  [string]$AKS = "aks-micro2",
  [string]$NS = "demo"
)
az aks get-credentials -g $RG -n $AKS
kubectl get nodes -o wide
kubectl create namespace $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl create deploy web --image=mcr.microsoft.com/azuredocs/aks-helloworld:v1 -n $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl expose deploy web --type=LoadBalancer --port 80 --target-port 80 -n $NS --dry-run=client -o yaml | kubectl apply -f -
kubectl get svc -n $NS -o wide
