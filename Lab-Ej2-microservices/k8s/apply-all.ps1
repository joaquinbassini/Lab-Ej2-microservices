# apply-all.ps1 - Script para aplicar todos los manifiestos Kubernetes

Write-Host "=========================================" -ForegroundColor Green
Write-Host "🚀 Aplicando configuración Kubernetes" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green

# 1. Namespace
Write-Host "📁 Aplicando namespace..." -ForegroundColor Yellow
kubectl apply -f namespace.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando namespace" -ForegroundColor Red
    exit 1
}

# 2. Configuración
Write-Host "⚙️  Aplicando ConfigMaps..." -ForegroundColor Yellow
kubectl apply -f configmaps.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando ConfigMaps" -ForegroundColor Red
    exit 1
}

# 3. Secrets
Write-Host "🔐 Aplicando Secrets..." -ForegroundColor Yellow
kubectl apply -f secrets.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando Secrets" -ForegroundColor Red
    exit 1
}

# 4. Notification Service
Write-Host "📧 Aplicando Notification Service..." -ForegroundColor Yellow
kubectl apply -f notification-deployment.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando Notification Service" -ForegroundColor Red
    exit 1
}

# 5. Backend API
Write-Host "🔧 Aplicando Backend API..." -ForegroundColor Yellow
kubectl apply -f backend-deployment.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando Backend API" -ForegroundColor Red
    exit 1
}

# 6. Frontend
Write-Host "🌐 Aplicando Frontend..." -ForegroundColor Yellow
kubectl apply -f frontend-deployment.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error aplicando Frontend" -ForegroundColor Red
    exit 1
}

Write-Host "=========================================" -ForegroundColor Green
Write-Host "✅ TODOS los manifiestos aplicados exitosamente!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green

# Mostrar estado
Write-Host "`n📊 Estado del despliegue:" -ForegroundColor Cyan
kubectl get all -n lab-ej2

Write-Host "`n🔍 Para ver los logs de un servicio:" -ForegroundColor Cyan
Write-Host "   kubectl logs -f deployment/notification-service -n lab-ej2" -ForegroundColor Gray
Write-Host "   kubectl logs -f deployment/users-api -n lab-ej2" -ForegroundColor Gray
Write-Host "   kubectl logs -f deployment/frontend -n lab-ej2" -ForegroundColor Gray

Write-Host "`n🌐 Para acceder al frontend:" -ForegroundColor Cyan
Write-Host "   kubectl get service frontend -n lab-ej2" -ForegroundColor Gray
Write-Host "   (Espera a que tenga una IP externa)" -ForegroundColor Gray