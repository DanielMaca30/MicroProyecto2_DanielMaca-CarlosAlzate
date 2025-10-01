# Punto 2 — AKS (verificación, app, monitoreo, cleanup)

## Verificación + despliegue app
```powershell
pwsh -File "punto 2/01-aks-verify-and-deploy.ps1" -RG "Microproyecto2" -AKS "aks-micro2"
pwsh -File "punto 2/02-aks-monitoring-enable.ps1" -RG "Microproyecto2" -AKS "aks-micro2" -LogAnalytics "law-micro2" -AmwName "amw-micro2" -AmwRegion "brazilsouth"
pwsh -File "punto 2/99-aks-cleanup.ps1" -RG "Microproyecto2" -NS "demo"
