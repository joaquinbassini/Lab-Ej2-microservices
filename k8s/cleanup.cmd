@echo off
chcp 65001 > nul
echo =========================================
echo [KUBERNETES] Limpiando recursos
echo =========================================

set /p confirm="¿Estas seguro de eliminar todos los recursos? (y/N): "

if /i "%confirm%"=="y" (
    echo Eliminando recursos...
    
    kubectl delete -f frontend-deployment.yaml --ignore-not-found=true
    kubectl delete -f backend-deployment.yaml --ignore-not-found=true
    kubectl delete -f notification-deployment.yaml --ignore-not-found=true
    kubectl delete -f secrets.yaml --ignore-not-found=true
    kubectl delete -f configmaps.yaml --ignore-not-found=true
    kubectl delete -f namespace.yaml --ignore-not-found=true
    
    echo =========================================
    echo EXITO: Recursos eliminados
    echo =========================================
) else (
    echo =========================================
    echo CANCELADO: Operacion cancelada
    echo =========================================
)