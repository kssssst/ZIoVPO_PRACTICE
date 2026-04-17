# TrayApp - System Tray Application

Приложение для Windows, которое работает в области уведомлений (системном трее) панели задач.

## Основные возможности

✅ **Трей иконка**: Приложение добавляет иконку в область уведомлений при запуске
✅ **Левый клик**: Показывает главное окно приложения
✅ **Правый клик**: Открывает контекстное меню
✅ **Контекстное меню**: 
  - "Открыть" - показывает главное окно
  - "Выход" - завершает работу приложения
✅ **Восстановление трея**: Автоматически добавляет иконку при пересоздании панели задач
✅ **Фоновый режим**: Приложение продолжает работу при закрытии окна (клик по крестику)
✅ **Меню окна**: "Файл" → "Выход" для закрытия приложения
✅ **Единственный экземпляр**: Использует именованный мьютекс для запрета множественного запуска
✅ **CI/CD**: Автоматическая сборка через GitHub Actions с MSBuild и CMake

## Требования

- Windows 10/11
- Visual Studio 2022 (Community Edition или выше)
- CMake 3.20+

## Сборка

### Локальная сборка (Windows)

```bash
# Создать директорию для сборки
mkdir build
cd build

# Сконфигурировать проект с помощью CMake
cmake .. -G "Visual Studio 17 2022" -A x64

# Собрать приложение
cmake --build . --config Release
```

Собранный файл будет находиться в `build/Release/TrayApp.exe`

### Автоматическая сборка (GitHub Actions)

Сборка происходит автоматически при push в репозиторий:
- На ветках: `main`, `master`, `develop`
- Создаются артефакты в Debug и Release конфигурациях
- Артефакты доступны для скачивания в разделе "Actions"

## Структура проекта

```
TrayApp/
├── resources/src/
│   ├── tray_win32.cpp       # Главная реализация (Win32 API)
│   ├── resource.h           # Определения ресурсов
│   ├── App.cpp              # WinUI 3.0 реализация (альтернативная)
│   ├── App.h
│   ├── MainWindow.cpp
│   └── MainWindow.h
├── CMakeLists.txt           # Конфигурация CMake
├── TrayApp.rc              # Ресурсы приложения
├── .github/workflows/
│   └── build.yml           # GitHub Actions workflow
└── README.md
```

## Запуск

```bash
# Запуск с отображением окна
TrayApp.exe

# Приложение загрузится в области уведомлений
# Левый клик по иконке - показать окно
# Правый клик - контекстное меню
```

## Реализация требований

| Требование | Статус | Реализация |
|-----------|--------|-----------|
| Иконка в трее | ✅ | `AddTrayIcon()` в `WM_CREATE` и при запуске |
| Левый клик = показать окно | ✅ | `WM_TRAYICON + WM_LBUTTONUP` → `ShowMainWindow()` |
| Правый клик = контекстное меню | ✅ | `WM_TRAYICON + WM_RBUTTONUP` → `ShowContextMenu()` |
| Меню "Открыть" | ✅ | `ID_TRAY_OPEN` обработана в `WM_COMMAND` |
| Меню "Выход" | ✅ | `ID_TRAY_EXIT` обработана в `WM_COMMAND` |
| Восстановление при пересоздании трея | ✅ | `WM_TASKBARCREATED` обработана |
| Режим без окна | ✅ | `ShowWindow(g_hWnd, SW_HIDE)` при старте |
| Скрытие вместо закрытия | ✅ | `WM_CLOSE` → `SW_HIDE` вместо `WM_DESTROY` |
| Меню "Файл" → "Выход" | ✅ | Добавлено в `WM_CREATE` |
| Единственный экземпляр | ✅ | `CreateMutexW()` в `EnsureSingleInstance()` |
| Сборка GitHub CI | ✅ | `.github/workflows/build.yml` |
| Артефакты exe | ✅ | `build/Release/TrayApp.exe` |

## Технологии

- **Язык**: C/C++17
- **Фреймворк**: Win32 API
- **Система сборки**: CMake 3.20+
- **CI/CD**: GitHub Actions
- **Компилятор**: MSVC (Visual Studio 17 2022)

## Примечания

- Приложение использует именованный мьютекс `Global\TrayAppWin32_Mutex` для обеспечения единственного экземпляра
- Иконка по умолчанию используется системная (`IDI_APPLICATION`)
- Для использования пользовательской иконки нужно:
  1. Добавить файл `resources/tray_icon.ico`
  2. Раскомментировать строку в `TrayApp.rc`


## Suggestions for a good README

Every project is different, so consider which of these sections apply to yours. The sections used in the template are suggestions for most open source projects. Also keep in mind that while a README can be too long and detailed, too long is better than too short. If you think your README is too long, consider utilizing another form of documentation rather than cutting out information.

## Name
Choose a self-explaining name for your project.

## Description
Let people know what your project can do specifically. Provide context and add a link to any reference visitors might be unfamiliar with. A list of Features or a Background subsection can also be added here. If there are alternatives to your project, this is a good place to list differentiating factors.

## Badges
On some READMEs, you may see small images that convey metadata, such as whether or not all the tests are passing for the project. You can use Shields to add some to your README. Many services also have instructions for adding a badge.

## Visuals
Depending on what you are making, it can be a good idea to include screenshots or even a video (you'll frequently see GIFs rather than actual videos). Tools like ttygif can help, but check out Asciinema for a more sophisticated method.

## Installation
Within a particular ecosystem, there may be a common way of installing things, such as using Yarn, NuGet, or Homebrew. However, consider the possibility that whoever is reading your README is a novice and would like more guidance. Listing specific steps helps remove ambiguity and gets people to using your project as quickly as possible. If it only runs in a specific context like a particular programming language version or operating system or has dependencies that have to be installed manually, also add a Requirements subsection.

## Usage
Use examples liberally, and show the expected output if you can. It's helpful to have inline the smallest example of usage that you can demonstrate, while providing links to more sophisticated examples if they are too long to reasonably include in the README.

## Support
Tell people where they can go to for help. It can be any combination of an issue tracker, a chat room, an email address, etc.

## Roadmap
If you have ideas for releases in the future, it is a good idea to list them in the README.

## Contributing
State if you are open to contributions and what your requirements are for accepting them.

For people who want to make changes to your project, it's helpful to have some documentation on how to get started. Perhaps there is a script that they should run or some environment variables that they need to set. Make these steps explicit. These instructions could also be useful to your future self.

You can also document commands to lint the code or run tests. These steps help to ensure high code quality and reduce the likelihood that the changes inadvertently break something. Having instructions for running tests is especially helpful if it requires external setup, such as starting a Selenium server for testing in a browser.

## Authors and acknowledgment
Show your appreciation to those who have contributed to the project.

## License
For open source projects, say how it is licensed.

## Project status
If you have run out of energy or time for your project, put a note at the top of the README saying that development has slowed down or stopped completely. Someone may choose to fork your project or volunteer to step in as a maintainer or owner, allowing your project to keep going. You can also make an explicit request for maintainers.
