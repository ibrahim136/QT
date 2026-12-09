import QtQuick
import QtQuick.Layouts

RowLayout {
    id: header_area
    Layout.fillHeight: true
    Layout.preferredHeight: 4
    Layout.fillWidth: true
    ColumnLayout {
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 2
        ColumnLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Text {

                text: "Good evening, Ibrahim"
                fontSizeMode: Text.Fit
                font.pixelSize: 12
                color: "#E2E8F0"
            }
            Text {
                id: date_text
                text: Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
                fontSizeMode: Text.Fit
                font.pixelSize: 14
                color: "#7B8898"
            }
            Timer {
                interval: 1000 * 60
                running: true
                repeat: true
                onTriggered: date_text.text = Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
            }
        }
    }
    Item {
        Layout.fillHeight: true
        Layout.fillWidth: true
    }
    RowLayout {
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 10
        spacing: 15
        Image {
            Layout.preferredWidth: 24
            Layout.preferredHeight: 24
            source: "qrc:/new/prefix1/weather.svg"
            fillMode: Image.PreserveAspectFit
        }
        ColumnLayout {
            Text {
                id: weather_text
                text: "21 ℃"
                fontSizeMode: Text.Fit
                font.pixelSize: 10
                color: "#7B8898"
            }
            Text {

                text: "Alexandria"
                fontSizeMode: Text.Fit
                font.pixelSize: 11
                color: "#E2E8F0"
            }
        }
    }
}
