<#
.SYNOPSIS
    Project Overdrive - Loberia Tactical Group
    Suite de optimización para Windows X Lite y Workstations de Diseño.
#>

$logo = @"
🛡️ LOBERIA TACTICAL GROUP - PROJECT OVERDRIVE 🛰️
"Security is not a state, but a constant process."
"@

Write-Host $logo -ForegroundColor Cyan

# 1. Elevación de Privilegios
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Warning "ERROR: Debes ejecutar este script como ADMINISTRADOR."
    exit
}

# 2. Perfil de Energía "Ultimate Performance"
Write-Host "[+] Activando Plan de Energía de Máximo Rendimiento..." -ForegroundColor Green
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61

# 3. Limpieza Táctica de Archivos Basura
Write-Host "[+] Purgando temporales y cache del sistema..." -ForegroundColor Yellow
$targets = @("$env:TEMP\*", "$env:SystemRoot\Temp\*", "$env:LOCALAPPDATA\Microsoft\Windows\Explorer\thumbcache_*.db")
foreach ($path in $targets) { Remove-Item $path -Recurse -Force -ErrorAction SilentlyContinue }

# 4. Optimización de Red (Baja Latencia)
Write-Host "[+] Optimizando stack TCP/IP para operaciones remotas..." -ForegroundColor Green
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global chimney=enabled

# 5. Modo "Render/Design" (Cierre de procesos no críticos)
Write-Host "[!] Entrando en Modo Render: Liberando RAM..." -ForegroundColor Cyan
$KillList = @("OneDrive", "Teams", "Discord", "Skype", "Chrome")
foreach ($proc in $KillList) { Get-Process $proc -ErrorAction SilentlyContinue | Stop-Process -Force }

Write-Host "🚀 SISTEMA OPTIMIZADO PARA LOBERIA TACTICAL GROUP." -ForegroundColor Cyan
