pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
RowLayout {
    id: status_row
    signal modeSelected(int index)
    property int selected_index: 0
    spacing: Theme.gap * 0.75
    property double status_text_size: Theme.gap * 1
    property double status_image_size: Theme.gap * 1.8
    property var homeToLightModes: [
        LightController.Morning,
        LightController.Alloff,
        LightController.Movie,
        LightController.Bedtime
    ]
    Status_card {
        cardIndex: 0
        label: "Morning"
        iconSrc: "qrc:/new/prefix1/morning.svg"
        activeStart: Theme.morningActiveStart
        activeEnd: Theme.morningActiveEnd
        activeBorder: Theme.morningActiveBorder
    }

    Status_card {
        cardIndex: 1
        label: "Away"
        iconSrc: "qrc:/new/prefix1/away.svg"
        activeStart: Theme.awayActiveStart
        activeEnd: Theme.awayActiveEnd
        activeBorder: Theme.awayActiveBorder
    }

    Status_card {
        cardIndex: 2
        label: "Movie"
        iconSrc: "qrc:/new/prefix1/movie.svg"
        activeStart: Theme.movieActiveStart
        activeEnd: Theme.movieActiveEnd
        activeBorder: Theme.movieActiveBorder
    }

    Status_card {
        cardIndex: 3
        label: "Night"
        iconSrc: "qrc:/new/prefix1/night.svg"
        activeStart: Theme.nightActiveStart
        activeEnd: Theme.nightActiveEnd
        activeBorder: Theme.nightActiveBorder
    }
    component Status_card: Rectangle
    {
        id: status_card
        property int cardIndex
        property string label
        property url iconSrc
        property color activeStart
        property color activeEnd
        property color activeBorder
        readonly property bool isSelected: status_row.selected_index == cardIndex
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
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
            anchors.fill: parent
            spacing: Theme.gap*0.5
            anchors.margins:Theme.gap*0.5
            Image {

                Layout.preferredHeight: status_row.status_image_size
                Layout.preferredWidth: status_row.status_image_size
                fillMode:Image.PreserveAspectFit
                source: status_card.iconSrc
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

                LightController.mode_selected = status_row.homeToLightModes[status_card.cardIndex]
                LightController.mode(LightController.mode_selected)
                status_row.selected_index = status_card.cardIndex
                status_row.modeSelected(status_card.cardIndex)

            }
        }



    }
}

