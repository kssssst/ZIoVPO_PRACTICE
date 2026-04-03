cmake_minimum_required(VERSION 3.20)
project(TrayApp)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Находим Windows App SDK (WinUI 3.0)
find_package(Microsoft.WindowsAppSDK REQUIRED)

# Определяем исполняемый файл
add_executable(TrayApp WIN32
    src/App.cpp
    src/App.h
    src/MainWindow.cpp
    src/MainWindow.h
    src/App.xaml
    src/MainWindow.xaml
    TrayApp.rc
)

# Подключаем WinUI 3.0 заголовки и библиотеки
target_link_libraries(TrayApp PRIVATE
    Microsoft.WindowsAppSDK::Microsoft.WindowsAppSDK
)

# Включаем XAML-компиляцию (необходимо для WinUI)
set_target_properties(TrayApp PROPERTIES
    VS_XAML_TYPE "ApplicationDefinition"
    VS_DPI_AWARE "PerMonitorV2"
)

# Копируем иконку в выходную директорию
file(COPY resources/ DESTINATION ${CMAKE_CURRENT_BINARY_DIR}/resources)