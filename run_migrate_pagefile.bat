@echo off
chcp 936 >nul
echo ============================================
echo  pagefile 迁移脚本 (需管理员权限)
echo  效果: 页面文件 C:\pagefile.sys -^> D:\pagefile.sys
echo  生效: 重启后; C 盘旧 pagefile.sys 由系统自动移除
echo ============================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0migrate_pagefile_admin.ps1"
if errorlevel 1 echo [提示] 似乎未获得管理员权限, 请右键本脚本选择"以管理员身份运行"
echo.
echo 若看到 DONE 字样, 重启电脑后生效。
echo 回滚方法: 以管理员运行后手动改回 C 盘 pagefile 即可, 无数据风险。
echo.
pause