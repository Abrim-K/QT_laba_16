# Исходное описание проекта для qmake.
# Оставлено для сравнения: лабораторная работа переводит проект на CMake,
# поэтому основная сборка выполняется через CMakeLists.txt.
#
# Соответствие команд:
#   QT += ...            ->  find_package(Qt6 ... COMPONENTS ...)
#                            target_link_libraries(... Qt6::...)
#   SOURCES/HEADERS      ->  qt_add_executable(...)
#   FORMS                ->  aboutdialog.ui в qt_add_executable
#   RESOURCES            ->  qt_add_resources(...)
#   CONFIG += c++17      ->  set(CMAKE_CXX_STANDARD 17)

QT += core gui widgets sql network svg

CONFIG += c++17

TEMPLATE = app
TARGET = DeployDemo
VERSION = 1.0.0

SOURCES += \
    main.cpp \
    mainwindow.cpp

HEADERS += \
    mainwindow.h

FORMS += \
    aboutdialog.ui

RESOURCES += \
    resources.qrc
