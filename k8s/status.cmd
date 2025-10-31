@echo off
chcp 65001 > nul
echo =========================================
echo [KUBERNETES] Estado del cluster
echo =========================================

echo.
echo [NAMESPACES]
kubectl get namespaces

echo.
echo [PODS - lab-ej2]
kubectl get pods -n lab-ej2

echo.
echo [SERVICES - lab-ej2]
kubectl get services -n lab-ej2

echo.
echo [DEPLOYMENTS - lab-ej2]
kubectl get deployments -n lab-ej2

echo.
echo [CONFIG]
kubectl get configmaps,secrets -n lab-ej2