@echo off
title SYSTEM MONITOR
color 0B
mode con: cols=85 lines=30

:loop
cls

echo.
echo  ================================================================
echo                    SYSTEM MONITOR
echo  ================================================================
echo.
echo  CPU:
powershell -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object -ExpandProperty LoadPercentage"

echo.
echo  RAM:
powershell -NoProfile -Command "$os=Get-CimInstance Win32_OperatingSystem; $used=[math]::Round((($os.TotalVisibleMemorySize-$os.FreePhysicalMemory)/$os.TotalVisibleMemorySize)*100,1); Write-Host ($used.ToString() + '%% usado')"

echo.
echo  ================================================================
echo                    TOP PROCESSOS - CPU
echo  ================================================================
echo.

powershell -NoProfile -Command "Get-Process | Where-Object {$_.CPU -ne $null} | Sort-Object CPU -Descending | Select-Object -First 8 ProcessName,Id,@{Name='CPU_Total';Expression={[math]::Round($_.CPU,1)}} | Format-Table -AutoSize"

echo.
echo  ================================================================
echo  Atualizando em 3 segundos...  CTRL+C para sair
echo  ================================================================

timeout /t 3 /nobreak >nul
goto loop