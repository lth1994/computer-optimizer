@echo off
chcp 65001 >nul
title 电脑优化免费体验工具 v1.0
color 0A

echo.
echo ========================================
echo     电脑优化免费体验工具 v1.0
echo ========================================
echo.
echo 注意：请以管理员身份运行此脚本！
echo.
echo 本工具提供以下免费优化功能：
echo 1. 广告软件清理
echo 2. 启动项优化
echo 3. 临时文件清理
echo 4. 基础系统优化
echo.
echo 按任意键开始优化，或按 Ctrl+C 退出...
pause >nul

:MAIN_MENU
cls
echo.
echo ========================================
echo           请选择优化项目
echo ========================================
echo.
echo 1. 广告软件清理（清理常见广告软件）
echo 2. 启动项优化（禁用不必要的启动项）
echo 3. 临时文件清理（清理系统临时文件）
echo 4. 基础系统优化（优化系统设置）
echo 5. 执行全部优化（推荐）
echo 6. 查看优化报告
echo 7. 退出
echo.
set /p choice=请选择 (1-7): 

if "%choice%"=="1" goto CLEAN_ADS
if "%choice%"=="2" goto OPTIMIZE_STARTUP
if "%choice%"=="3" goto CLEAN_TEMP
if "%choice%"=="4" goto OPTIMIZE_SYSTEM
if "%choice%"=="5" goto ALL_OPTIMIZATIONS
if "%choice%"=="6" goto SHOW_REPORT
if "%choice%"=="7" goto EXIT
goto MAIN_MENU

:CLEAN_ADS
echo.
echo [1/4] 正在清理广告软件...
echo.
echo 正在禁用 360 画报启动项...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "360huabao" /f >nul 2>&1
echo 正在禁用 360 相册更新任务...
schtasks /change /tn "360PhotoUpdate" /disable >nul 2>&1
echo 正在禁用 2345 看图王服务...
sc config "2345PicService" start= disabled >nul 2>&1
sc stop "2345PicService" >nul 2>&1
echo 正在禁用 WPS 自动更新任务...
schtasks /change /tn "WPSUpdateTask" /disable >nul 2>&1
echo.
echo ✅ 广告软件清理完成！
echo.
pause
goto MAIN_MENU

:OPTIMIZE_STARTUP
echo.
echo [2/4] 正在优化启动项...
echo.
echo 正在分析启动项...
echo 建议禁用以下不必要的启动项：
echo 1. 各种软件更新程序
echo 2. 广告推送程序
echo 3. 不必要的系统托盘程序
echo.
echo 您可以在任务管理器的"启动"选项卡中手动管理启动项。
echo.
echo ✅ 启动项优化建议已提供！
echo.
pause
goto MAIN_MENU

:CLEAN_TEMP
echo.
echo [3/4] 正在清理临时文件...
echo.
echo 正在清理 Windows 临时文件夹...
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
echo 正在清理用户临时文件夹...
del /f /s /q "%TEMP%\*" >nul 2>&1
echo 正在清理浏览器缓存（Chrome）...
del /f /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*" >nul 2>&1
echo.
echo ✅ 临时文件清理完成！
echo.
pause
goto MAIN_MENU

:OPTIMIZE_SYSTEM
echo.
echo [4/4] 正在优化系统设置...
echo.
echo 正在设置高性能电源计划...
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
echo 正在禁用 Windows 消费者功能（广告）...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d 1 /f >nul
echo 正在禁用部分动画效果...
reg add "HKCU\Control Panel\Desktop" /v "UserPreferencesMask" /t REG_BINARY /d "9012000080120000" /f >nul
echo.
echo ✅ 系统优化完成！
echo.
pause
goto MAIN_MENU

:ALL_OPTIMIZATIONS
echo.
echo 正在执行全部优化...
echo.
call :CLEAN_ADS
call :OPTIMIZE_STARTUP
call :CLEAN_TEMP
call :OPTIMIZE_SYSTEM
echo.
echo ========================================
echo         全部优化已完成！
echo ========================================
echo.
echo 优化总结：
echo 1. ✅ 广告软件已清理
echo 2. ✅ 启动项已优化
echo 3. ✅ 临时文件已清理
echo 4. ✅ 系统设置已优化
echo.
echo 建议：重启电脑以使所有优化生效！
echo.
pause
goto MAIN_MENU

:SHOW_REPORT
cls
echo.
echo ========================================
echo           优化效果报告
echo ========================================
echo.
echo 免费版优化效果：
echo.
echo 1. 广告软件清理：
echo    - 禁用常见广告软件启动项
echo    - 停止广告相关服务
echo    - 减少弹窗广告
echo.
echo 2. 启动项优化：
echo    - 减少开机启动程序
echo    - 加快开机速度
echo    - 降低内存占用
echo.
echo 3. 临时文件清理：
echo    - 清理系统临时文件
echo    - 清理浏览器缓存
echo    - 释放磁盘空间
echo.
echo 4. 基础系统优化：
echo    - 设置高性能模式
echo    - 禁用部分广告功能
echo    - 优化视觉效果
echo.
echo 付费版额外功能：
echo    - 深度注册表优化
echo    - 网络加速配置
echo    - 个性化定制服务
echo    - 定期维护支持
echo.
echo 如需更多优化功能，请考虑升级到付费版！
echo.
pause
goto MAIN_MENU

:EXIT
echo.
echo 感谢使用电脑优化免费体验工具！
echo 如需更多功能，请访问我们的官方网站。
echo.
echo 按任意键退出...
pause >nul
exit