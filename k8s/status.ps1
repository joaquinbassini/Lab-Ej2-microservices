# status.ps1 - Verificar estado del cluster

Write-Host "=========================================" -ForegroundColor Blue
Write-Host "📊 ESTADO KUBERNETES - LAB EJ2" -ForegroundColor Blue
Write-Host "=========================================" -ForegroundColor Blue

# 1. Namespaces
Write-Host "`n📁 NAMESPACES:" -ForegroundColor Yellow
kubectl get namespaces

# 2. Recursos en nuestro namespace
Write-Host "`n🏗️  RECURSOS EN lab-ej2:" -ForegroundColor Yellow
kubectl get all -n lab-ej2

# 3. Pods detallados
Write-Host "`n🐳 PODS (detalle):" -ForegroundColor Yellow
kubectl get pods -n lab-ej2 -o wide

# 4. Services
Write-Host "`n🔗 SERVICES:" -ForegroundColor Yellow
kubectl get services -n lab-ej2

# 5. ConfigMaps y Secrets
Write-Host "`n⚙️  CONFIGURACIÓN:" -ForegroundColor Yellow
kubectl get configmaps, secrets -n lab-ej2

Write-Host "`n=========================================" -ForegroundColor Blue
Write-Host "💡 COMANDOS ÚTILES:" -ForegroundColor Blue
Write-Host "=========================================" -ForegroundColor Blue
Write-Host "kubectl describe pod <pod-name> -n lab-ej2" -ForegroundColor Gray
Write-Host "kubectl logs <pod-name> -n lab-ej2" -ForegroundColor Gray
Write-Host "kubectl port-forward service/frontend 8080:80 -n lab-ej2" -ForegroundColor Gray