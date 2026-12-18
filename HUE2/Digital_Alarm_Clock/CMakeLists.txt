cmake_minimum_required(VERSION 3.16)

project(Digital_Alarm_Clock VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(QT_QML_GENERATE_QMLLS_INI ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appDigital_Alarm_Clock
    main.cpp
)

qt_add_qml_module(appDigital_Alarm_Clock
    URI Digital_Alarm_Clock
    QML_FILES
        Main.qml
        QML_FILES DrawerButton.qml
        QML_FILES CurrentTimePage.qml
        QML_FILES AlarmSettingPage.qml
        QML_FILES LedPage.qml

    RESOURCES
            img/icons/lightbulb.svg
            img/Background_Uhrzeit_1.png
            img/Background_Uhrzeit_2.png
            QML_FILES SecondsRing.qml
            QML_FILES BackgroundImageAnimation.qml
            QML_FILES LedControl.qml
            QML_FILES AlarmPage.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appDigital_Alarm_Clock PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appDigital_Alarm_Clock
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appDigital_Alarm_Clock
    PRIVATE Qt6::Quick Qt6::QuickControls2
)

install(TARGETS appDigital_Alarm_Clock
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
