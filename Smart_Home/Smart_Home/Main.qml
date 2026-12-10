import QtQuick
import QtQuick.Controls
ApplicationWindow {
    id: main
    width: 1080
    height: 720
    visible: true
    color: Theme.windowBackground
    title: "Smart Home"
    Component.onCompleted: {Theme.windowWidth = width; Theme.windowHeight = height}
    onWidthChanged: Theme.windowWidth = width
    onHeightChanged: Theme.windowHeight = height

    Main_Screen {
        anchors.fill: parent
    }
}