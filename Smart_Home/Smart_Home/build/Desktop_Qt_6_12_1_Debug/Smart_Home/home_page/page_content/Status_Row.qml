import QtQuick
import QtQuick.Layouts

RowLayout {
    id: status_row
    signal modeSelected(int index)
    property int selected_index: 0
    Layout.fillHeight: true
    Layout.preferredHeight: 5
    Layout.fillWidth: true
    spacing: Theme.gap * 0.75
    property double status_text_size: Theme.gap * 1
    property double status_image_size: Theme.gap * 1.8
    Status_card {
        cardIndex: 0
        label: "Morning"
        iconSrc: "qrc:/new/prefix1/morning.svg"
    }

    Status_card {
        cardIndex: 1
        label: "Away"
        iconSrc: "qrc:/new/prefix1/away.svg"
    }

    Status_card {
        cardIndex: 2
        label: "Movie"
        iconSrc: "qrc:/new/prefix1/movie.svg"
    }

    Status_card {
        cardIndex: 3
        label: "Night"
        iconSrc: "qrc:/new/prefix1/night.svg"
    }
    component Status_card: Rectangle
    {
        id: status_card
        property int cardIndex
        property string label
        property url iconSrc
        readonly property bool isSelected: status_row.selected_index === cardIndex
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: Theme.gap * 0.75
        border{
            width: 1
            color: isSelected ? Theme.modeActiveBorder : Theme.modeInactiveBorder
            Behavior on color{
                ColorAnimation{duration: 200}
            }
        }
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: status_card.isSelected ? Theme.modeActiveStart : Theme.modeInactiveBackground
                Behavior on color { ColorAnimation { duration: 200 } }
            }
            GradientStop {
                position: 1.0
                color: status_card.isSelected ? Theme.modeActiveEnd : Theme.modeInactiveBackground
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
                color:"#E2E8F0"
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

