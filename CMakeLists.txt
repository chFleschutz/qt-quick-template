cmake_minimum_required(VERSION 3.16)

project(QtQuickTemplate LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)
set(CMAKE_AUTORCC ON)

qt_add_executable(appQtQuickTemplate WIN32
    src/main.cpp
    resources/resources.qrc
)

qt_add_qml_module(appQtQuickTemplate
    URI QuickTemplateApp
    QML_FILES
        qml/Main.qml
)

target_link_libraries(appQtQuickTemplate
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appQtQuickTemplate
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
