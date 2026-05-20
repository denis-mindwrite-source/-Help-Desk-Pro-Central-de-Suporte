@echo off
chcp 65001 >nul
title Help Desk Pro - Central de Atendimento
color 0A
mode con: cols=100 lines=35

:: ============================================================
:: VERIFICA ADMIN
:: ============================================================

net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo.
    echo ============================================================
    echo   EXECUTE O SISTEMA COMO ADMINISTRADOR
    echo ============================================================
    echo.
    pause
    exit
)

:: ============================================================
:: MENU PRINCIPAL
:: ============================================================

:MENU
cls
color 0A

echo ================================================================================
echo                     HELP DESK PRO - CENTRAL DE SUPORTE
echo ================================================================================
echo.
echo  [1]  Impressoras
echo  [2]  Perfil de Usuario
echo  [3]  Rede e Conectividade
echo  [4]  Sistema e Manutencao
echo  [5]  Aplicativos e Software
echo  [6]  Ferramentas Rapidas
echo  [0]  Sair
echo.
echo ================================================================================
echo.

set /p menu=Selecione uma opcao: 

if "%menu%"=="1" goto IMPRESSORAS
if "%menu%"=="2" goto PERFIL
if "%menu%"=="3" goto REDE
if "%menu%"=="4" goto SISTEMA
if "%menu%"=="5" goto SOFTWARE
if "%menu%"=="6" goto FERRAMENTAS
if "%menu%"=="0" exit

goto MENU

:: ============================================================
:: MENU IMPRESSORAS
:: ============================================================

:IMPRESSORAS
cls
echo ================================================================================
echo                            MENU IMPRESSORAS
echo ================================================================================
echo.
echo  [1] Instalar Impressora
echo  [2] Remover Impressora
echo  [3] Limpar Fila de Impressao
echo  [4] Listar Impressoras
echo  [0] Voltar
echo.

set /p imp=Opcao: 

if "%imp%"=="1" goto INSTALAR_IMPRESSORA
if "%imp%"=="2" goto REMOVER_IMPRESSORA
if "%imp%"=="3" goto LIMPAR_FILA
if "%imp%"=="4" goto LISTAR_IMPRESSORAS
if "%imp%"=="0" goto MENU

goto IMPRESSORAS

:INSTALAR_IMPRESSORA
cls
echo ================= INSTALACAO DE IMPRESSORA =================
echo.
echo  Formato esperado: \\SERVIDOR\NomeDaImpressora
echo.

set /p porta=Caminho da impressora (Print Server): 

if "%porta%"=="" (
    echo.
    echo [ERRO] Caminho nao pode ser vazio.
    pause
    goto IMPRESSORAS
)

call :PROGRESSO

:: Tenta conectar via rundll32 (metodo principal)
rundll32 printui.dll,PrintUIEntry /in /n "%porta%"

if %errorlevel% equ 0 (
    echo.
    echo [OK] Impressora "%porta%" instalada com sucesso.
) else (
    echo.
    echo [AVISO] Tentando via PowerShell...
    powershell -Command "Add-Printer -ConnectionName '%porta%'" >nul 2>&1
    if %errorlevel% equ 0 (
        echo [OK] Impressora instalada via PowerShell.
    ) else (
        echo [ERRO] Nao foi possivel instalar. Verifique o caminho e a conectividade.
    )
)

echo.
pause
goto IMPRESSORAS

:REMOVER_IMPRESSORA
cls
echo ================= REMOVER IMPRESSORA =================
echo.

wmic printer get name

echo.
set /p nome=Digite o nome da impressora: 

call :PROGRESSO

wmic printer where name="%nome%" delete

echo.
echo [OK] Impressora removida.
pause
goto IMPRESSORAS

:LIMPAR_FILA
cls
echo ================= LIMPAR FILA DE IMPRESSAO =================
echo.

call :PROGRESSO

net stop spooler >nul
del /Q /F /S "%systemroot%\System32\spool\PRINTERS\*.*" >nul
net start spooler >nul

echo.
echo [OK] Fila limpa com sucesso.
pause
goto IMPRESSORAS

:LISTAR_IMPRESSORAS
cls
echo ================= IMPRESSORAS INSTALADAS =================
echo.

