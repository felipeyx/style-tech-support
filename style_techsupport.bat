@echo off
title STYLE TECHSUPPORT V1.0
color 0A

:: ================== MENU PRINCIPAL ==================
:menu
cls
echo ============================================================
echo                 STYLE TECHSUPPORT V1.0
echo ============================================================
echo [1] Limpeza e Otimizacao
echo [2] Rede e Internet
echo [3] Sistema e Manutencao
echo [4] Atualizacoes e Drivers
echo [5] Ferramentas Avancadas
echo [0] Sair
echo ============================================================
set /p opcao="Digite sua escolha: "

if "%opcao%"=="1" goto limpeza
if "%opcao%"=="2" goto rede
if "%opcao%"=="3" goto sistema
if "%opcao%"=="4" goto updates
if "%opcao%"=="5" goto avancado
if "%opcao%"=="0" exit
goto menu

:: ================== LIMPEZA ==================
:limpeza
cls
echo ===== LIMPEZA E OTIMIZACAO =====
echo [1] Limpar Arquivos Temporarios
echo [2] Limpar Cache Chrome
echo [3] Limpeza Completa (Windows + Navegadores)
echo [4] Desfragmentar Disco
echo [5] Testar Velocidade do Disco
echo [0] Voltar
set /p l="Opcao: "
if "%l%"=="1" del /s /q %temp%\*.* & echo Arquivos temporarios limpos & pause
if "%l%"=="2" del /s /q "%LocalAppData%\Google\Chrome\User Data\Default\Cache\*.*" & echo Cache limpo & pause
if "%l%"=="3" cleanmgr /sagerun:1 & pause
if "%l%"=="4" defrag C: /O & pause
if "%l%"=="5" winsat disk & pause
if "%l%"=="0" goto menu
goto limpeza

:: ================== REDE ==================
:rede
cls
echo ===== REDE E INTERNET =====
echo [1] Informacoes de Rede (IPCONFIG)
echo [2] Testar Conexao (Ping Google)
echo [3] Limpar Cache DNS
echo [4] Resetar TCP/IP
echo [5] Reiniciar Servicos de Rede
echo [6] Teste de Rota (TRACERT)
echo [7] Atualizar Politicas de Rede (GPUPDATE)
echo [0] Voltar
set /p r="Opcao: "
if "%r%"=="1" ipconfig /all & pause
if "%r%"=="2" ping google.com & pause
if "%r%"=="3" ipconfig /flushdns & pause
if "%r%"=="4" netsh int ip reset & pause
if "%r%"=="5" net stop netlogon && net start netlogon & pause
if "%r%"=="6" tracert google.com & pause
if "%r%"=="7" gpupdate /force & pause
if "%r%"=="0" goto menu
goto rede

:: ================== SISTEMA ==================
:sistema
cls
echo ===== SISTEMA E MANUTENCAO =====
echo [1] Reiniciar Computador
echo [2] CHKDSK (Verificar Disco)
echo [3] SFC (Reparar Arquivos de Sistema)
echo [4] DISM (Integridade Windows)
echo [5] Testar Memoria
echo [6] Informacoes do Sistema
echo [7] Numero de Serie
echo [8] Status de Ativacao
echo [9] Gerenciar Usuarios Locais
echo [10] Restaurar Sistema
echo [11] Criar Ponto de Restauracao
echo [12] Diagnostico DirectX (dxdiag)
echo [0] Voltar
set /p s="Opcao: "
if "%s%"=="1" shutdown /r /t 0
if "%s%"=="2" chkdsk C: /f /r & pause
if "%s%"=="3" sfc /scannow & pause
if "%s%"=="4" DISM /Online /Cleanup-Image /RestoreHealth & pause
if "%s%"=="5" mdsched.exe
if "%s%"=="6" systeminfo & pause
if "%s%"=="7" wmic bios get serialnumber & pause
if "%s%"=="8" slmgr /xpr & pause
if "%s%"=="9" lusrmgr.msc
if "%s%"=="10" rstrui.exe
if "%s%"=="11" powershell -command "Checkpoint-Computer -Description 'Ponto_Restauracao' -RestorePointType MODIFY_SETTINGS" & pause
if "%s%"=="12" dxdiag
if "%s%"=="0" goto menu
goto sistema

:: ================== UPDATES ==================
:updates
cls
echo ===== ATUALIZACOES E DRIVERS =====
echo [1] Atualizar Windows (Winget Update)
echo [2] Atualizar JAVA
echo [3] Gerenciar Drivers
echo [4] Backup de Drivers
echo [0] Voltar
set /p u="Opcao: "
if "%u%"=="1" winget upgrade --all & pause
if "%u%"=="2" java -version & pause
if "%u%"=="3" devmgmt.msc
if "%u%"=="4" pnputil /export-driver * C:\BackupDrivers & pause
if "%u%"=="0" goto menu
goto updates

:: ================== AVANCADO ==================
:avancado
cls
echo ===== FERRAMENTAS AVANCADAS =====
echo [1] Reiniciar Spooler de Impressao
echo [2] Ativar/Desativar Firewall
echo [3] Gerenciar Processos (Task Manager)
echo [4] Ver Logs de Eventos
echo [5] Ver Certificados Instalados
echo [6] Executar Comando Personalizado
echo [7] Verificar Malware (mrt.exe)
echo [8] Scan Rapido Antivirus (Defender)
echo [9] Scan Completo Antivirus (Defender)
echo [10] Monitor de Recursos
echo [0] Voltar
set /p a="Opcao: "
if "%a%"=="1" net stop spooler && net start spooler & pause
if "%a%"=="2" netsh advfirewall set allprofiles state off & pause
if "%a%"=="3" taskmgr
if "%a%"=="4" eventvwr.msc
if "%a%"=="5" certmgr.msc
if "%a%"=="6" set /p cmd="Digite o comando: " & %cmd% & pause
if "%a%"=="7" mrt.exe
if "%a%"=="8" "%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 1 & pause
if "%a%"=="9" "%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 2 & pause
if "%a%"=="10" resmon
if "%a%"=="0" goto menu
goto avancado