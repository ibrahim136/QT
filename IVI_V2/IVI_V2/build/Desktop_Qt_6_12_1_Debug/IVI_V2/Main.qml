import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 1600
    height: 900
    minimumWidth: 800
    minimumHeight: 480
    visible: true
    title: qsTr("IVI")
    IVI_Home{
        width:parent.width
        height:parent.height
    }


}
