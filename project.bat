@echo off
title My Command Center
color 0A

:menu
cls
echo ======================================================
echo            MY COMMAND CENTER - MENU
echo ======================================================
echo [1] Lihat informasi Sistem (systeminfo)
echo [2] Cek IP Adress (ipconfig)
echo [3] Lihat Process yang Berjalan (tasklist)
echo [4] Ping Google
echo [5] Buka Notepad
echo [6] Buka Calculator
echo [7] Lihat Storage (wmic logicaldisk)
echo [8] Cek Koneksi Aktif (netstat -ano)
echo [9] Bersihkan Layar (cls)
echo [10] Restart Explorer
echo [11] Keluar
echo =======================================================
set /p pilihan=Masukkan pilihan Anda:

if "%pilihan%"=="1" systeminfo & pause & goto menu
if "%pilihan%"=="2" ipconfig & pause & goto menu
if "%pilihan%"=="3" tasklist & pause & goto menu
if "%pilihan%"=="4" ping google.com & pause & goto menu
if "%pilihan%"=="5" notepad & goto menu
if "%pilihan%"=="6" start calc & goto menu
if "%pilihan%"=="7" wmic logicaldisk get size,freespace,caption & pause & goto menu
if "%pilihan%"=="8" netstat -ano & pause & goto menu
if "%pilihan%"=="9" cls & goto menu
if "%pilihan%"=="10" taskkill /f /im explorer.exe &start explorer.exe & goto menu
if "%pilihan%"=="11" exit

echo Pilihan tidak valid!
pause
goto menu