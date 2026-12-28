pragma Singleton
import QtQuick

QtObject {
    property int window_height: 0
    readonly property color right_upper_bar_color:"lightsteelblue"
    readonly property color left_upper_bar_color:"#095B9A"
    readonly property color bar_background_color:"#095B9A"
    readonly property color backgound_color: "#279CF5"
    readonly property color split_color: "#EDDFDF"
    readonly property int margins_number: 5
    readonly property int spacing_number: 5
    readonly property int radius_number: 15
    readonly property int upper_bar_height: window_height * 50 / 600
    readonly property int lower_bar_height: window_height * 100 / 600
}
