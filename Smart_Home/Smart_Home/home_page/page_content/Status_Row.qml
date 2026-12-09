import QtQuick
import QtQuick.Layouts

GridLayout {
    id: status_row
    signal modeSelected(int index)
    Layout.fillHeight: true
    Layout.preferredHeight: 5
    Layout.fillWidth: true
    columnSpacing: 15
    property color rec_selected_border_color: "#6D4CC2"
    property color rec_selected_start_pos: "#56389E"
    property color rec_selected_end_pos: "#2F1F63"
    property int selected_index: 0
    property var status_nos: [status_1, status_2, status_3, status_4]
    property double status_text_size: 11
    property double status_image_size: 24
    function updateSelection(newIndex) {
        selected_index = newIndex;
        var i = 0;
        var isSelected = false;
        for (; i < status_nos.length; i++) {
            isSelected = (i === selected_index);
            status_nos[i].border.color = isSelected ? rec_selected_border_color : "#263449";
            status_nos[i].gradient.stops[0].color = isSelected ? rec_selected_start_pos : "#122031";
            status_nos[i].gradient.stops[1].color = isSelected ? rec_selected_end_pos : "#122031";
        }
    }

    Rectangle {
        id: status_1
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: 15

        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: status_row.rec_selected_start_pos
            }
            GradientStop {
                position: 1.0
                color: status_row.rec_selected_end_pos
            }
        }
        border.width: 1
        border.color: status_row.rec_selected_border_color
        RowLayout {
            anchors.fill: parent
            anchors.margins: 20 * 0.5
            anchors.centerIn: parent
            Image {
                Layout.preferredWidth: status_row.status_image_size
                Layout.preferredHeight: status_row.status_image_size
                source: "qrc:/new/prefix1/morning.svg"
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "Morning"
                fontSizeMode: Text.Fit
                font.pixelSize: status_row.status_text_size
                color: "#E2E8F0"
            }
        }
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                status_row.updateSelection(0);
                status_row.modeSelected(0);
            }
        }
    }
    Rectangle {
        id: status_2
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: 15
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: "#122031"
            }
            GradientStop {
                position: 1.0
                color: "#122031"
            }
        }
        border.width: 1
        border.color: "#263449"
        RowLayout {
            anchors.fill: parent
            anchors.margins: 20 * 0.5
            anchors.centerIn: parent
            Image {
                Layout.preferredWidth: status_row.status_image_size
                Layout.preferredHeight: status_row.status_image_size
                source: "qrc:/new/prefix1/away.svg"
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "Away"
                fontSizeMode: Text.Fit
                font.pixelSize: status_row.status_text_size
                color: "#E2E8F0"
            }
        }
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                status_row.updateSelection(1);
                status_row.modeSelected(1);
            }
        }
    }
    Rectangle {
        id: status_3
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: 15
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: "#122031"
            }
            GradientStop {
                position: 1.0
                color: "#122031"
            }
        }
        border.width: 1
        border.color: "#263449"
        RowLayout {
            anchors.fill: parent
            anchors.margins: 20 * 0.5
            anchors.centerIn: parent
            Image {
                Layout.preferredWidth: status_row.status_image_size
                Layout.preferredHeight: status_row.status_image_size
                source: "qrc:/new/prefix1/movie.svg"
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "Movie"
                fontSizeMode: Text.Fit
                font.pixelSize: status_row.status_text_size
                color: "#E2E8F0"
            }
        }
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                status_row.updateSelection(2);
                status_row.modeSelected(2);
            }
        }
    }
    Rectangle {
        id: status_4
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: 15
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: "#122031"
            }
            GradientStop {
                position: 1.0
                color: "#122031"
            }
        }
        border.width: 1
        border.color: "#263449"
        RowLayout {
            anchors.fill: parent
            anchors.margins: 20 * 0.5
            anchors.centerIn: parent
            Image {
                Layout.preferredWidth: status_row.status_image_size
                Layout.preferredHeight: status_row.status_image_size
                source: "qrc:/new/prefix1/night.svg"
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "Night"
                fontSizeMode: Text.Fit
                font.pixelSize: status_row.status_text_size
                color: "#E2E8F0"

            }
        }
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                status_row.updateSelection(3);
                status_row.modeSelected(3);
            }
        }
    }
}

