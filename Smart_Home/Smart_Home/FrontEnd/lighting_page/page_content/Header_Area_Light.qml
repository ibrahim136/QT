import QtQuick
import QtQuick.Layouts

RowLayout {
    id: header_area
    Layout.fillWidth: true
    Layout.topMargin:Theme.gap
    ColumnLayout {
        Layout.fillWidth: true
        Text {
            text: "Lighting"
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap*2
            color: Theme.textPrimary
        }
        Text {
            id: date_text
            text: "12 active lamps across 6 rooms"
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap
            color: Theme.textSecondary
        }
    }

}
