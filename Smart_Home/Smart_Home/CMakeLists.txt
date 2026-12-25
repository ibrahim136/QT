cmake_minimum_required(VERSION 3.16)

project(Smart_Home VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appSmart_Home
    main.cpp
)

set_target_properties(appSmart_Home PROPERTIES AUTORCC ON)

target_sources(appSmart_Home
    PRIVATE
        icons.qrc
)

set_source_files_properties(FrontEnd/theme/Theme.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(appSmart_Home
    URI Smart_Home
    QML_FILES
        FrontEnd/Main.qml
        FrontEnd/main_screen/Main_Screen.qml

        FrontEnd/home_page/Home_Page.qml
        FrontEnd/left_bar/Left_Bar.qml

        FrontEnd/home_page/page_content/Climate_Card.qml
        FrontEnd/home_page/page_content/Energy_Card.qml
        FrontEnd/home_page/page_content/Header_Area.qml
        FrontEnd/home_page/page_content/Living_Room.qml
        FrontEnd/home_page/page_content/Security_Card.qml
        FrontEnd/home_page/page_content/Status_Row.qml
        FrontEnd/theme/Theme.qml

        FrontEnd/lighting_page/page_content/Light_Mode.qml
        FrontEnd/lighting_page/Lighting_Page.qml
        FrontEnd/lighting_page/page_content/Header_Area_Light.qml
        FrontEnd/lighting_page/page_content/Footer_Area_Light.qml
        FrontEnd/lighting_page/page_content/Light_Devices.qml
        FrontEnd/climate_page/page_content/Climate_Devices.qml FrontEnd/climate_page/page_content/Climate_Mode.qml FrontEnd/climate_page/page_content/Footer_Area_Climate.qml FrontEnd/climate_page/page_content/Header_Area_Climate.qml FrontEnd/climate_page/Climate_Page.qml
    SOURCES BackEnd/LightController/lightcontroller.h BackEnd/LightController/lightcontroller.cpp
    BackEnd/ClimateController/climatecontroller.h BackEnd/ClimateController/climatecontroller.cpp

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appSmart_Home PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSmart_Home
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appSmart_Home
    PRIVATE Qt6::Quick
)

target_include_directories(appSmart_Home
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/BackEnd/LightController
        ${CMAKE_CURRENT_SOURCE_DIR}/BackEnd/ClimateController
)

install(TARGETS appSmart_Home
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

