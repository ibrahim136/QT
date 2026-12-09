import QtQuick
import QtQuick.Layouts

Window {
    id: main
    width: 1080
    height: 720
    minimumWidth: 820
    minimumHeight: 540
    visible: true
    color: "#0B131E"
    property real scaleFactor: Math.min(width / 1080, height / 720)

    property int radius: Math.round(15 * scaleFactor)
    property int margin_no: Math.round(20 * scaleFactor)
    property int spacing_no: Math.round(15 * scaleFactor)
    property color right_area_text_color: "#E2E8F0"
    property color right_area_small_text_color: "#7B8898"
    RowLayout {
        anchors.fill: parent
        anchors.rightMargin: main.margin_no
        spacing: main.margin_no
        Left_Bar {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 1
        }

        ColumnLayout {
            id: right_area
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 5
            spacing: main.spacing_no
            Layout.bottomMargin: main.margin_no
            Layout.topMargin: main.margin_no
            property color rec_color: "#122031"
            property color rec_border_color: "#263449"
            property int rec_border_width: 1
            Header_Area {}
            Status_Row {}

            RowLayout {
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.fillWidth: true
                spacing: main.spacing_no
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 6
                    spacing: main.spacing_no
                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredHeight: 6
                        ColumnLayout {
                            Living_Room {}
                        }
                    }
                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredHeight: 4
                        spacing: main.spacing_no
                        Energy_Card{

                        }

                        Security_Card{

                        }
                    }
                }
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 4

                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true

                        Climate_Card{

                        }
                    }
                }
            }
        }
    }
}