wmic printer get name,default,status

echo.
pause
goto IMPRESSORAS

:: ============================================================
:: PERFIL
:: ============================================================

:PERFIL
cls
echo ================================================================================
echo                           PERFIL DE USUARIO
echo ================================================================================
echo.
echo  [1] Limpar Arquivos Temporarios
echo  [2] Resetar Perfil Corrompido
echo  [3] Limpar Cache Teams/Outlook
echo  [0] Voltar
echo.

set /p perfil=Opcao: 

if "%perfil%"=="1" goto LIMPAR_TEMP
if "%perfil%"=="2" goto RESET_PERFIL
if "%perfil%"=="3" goto LIMPAR_CACHE
if "%perfil%"=="0" goto MENU

goto PERFIL

:LIMPAR_TEMP
cls
echo ================= LIMPEZA DE TEMP =================
echo.

call :PROGRESSO

del /q /f /s "%USERPROFILE%\AppData\Local\Temp\*" >nul 2>&1

echo.
echo [OK] Arquivos temporarios removidos.
pause
goto PERFIL

:RESET_PERFIL
cls
echo ================= RESETAR PERFIL =================
echo.

set /p usuario=Digite o nome do usuario: 

echo.
echo Perfil atual sera renomeado para .old
echo.

pause

powershell Rename-Item "C:\Users\%usuario%" "%usuario%.old"

echo.
echo [OK] Perfil renomeado.
pause
goto PERFIL

:LIMPAR_CACHE
cls
echo ================= LIMPAR CACHE =================
echo.

call :PROGRESSO

rd /s /q "%APPDATA%\Microsoft\Teams\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Microsoft\Outlook\RoamCache" >nul 2>&1

echo.
echo [OK] Cache removido.
pause
goto PERFIL

:: ============================================================
:: REDE
:: ============================================================

:REDE
cls
echo ================================================================================
echo                         REDE E CONECTIVIDADE
echo ================================================================================
echo.
echo  [1] Renovar IP e Limpar DNS
echo  [2] Resetar TCP/IP e Winsock
echo  [3] Mapear Unidade de Rede
echo  [4] Teste de Ping
echo  [5] Informacoes de Rede
echo  [0] Voltar
echo.

set /p rede=Opcao: 

if "%rede%"=="1" goto RENOVAR_IP
if "%rede%"=="2" goto RESET_REDE
if "%rede%"=="3" goto MAPEAR
if "%rede%"=="4" goto TESTE_PING
if "%rede%"=="5" goto INFO_REDE
if "%rede%"=="0" goto MENU

goto REDE

:RENOVAR_IP
cls
echo ================= RENOVAR IP =================
echo.

call :PROGRESSO

ipconfig /release
ipconfig /flushdns
ipconfig /renew

echo.
echo [OK] Rede renovada.
pause
goto REDE

:RESET_REDE
cls
echo ================= RESET REDE =================
echo.

call :PROGRESSO

netsh int ip reset
netsh winsock reset

echo.
echo Reinicializacao necessaria.
pause
goto REDE

:MAPEAR
cls
echo ================= MAPEAR UNIDADE =================
echo.

set /p letra=Digite a letra da unidade: 
set /p caminho=Digite o caminho da rede: 

call :PROGRESSO

net use %letra% %caminho% /persistent:yes

echo.
echo [OK] Unidade mapeada.
pause
goto REDE

:TESTE_PING
cls
echo ================= TESTE DE CONECTIVIDADE =================
echo.

set /p host=Digite IP ou hostname: 

ping %host%

pause
goto REDE

:INFO_REDE
cls
ipconfig /all
pause
goto REDE

:: ============================================================
:: SISTEMA
:: ============================================================

:SISTEMA
cls
echo ================================================================================
echo                         SISTEMA E MANUTENCAO
echo ================================================================================
echo.
echo  [1] Limpeza de Disco
echo  [2] Reparar Windows
echo  [3] Windows Update
echo  [4] Reiniciar Servico
echo  [5] Informacoes do Sistema
echo  [0] Voltar
echo.

set /p sistema=Opcao: 

