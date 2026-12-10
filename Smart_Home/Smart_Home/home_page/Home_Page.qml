import QtQuick
import QtQuick.Layouts
ColumnLayout {
    id: right_area
    Layout.preferredWidth: 4.5
    spacing: Theme.gap
    Header_Area {}
    Status_Row {}

    RowLayout {
        Layout.fillHeight: true
        Layout.preferredHeight: 50
        Layout.fillWidth: true
        spacing: 20
        ColumnLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 6
            spacing: 20
            RowLayout {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredHeight: 6
                Living_Room {}
            }
            RowLayout {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredHeight: 4
                spacing: 20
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
