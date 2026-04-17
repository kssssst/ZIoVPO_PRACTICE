#!/bin/bash
# build.sh - Script для быстрой сборки TrayApp на Windows (PowerShell)

# Версия для PowerShell (Windows)
# Сохранить как build.ps1 и запустить: .\build.ps1

# Создаём директорию build
if (-not (Test-Path "build")) {
    New-Item -ItemType Directory -Name "build" | Out-Null
    Write-Host "Директория build создана"
}

# Переходим в build
Push-Location build

# Конфигурируем CMake
Write-Host "`nКонфигурирование CMake..."
cmake .. -G "Visual Studio 17 2022" -A x64

# Проверяем результат конфигурации
if (-not $?) {
    Write-Host "Ошибка при конфигурировании CMake!" -ForegroundColor Red
    Pop-Location
    exit 1
}

# Собираем приложение
Write-Host "`nСборка приложения (Release)..."
cmake --build . --config Release

# Проверяем результат сборки
if (-not $?) {
    Write-Host "Ошибка при сборке!" -ForegroundColor Red
    Pop-Location
    exit 1
}

# Возвращаемся в исходную директорию
Pop-Location

Write-Host "`n✅ Сборка завершена успешно!" -ForegroundColor Green
Write-Host "Исполняемый файл: build/Release/TrayApp.exe" -ForegroundColor Green

# Предложение запустить приложение
$run = Read-Host "`nЗапустить приложение сейчас? (y/n)"
if ($run -eq "y" -or $run -eq "yes") {
    & "build/Release/TrayApp.exe"
}