if "%sistema%"=="1" goto LIMPEZA
if "%sistema%"=="2" goto REPARAR
if "%sistema%"=="3" goto UPDATE
if "%sistema%"=="4" goto REINICIAR_SERVICO
if "%sistema%"=="5" goto INFO_PC
if "%sistema%"=="0" goto MENU

goto SISTEMA

:LIMPEZA
cls
call :PROGRESSO
cleanmgr /sagerun:1
pause
goto SISTEMA

:REPARAR
cls
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
pause
goto SISTEMA

:UPDATE
cls
powershell Install-Module PSWindowsUpdate -Force
powershell Get-WindowsUpdate -Install -AcceptAll
pause
goto SISTEMA

:REINICIAR_SERVICO
cls
echo.
sc query state= all | find "SERVICE_NAME"

echo.
set /p servico=Digite o nome do servico: 

call :PROGRESSO

sc stop "%servico%"
sc start "%servico%"

echo.
echo [OK] Servico reiniciado.
pause
goto SISTEMA

:INFO_PC
cls
systeminfo
pause
goto SISTEMA

:: ============================================================
:: SOFTWARE
:: ============================================================

:SOFTWARE
cls
echo ================================================================================
echo                         SOFTWARE E PROCESSOS
echo ================================================================================
echo.
echo  [1] Instalacao MSI
echo  [2] Desinstalacao MSI
echo  [3] Finalizar Processo
echo  [4] Listar Processos
echo  [0] Voltar
echo.

set /p soft=Opcao: 

if "%soft%"=="1" goto INSTALAR_MSI
if "%soft%"=="2" goto DESINSTALAR
if "%soft%"=="3" goto FINALIZAR_PROCESSO
if "%soft%"=="4" goto LISTAR_PROCESSOS
if "%soft%"=="0" goto MENU

goto SOFTWARE

:INSTALAR_MSI
cls
set /p caminho=Digite caminho do MSI: 

call :PROGRESSO

msiexec /i "%caminho%" /qn /norestart

echo.
echo [OK] Instalacao executada.
pause
goto SOFTWARE

:DESINSTALAR
cls
set /p guid=Digite GUID do aplicativo: 

call :PROGRESSO

msiexec /x %guid% /qn /norestart

echo.
echo [OK] Desinstalacao executada.
pause
goto SOFTWARE

:LISTAR_PROCESSOS
cls
echo ================= PROCESSOS EM EXECUCAO =================
echo.
echo  Use ESPACO para avancar pagina ou Q para sair da listagem.
echo.
pause

tasklist /fo table | more

echo.
pause
goto SOFTWARE

:FINALIZAR_PROCESSO
cls
echo ================= PROCESSOS EM EXECUCAO =================
echo.

tasklist

echo.
set /p processo=Digite o processo EXATO (ex: chrome.exe): 

echo.
echo Confirmar encerramento de %processo% ?
pause

call :PROGRESSO

taskkill /f /im "%processo%"

echo.
echo [OK] Processo finalizado.
pause
goto SOFTWARE

:: ============================================================
:: FERRAMENTAS RAPIDAS
:: ============================================================

:FERRAMENTAS
cls
echo ================================================================================
echo                         FERRAMENTAS RAPIDAS
echo ================================================================================
echo.
echo  [1] Abrir CMD
echo  [2] Abrir PowerShell
echo  [3] Abrir Gerenciador de Tarefas
echo  [4] Abrir Painel de Controle
echo  [5] Abrir Impressoras
echo  [0] Voltar
echo.

set /p ferr=Opcao: 

if "%ferr%"=="1" start cmd
if "%ferr%"=="2" start powershell
if "%ferr%"=="3" start taskmgr
if "%ferr%"=="4" control
if "%ferr%"=="5" control printers
if "%ferr%"=="0" goto MENU

goto FERRAMENTAS

:: ============================================================
:: BARRA DE PROGRESSO
:: ============================================================

:PROGRESSO
echo.
echo Processando...
ping localhost -n 2 >nul
echo [#####               ] 25%%
ping localhost -n 2 >nul
echo [##########          ] 50%%
ping localhost -n 2 >nul
echo [###############     ] 75%%
ping localhost -n 2 >nul
echo [####################] 100%%
echo.
goto :eof