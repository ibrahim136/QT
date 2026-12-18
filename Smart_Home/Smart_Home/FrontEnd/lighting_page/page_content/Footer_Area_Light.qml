import QtQuick
import QtQuick.Layouts
import Smart_Home
ColumnLayout {
    id: footer_area
    spacing:0
    Rectangle {
        id: sidebar_border
        Layout.preferredHeight: 1
        Layout.fillWidth:true
        color: Theme.cardBorder

    }
    Rectangle{
        color:Theme.cardBackground
        Layout.fillWidth:true
        implicitHeight:text.height*2
        RowLayout{
            anchors.fill:parent
            anchors.leftMargin:Theme.gap
            anchors.rightMargin:anchors.leftMargin
            Text {
                id:text
                text: "Total Lighting Power: " + LightController.totalPowerWatts + " W"
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap
                color: Theme.textPrimary
            }
        }
    }
}
