@echo off
title SafeMine Assist 2.1.0 - Build JAR (Minecraft 1.21.11)
where java >nul 2>nul
if errorlevel 1 (
    echo [LOI] Khong tim thay Java. Vui long cai dat JDK 21.
    pause
    exit /b 1
)
if exist gradlew.bat (
    call gradlew.bat build
) else (
    where gradle >nul 2>nul
    if errorlevel 1 (
        echo [LOI] Khong tim thay gradlew.bat hoac gradle. Cai dat Gradle 8.14+ / 9.2.1 hoac dung GitHub Actions.
        pause
        exit /b 1
    )
    gradle build
)
if errorlevel 1 (
    echo [LOI] Bien dich that bai. Kiem tra ket noi mang hoac phien ban JDK 21.
    pause
    exit /b 1
)
echo [THANH CONG] File mod da san sang tai: build\libs\safemine-assist-2.1.0.jar
pause
