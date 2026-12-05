cmake_minimum_required(VERSION 3.16)

project(Session_temp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appSession_temp
    main.cpp
)

set_target_properties(appSession_temp PROPERTIES AUTORCC ON)

target_sources(appSession_temp
    PRIVATE
        iconds.qrc
)

qt_add_qml_module(appSession_temp
    URI Session_temp
    QML_FILES
    Main.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appSession_temp PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSession_temp
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appSession_temp
    PRIVATE Qt6::Quick
)

install(TARGETS appSession_temp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
