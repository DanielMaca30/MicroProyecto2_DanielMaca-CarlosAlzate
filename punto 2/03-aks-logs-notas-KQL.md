# Consultas KQL útiles (Azure Monitor → Logs)

Antes, genera tráfico (Cloud Shell):
```bash
IP=$(kubectl get svc -n demo -o jsonpath='{.items[0].status.loadBalancer.ingress[0].ip}')
for i in {1..20}; do curl -s http://$IP > /dev/null; done
ContainerLogV2
| where TimeGenerated > ago(30m)
| take 20
ContainerLogV2
| where TimeGenerated > ago(30m)
| where ContainerName contains "web" or ContainerName contains "aks-helloworld"
| project TimeGenerated, PodName, ContainerName, LogMessage
| take 50
KubeEvents
| where TimeGenerated > ago(30m)
| project TimeGenerated, Namespace, Name, Reason, Message
| take 20
