pragma Singleton
import QtQuick

QtObject{
    // Everything deigned for 800x480 [width x hegiht] window
    property real scaleFactor: 1
    // scaling funtion
    // density independent pixel
    // Multiply any size/dim by scaleFactor
    function dp(value)
    {
        return Math.round(value*scaleFactor)
    }

    //return icon path
    function icon(name){
        return Qt.resolvedUrl("../icons/"+name+".svg")
    }
    //sizes
    readonly property real iconSize:dp(160)
    readonly property real buttonSize:dp(50)
    readonly property real muteIconSize:dp(35)

    //list fonts
    readonly property real listFontSize: Math.max(dp(16),12)

    // colours
        readonly property color backgroundColor:      "#0f172a"
        readonly property color popupBackgroundColor: "#1e293b"
        readonly property color textColor:            "white"
        readonly property color accentColor:          "cyan"
        readonly property color warningColor:         "orange"
        readonly property color errorColor:           "#b91c1c"

}
