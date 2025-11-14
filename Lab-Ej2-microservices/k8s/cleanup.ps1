# cleanup.ps1 - Limpiar todos los recursos

Write-Host "=========================================" -ForegroundColor Red
Write-Host "🧹 LIMPIANDO RECURSOS KUBERNETES" -ForegroundColor Red
Write-Host "=========================================" -ForegroundColor Red

Write-Host "¿Estás seguro de que quieres eliminar todos los recursos? (y/N)" -ForegroundColor Yellow
$confirm = Read-Host

if ($confirm -eq 'y' -or $confirm -eq 'Y') {
    Write-Host "Eliminando recursos..." -ForegroundColor Yellow
    
    kubectl delete -f frontend-deployment.yaml --ignore-not-found=true
    kubectl delete -f backend-deployment.yaml --ignore-not-found=true
    kubectl delete -f notification-deployment.yaml --ignore-not-found=true
    kubectl delete -f secrets.yaml --ignore-not-found=true
    kubectl delete -f configmaps.yaml --ignore-not-found=true
    kubectl delete -f namespace.yaml --ignore-not-found=true
    
    Write-Host "✅ Recursos eliminados" -ForegroundColor Green
}
else {
    Write-Host "❌ Operación cancelada" -ForegroundColor Red
}