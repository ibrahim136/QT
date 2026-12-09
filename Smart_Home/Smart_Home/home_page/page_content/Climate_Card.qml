import QtQuick
import QtQuick.Layouts
Rectangle {
    Layout.fillHeight: true
    Layout.fillWidth: true
    Layout.preferredWidth: 1
    radius: 15
    color: "#122031"
    border.width: 1
    border.color: "#263449"
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        Text {
            text: "Climate"
            color: "#E2E8F0"
            font.pixelSize: 16
            verticalAlignment: Text.AlignBottom
            fontSizeMode: Text.Fit
        }

        Item {
            Layout.fillHeight: true
        }
    }
}

