Write-Host "=== ZAP - SCAN RAPIDO ===" -ForegroundColor Green

New-Item -ItemType Directory -Force -Path ".\security-reports"

Write-Host "Ejecutando ZAP (modo rapido)..." -ForegroundColor Yellow
docker run --rm -v ${PWD}/security-reports:/zap/wrk:rw -t ghcr.io/zaproxy/zaproxy:stable zap-baseline.py -t https://bassini-ej2.abrdns.com/ -m 1 -J zap-report.json -r zap-report.html

Write-Host "=== ZAP COMPLETADO ===" -ForegroundColor Green