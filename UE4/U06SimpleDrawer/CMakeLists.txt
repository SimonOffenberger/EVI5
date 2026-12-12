cmake_minimum_required(VERSION 3.16)

project(U03TouchImageAnimation VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(app03TouchImageAnimation
    main.cpp
)

qt_add_qml_module(app03TouchImageAnimation
    URI U03TouchImageAnimation
    VERSION 1.0
    QML_FILES
        Main.qml
        RESOURCES cat-icon.png
        QML_FILES
        QML_FILES
        QML_FILES MyContent1.qml
        QML_FILES MyContent2.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(app03TouchImageAnimation PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.app03TouchImageAnimation
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)


target_link_libraries(app03TouchImageAnimation
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

include(GNUInstallDirs)
install(TARGETS app03TouchImageAnimation
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
