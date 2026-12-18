import QtQuick
import QtQuick.Layouts

RowLayout {
    id: header_area
    Layout.fillWidth: true
    Layout.topMargin:Theme.gap
    ColumnLayout {
        Layout.fillWidth: true
        Text {

            text: "Good evening, Ibrahim"
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap*0.9
            color: "#E2E8F0"
        }
        Text {
            id: date_text
            text: Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
            fontSizeMode: Text.Fit
            font.pixelSize: Theme.gap*0.9
            color: "#7B8898"
        }
        Timer {
            interval: 1000 * 60
            running: true
            repeat: true
            onTriggered: date_text.text = Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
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
