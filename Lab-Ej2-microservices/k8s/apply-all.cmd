@echo off
chcp 65001 > nul
echo =========================================
echo [KUBERNETES] Aplicando configuracion
echo =========================================

echo [1/6] Aplicando namespace...
kubectl apply -f namespace.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar namespace
    goto :error
)

echo [2/6] Aplicando ConfigMaps...
kubectl apply -f configmaps.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar ConfigMaps
    goto :error
)

echo [3/6] Aplicando Secrets...
kubectl apply -f secrets.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar Secrets
    goto :error
)

echo [4/6] Aplicando Notification Service...
kubectl apply -f notification-deployment.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar Notification Service
    goto :error
)

echo [5/6] Aplicando Backend API...
kubectl apply -f backend-deployment.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar Backend API
    goto :error
)

echo [6/6] Aplicando Frontend...
kubectl apply -f frontend-deployment.yaml
if errorlevel 1 (
    echo ERROR: Fallo al aplicar Frontend
    goto :error
)

echo =========================================
echo EXITO: Todos los manifiestos aplicados!
echo =========================================

echo.
echo [ESTADO] Recursos en el namespace:
kubectl get all -n lab-ej2

echo.
echo [COMANDOS UTILES]
echo kubectl logs -f deployment/notification-service -n lab-ej2
echo kubectl logs -f deployment/users-api -n lab-ej2
echo kubectl get service frontend -n lab-ej2

goto :eof

:error
echo.
echo =========================================
echo ERROR: Hubo un problema durante la aplicacion
echo =========================================
exit /b 1