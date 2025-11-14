# grype-scan.ps1
Write-Host "=== GRYPE - ANALISIS DE IMAGENES DOCKER ===" -ForegroundColor Green

Write-Host "Ejecutando Grype en imagenes..." -ForegroundColor Yellow
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock anchore/grype:latest 381062986836.dkr.ecr.us-east-1.amazonaws.com/frontend:v1

Write-Host "`n=== GRYPE COMPLETADO ===" -ForegroundColor Green