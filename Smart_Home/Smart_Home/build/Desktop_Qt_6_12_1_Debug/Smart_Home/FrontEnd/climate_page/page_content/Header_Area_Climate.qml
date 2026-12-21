import QtQuick
import QtQuick.Layouts

RowLayout {
    id: header_area
    Layout.fillWidth: true
    Layout.topMargin:Theme.gap
    ColumnLayout {
        Layout.fillWidth: true
        Text {
            text: "Climate"
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap*2
            color: Theme.textPrimary
        }
        Text {
            id: date_text
            text: "4 climate zones • Average indoor 21.3 °C"
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap
            color: Theme.textSecondary
        }

    }
    Item {
        Layout.fillWidth: true
    }
    RowLayout {
        spacing: Theme.gap
        Image {
            Layout.preferredWidth: Theme.gap*0.9
            Layout.preferredHeight: Theme.gap*0.9
            source: "qrc:/new/prefix1/weather.svg"
            fillMode: Image.PreserveAspectFit
        }
        ColumnLayout {
            Text {
                id: weather_text
                text: "21 ℃"
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap*0.9
                color: "#7B8898"
            }
            Text {

                text: "Alexandria"
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap*0.9
                color: "#E2E8F0"
            }
        }
    }

}
