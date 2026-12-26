import QtQuick
import QtQuick.Layouts

Image {
    id:iconButton
    signal clicked
    property real size:Theme.buttonSize
    Layout.preferredWidth:size
    Layout.preferredHeight:size

    sourceSize.width:size
    sourceSize.height:size
    fillMode:Image.PreserveAspectFit
    scale:mouse.pressed?0.9:1.0
    opacity:enabled ? 1.0:0.4

    MouseArea{
        id:mouse
        anchors.fill:parent
        cursorShape:Qt.PointingHandCursor
        onClicked:{
            iconButton.clicked();
        }
    }


}
