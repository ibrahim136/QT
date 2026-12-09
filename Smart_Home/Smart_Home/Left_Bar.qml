import QtQuick
import QtQuick.Layouts

Rectangle {
    id:left_bar
    color: "#0D1623"
    Layout.fillWidth: true
    Layout.fillHeight: true
    function clickmessage(stringtext){
        console.log(stringtext)
    }

    ColumnLayout {
        anchors.margins:10
        anchors.fill:parent
        Layout.fillWidth: true
        Layout.fillHeight: true
        Icon_Text {
            size: 20
            image_Text_Spacing: 15
            imgSrc: "qrc:/new/prefix3/smart_home_logo.svg"
            text: "Smart Home"
            color:"Transparent"
            onIcon_click:{
                left_bar.clickmessage("Smart Home")
            }
        }
    }
    component Icon_Text: Rectangle {
        id: icon_text
        Layout.fillWidth: true
        Layout.fillHeight: true
        property real size
        property real image_Text_Spacing
        property url imgSrc
        property string text
        signal icon_click
        RowLayout {
            spacing: icon_text.image_Text_Spacing
            Image {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredHeight: icon_text.size*1.35
                Layout.preferredWidth: icon_text.size*1.35
                fillMode:Image.PreserveAspectFit
                source: icon_text.imgSrc
                Layout.alignment: Qt.AlignVCenter
            }
            Text {
                Layout.fillWidth: true
                Layout.fillHeight: true
                text: icon_text.text
                font.pixelSize: icon_text.size
                Layout.alignment: Qt.AlignVCenter
                color:"#E2E8F0"
            }
            TapHandler {
                id: tapHandler
                gesturePolicy: TapHandler.ReleaseWithinBounds
                onTapped: icon_text.icon_click()
            }
        }
    }
}
