cmake_minimum_required(VERSION 3.20)
project(TrayApp)

set(CMAKE_CXX_STANDARD 17)

add_executable(TrayApp WIN32 resources/src/tray_win32.cpp)

target_compile_definitions(TrayApp PRIVATE 
    UNICODE _UNICODE WIN32_LEAN_AND_MEAN NOMINMAX
)

target_link_libraries(TrayApp PRIVATE
    shell32 user32 gdi32
)