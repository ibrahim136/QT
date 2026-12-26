cmake_minimum_required(VERSION 3.16)

project(MediaPlayer VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Multimedia : QMediaPlayer + QAudioOutput
# Network : QNetwork class : RSS podcast data

find_package(Qt6 REQUIRED COMPONENTS Quick Multimedia Network)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appMediaPlayer
    main.cpp
)

set_source_files_properties(qml/Theme.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

file(GLOB ICON_FILES CONFIGURE_DEPENDS RELATIVE
    ${CMAKE_CURRENT_SOURCE_DIR} icons/*.svg)

qt_add_qml_module(appMediaPlayer
    URI MediaPlayer
    QML_FILES
        Main.qml
        qml/Theme.qml
        qml/IconButton.qml
        qml/TransportControls.qml
        qml/NowPlaying.qml
        qml/ProgressRow.qml
        qml/VolumeControl.qml
        qml/ControlBar.qml
        qml/SourceButtons.qml
    RESOURCES
        ${ICON_FILES}
    SOURCES audioplayer.h audioplayer.cpp
    playbacksource.h playbacksource.cpp
    localplaylist.h localplaylist.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appMediaPlayer PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appMediaPlayer
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMediaPlayer
    PRIVATE Qt6::Quick Qt6::Multimedia Qt6::Network
)

install(TARGETS appMediaPlayer
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
