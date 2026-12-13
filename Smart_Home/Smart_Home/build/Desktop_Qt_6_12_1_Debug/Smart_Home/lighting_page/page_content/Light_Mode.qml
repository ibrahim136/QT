pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
RowLayout {
    id: status_row
    Layout.fillWidth: true
    signal modeSelected(int index)
    property int selected_index: 0
    spacing: Theme.gap * 0.75
    property double status_text_size: Theme.gap
    property double status_image_size: Theme.gap
    property var mode_strings_files: [
        ["Morning", Theme.morningStart, Theme.morningEnd, Theme.morningBorder, "qrc:/new/prefix4/morning_active.svg", "qrc:/new/prefix4/morning_inactive.svg"],
        ["Focus",   Theme.focusStart,   Theme.focusEnd,   Theme.focusBorder,   "qrc:/new/prefix4/focus_active.svg",   "qrc:/new/prefix4/focus_inactive.svg"],
        ["Evening", Theme.eveningStart, Theme.eveningEnd, Theme.eveningBorder, "qrc:/new/prefix4/evening_active.svg", "qrc:/new/prefix4/evening_inactive.svg"],
        ["Hosting", Theme.hostingStart, Theme.hostingEnd, Theme.hostingBorder, "qrc:/new/prefix4/hosting_active.svg", "qrc:/new/prefix4/hosting_inactive.svg"],
        ["Bedtime", Theme.bedtimeStart, Theme.bedtimeEnd, Theme.bedtimeBorder, "qrc:/new/prefix4/bedtime_active.svg", "qrc:/new/prefix4/bedtime_inactive.svg"],
        ["All On",  Theme.allOnStart,   Theme.allOnEnd,   Theme.allOnBorder,   "qrc:/new/prefix4/all_on_active.svg",  "qrc:/new/prefix4/all_on_inactive.svg"],
        ["All Off", Theme.allOffStart,  Theme.allOffEnd,  Theme.allOffBorder,  "qrc:/new/prefix4/all_off_active.svg", "qrc:/new/prefix4/all_off_inactive.svg"]
    ]
    Repeater{
        model:status_row.mode_strings_files.length

        delegate:
            Status_card{
            required property int index
            cardIndex:index
            label:status_row.mode_strings_files[index][0]
            activeStart: status_row.mode_strings_files[index][1]
            activeEnd: status_row.mode_strings_files[index][2]
            activeBorder: status_row.mode_strings_files[index][3]
            activeIcon:status_row.mode_strings_files[index][4]
            inactiveIcon:status_row.mode_strings_files[index][5]

        }
    }
    component Status_card: Rectangle
    {
        id: status_card
        property int cardIndex
        property string label
        property url iconSrc
        property url activeIcon
        property url inactiveIcon
        property color activeStart
        property color activeEnd
        property color activeBorder
        readonly property bool isSelected: status_row.selected_index === cardIndex
        Layout.preferredHeight:content.height*2
        Layout.preferredWidth:1
        Layout.fillWidth: true
        radius: Theme.gap * 0.75
        border{
            width: 1
            color: isSelected ? status_card.activeBorder : Theme.modeInactiveBorder
            Behavior on color{
                ColorAnimation{duration: 200}
            }
        }
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: status_card.isSelected ? status_card.activeStart : Theme.modeInactiveBackground
                Behavior on color { ColorAnimation { duration: 200 } }
            }
            GradientStop {
                position: 1.0
                color: status_card.isSelected ? status_card.activeEnd : Theme.modeInactiveBackground
                Behavior on color { ColorAnimation { duration: 200 } }
            }
        }
        RowLayout {
            id:content
            anchors.centerIn: parent
            spacing: Theme.gap*0.5
            Image {
                sourceSize.width: status_row.status_image_size * 2
                sourceSize.height: status_row.status_image_size * 2
                Layout.preferredHeight: status_row.status_image_size
                Layout.preferredWidth: status_row.status_image_size
                fillMode:Image.PreserveAspectFit
                source: status_card.isSelected ? status_card.activeIcon : status_card.inactiveIcon
                Layout.alignment: Qt.AlignVCenter
            }
            Text {
                fontSizeMode: Text.HorizontalFit
                minimumPixelSize: 8
                Layout.fillWidth: true
                text: status_card.label
                font.pixelSize: status_row.status_text_size
                Layout.alignment: Qt.AlignVCenter
                color:Theme.textPrimary
            }
        }
        TapHandler {

            gesturePolicy: TapHandler.ReleaseWithinBounds
            onTapped: {
                status_row.selected_index = status_card.cardIndex
                status_row.modeSelected(status_card.cardIndex)

            }
        }



    }
}

