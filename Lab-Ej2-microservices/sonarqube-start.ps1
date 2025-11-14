# sonarqube-start.ps1
Write-Host "=== SONARQUBE - INICIANDO SERVIDOR ===" -ForegroundColor Green

Write-Host "Deteniendo contenedor existente..." -ForegroundColor Yellow
docker stop sonarqube 2>$null
docker rm sonarqube 2>$null

Write-Host "Iniciando SonarQube con 2GB RAM..." -ForegroundColor Yellow
docker run -d --name sonarqube -p 9000:9000 --memory=2g sonarqube:community

Write-Host "`nSonarQube iniciando en: http://localhost:9000" -ForegroundColor Cyan
Write-Host "Usuario: admin" -ForegroundColor White
Write-Host "Password: admin" -ForegroundColor White
Write-Host "`nEspera 3-5 minutos y verifica con:" -ForegroundColor Yellow
Write-Host "docker logs sonarqube" -ForegroundColor White