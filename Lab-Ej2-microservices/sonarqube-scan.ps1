# sonarqube-scan.ps1
Write-Host "=== SONARQUBE - ANALISIS DE CODIGO ===" -ForegroundColor Green

Write-Host "Verificando que SonarQube este listo..." -ForegroundColor Yellow
try {
    $status = Invoke-WebRequest -Uri "http://localhost:9000/api/system/status" -UseBasicParsing
    Write-Host "✓ SonarQube esta funcionando" -ForegroundColor Green
}
catch {
    Write-Host "ERROR: SonarQube no esta disponible" -ForegroundColor Red
    Write-Host "Ejecuta primero: .\sonarqube-start.ps1" -ForegroundColor Red
    exit 1
}

Write-Host "`nPara analizar el codigo:" -ForegroundColor Yellow
Write-Host "1. Accede a: http://localhost:9000" -ForegroundColor White
Write-Host "2. Crea un proyecto manual" -ForegroundColor White
Write-Host "3. Genera un token en My Account > Security" -ForegroundColor White
Write-Host "4. Ejecuta sonar-scanner con el token" -ForegroundColor White

Write-Host "`nComando ejemplo:" -ForegroundColor Cyan
Write-Host 'sonar-scanner -Dsonar.projectKey=frontend -Dsonar.sources=./frontend -Dsonar.host.url=http://localhost:9000 -Dsonar.login=TU_TOKEN' -ForegroundColor White