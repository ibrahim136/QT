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
        implicitHeight:text1.height*2
        RowLayout{
            anchors.fill:parent
            anchors.leftMargin:Theme.gap
            anchors.rightMargin:anchors.leftMargin
            Text {
                id:text1
                text: "Total HVAC Power: " + LightController.totalPowerWatts + " kW"
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap
                color: Theme.footerPowerText
            }
            Item {
                Layout.fillWidth:true
            }
            Text {
                id:text2
                text: "● "
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap
                color: LightController.noActiveLights >0 ? Theme.footerActiveDot: Theme.footerInactiveDot
            }
            Text {
                id:text3
                text: LightController.noActiveLights + " of 4 zones active"
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap
                color: Theme.footerPowerText
            }


        }
    }
}
