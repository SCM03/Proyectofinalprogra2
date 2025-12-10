# ====================================
# Script de Diagnóstico SQL Server
# ====================================

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  DIAGNÓSTICO SQL SERVER" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Verificar servicios SQL Server
Write-Host "1. SERVICIOS SQL SERVER:" -ForegroundColor Yellow
Get-Service | Where-Object {$_.DisplayName -like "*SQL Server*"} | Format-Table Name, DisplayName, Status, StartType -AutoSize

# 2. Verificar SQL Server Browser
Write-Host "`n2. SQL SERVER BROWSER:" -ForegroundColor Yellow
Get-Service | Where-Object {$_.Name -eq "SQLBrowser"} | Format-Table Name, DisplayName, Status, StartType -AutoSize

# 3. Nombre de la computadora
Write-Host "3. INFORMACIÓN DEL SISTEMA:" -ForegroundColor Yellow
Write-Host "   Nombre de computadora: $env:COMPUTERNAME" -ForegroundColor Green
Write-Host "   Usuario actual: $env:USERNAME" -ForegroundColor Green
Write-Host "   Dominio: $env:USERDOMAIN" -ForegroundColor Green

# 4. Puertos abiertos
Write-Host "`n4. PUERTOS SQL SERVER:" -ForegroundColor Yellow
try {
    $ports = Get-NetTCPConnection | Where-Object {$_.LocalPort -eq 1433 -or $_.LocalPort -eq 1434}
    if ($ports) {
        $ports | Format-Table LocalAddress, LocalPort, State, OwningProcess -AutoSize
    } else {
        Write-Host "   ?? No se encontraron puertos 1433 o 1434 abiertos" -ForegroundColor Red
    }
} catch {
    Write-Host "   ?? No se pudo verificar puertos (requiere permisos de administrador)" -ForegroundColor Yellow
}

# 5. Instancias SQL instaladas
Write-Host "`n5. INSTANCIAS SQL INSTALADAS:" -ForegroundColor Yellow
try {
    $sqlInstances = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server\Instance Names\SQL' -ErrorAction SilentlyContinue
    if ($sqlInstances) {
        $sqlInstances.PSObject.Properties | ForEach-Object {
            Write-Host "   ? $($_.Name) ? $($_.Value)" -ForegroundColor Green
        }
    } else {
        Write-Host "   ?? No se encontraron instancias en el registro" -ForegroundColor Yellow
    }
} catch {
    Write-Host "   ?? No se pudo leer el registro" -ForegroundColor Yellow
}

# 6. Configuración de red SQL (requiere admin)
Write-Host "`n6. PROTOCOLOS DE RED:" -ForegroundColor Yellow
Write-Host "   ?? Verificar manualmente en:" -ForegroundColor Cyan
Write-Host "   SQL Server Configuration Manager > Configuración de red de SQL Server" -ForegroundColor Cyan
Write-Host "   Asegurarse que TCP/IP esté HABILITADO" -ForegroundColor Cyan

# 7. Firewall
Write-Host "`n7. REGLAS DE FIREWALL:" -ForegroundColor Yellow
try {
    $firewallRules = Get-NetFirewallRule | Where-Object {$_.DisplayName -like "*SQL*"} | Select-Object DisplayName, Enabled, Direction
    if ($firewallRules) {
        $firewallRules | Format-Table -AutoSize
    } else {
        Write-Host "   ?? No se encontraron reglas de firewall para SQL Server" -ForegroundColor Red
        Write-Host "   ?? Crear reglas con:" -ForegroundColor Yellow
        Write-Host "   New-NetFirewallRule -DisplayName 'SQL Server' -Direction Inbound -Protocol TCP -LocalPort 1433 -Action Allow" -ForegroundColor Gray
    }
} catch {
    Write-Host "   ?? Requiere permisos de administrador" -ForegroundColor Yellow
}

# 8. Recomendaciones
Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "  RECOMENDACIONES" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

$sqlexpressService = Get-Service | Where-Object {$_.Name -like "*SQLEXPRESS*"}
if ($sqlexpressService) {
    if ($sqlexpressService.Status -ne "Running") {
        Write-Host "?? ACCIÓN REQUERIDA: Iniciar servicio SQL Server (SQLEXPRESS)" -ForegroundColor Red
        Write-Host "   Ejecutar: Start-Service $($sqlexpressService.Name)" -ForegroundColor Yellow
    } else {
        Write-Host "? Servicio SQL Server (SQLEXPRESS) está corriendo" -ForegroundColor Green
    }
} else {
    Write-Host "? No se encontró SQL Server Express instalado" -ForegroundColor Red
}

$browserService = Get-Service | Where-Object {$_.Name -eq "SQLBrowser"}
if ($browserService) {
    if ($browserService.Status -ne "Running") {
        Write-Host "?? ACCIÓN REQUERIDA: Iniciar SQL Server Browser" -ForegroundColor Red
        Write-Host "   Ejecutar: Start-Service SQLBrowser" -ForegroundColor Yellow
    } else {
        Write-Host "? SQL Server Browser está corriendo" -ForegroundColor Green
    }
} else {
    Write-Host "?? SQL Server Browser no encontrado" -ForegroundColor Yellow
}

Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "  CADENAS DE CONEXIÓN SUGERIDAS" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Data Source=$env:COMPUTERNAME\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True" -ForegroundColor Green
Write-Host "Data Source=.\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True" -ForegroundColor Green
Write-Host "Data Source=localhost\SQLEXPRESS;Initial Catalog=ProyectoFinal2;Integrated Security=True" -ForegroundColor Green
Write-Host ""

Read-Host "Presiona Enter para salir"
