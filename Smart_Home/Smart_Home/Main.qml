import QtQuick
import QtQuick.Layouts

Window {
    id: main
    width: 1080
    height: 720
    minimumWidth: 820
    minimumHeight: 540
    visible: true
    color: "#0B131E"
    property real scaleFactor: Math.min(width / 1080, height / 720)

    property int radius: Math.round(15 * scaleFactor)
    property int margin_no: Math.round(20 * scaleFactor)
    property int spacing_no: Math.round(15 * scaleFactor)
    property color right_area_text_color: "#E2E8F0"
    property color right_area_small_text_color: "#7B8898"
    Main_Screen{

    }
    }
