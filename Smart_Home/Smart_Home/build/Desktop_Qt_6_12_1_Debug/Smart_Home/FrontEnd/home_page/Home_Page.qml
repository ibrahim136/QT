import QtQuick
import QtQuick.Layouts
ColumnLayout {
    id: right_area
    Layout.fillHeight: true
    Layout.fillWidth: true
    spacing: Theme.gap
    Header_Area {}
    Status_Row {
        id: statusRow
        Layout.fillHeight: false
        Layout.preferredHeight: Theme.gap * 3
        onModeSelected: function(index) {
            livingRoom.applyMode(index)
            climate_card.mode_selected(index)
        }
    }

    RowLayout {
        Layout.fillHeight: true
        Layout.fillWidth: true
        spacing: Theme.gap
        ColumnLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 6
            spacing: Theme.gap
            RowLayout {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredHeight: 6
                Living_Room {
                    id: livingRoom
                    Component.onCompleted: applyMode(statusRow.selected_index)
                }
            }
            RowLayout {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredHeight: 4
                spacing: Theme.gap
                Security_Card{

                }
                Energy_Card{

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
                    id:climate_card
                    upper_title:"Climate"
                    seperate:true
                }
            }
        }
    }
}
