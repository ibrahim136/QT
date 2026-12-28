import QtQuick 2.15
import QtQuick.Layouts

Rectangle {
    id: upper_bar
    Layout.fillWidth: true
    Layout.preferredHeight: Theme.upper_bar_height
    gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop {
            position: 0.0
            color: Theme.right_upper_bar_color
        }
        GradientStop {
            position: 0.35
            color: Theme.left_upper_bar_color
        }
    }
    radius: Theme.radius_number
    property int volume: 50
    RowLayout {
        id: upper_bar_r
        property int image2_size: parent.height * 0.9
        spacing: Theme.spacing_number
        anchors.margins: Theme.margins_number
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        Image {
            source: "qrc:/new/prefix1/bluetooth.png"
            Layout.preferredWidth: upper_bar_r.image2_size
            Layout.preferredHeight: upper_bar_r.image2_size
            Layout.alignment: Qt.AlignVCenter
            fillMode: Image.PreserveAspectFit
            MouseArea {
                anchors.fill: parent
                property bool flag: true
                onClicked: {
                    if (flag) {
                        parent.source = "qrc:/new/prefix1/bluetooth_on.png";
                        flag = false;
                    } else {
                        parent.source = "qrc:/new/prefix1/bluetooth.png";
                        flag = true;
                    }
                }
            }
        }
        Image {
            source: "qrc:/new/prefix1/wifi.png"
            Layout.preferredWidth: upper_bar_r.image2_size
            Layout.preferredHeight: upper_bar_r.image2_size
            Layout.alignment: Qt.AlignHCenter
            MouseArea {
                anchors.fill: parent
                property bool flag: true
                onClicked: {
                    if (flag) {
                        parent.source = "qrc:/new/prefix1/wifi_on.png";
                        flag = false;
                    } else {
                        parent.source = "qrc:/new/prefix1/wifi.png";
                        flag = true;
                    }
                }
            }
        }
        Image {
            source: "qrc:/new/prefix1/volume_on.png"
            Layout.preferredWidth: upper_bar_r.image2_size
            Layout.preferredHeight: upper_bar_r.image2_size
            Layout.alignment: Qt.AlignHCenter
            MouseArea {
                anchors.fill: parent
                property bool flag: true
                onClicked: {
                    if (flag) {
                        parent.source = "qrc:/new/prefix1/volume_muted.png";
                        volume_cross.visible = true;
                        flag = false;
                    } else {
                        parent.source = "qrc:/new/prefix1/volume_on.png";
                        volume_cross.visible = false;
                        flag = true;
                    }
                }
            }
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: upper_bar.volume
            font.pixelSize: upper_bar_r.image2_size * 0.65
            Rectangle {
                id: volume_cross
                opacity: 0.5
                //anchors.fill:parent
                anchors.centerIn: parent
                height: 2
                width: parent.implicitWidth * 1.1
                visible: false
                rotation: -35
                color: "red"
                radius: 1
                border.color: "black"
                border.width: 1
            }
        }
    }
    Text {
        id: time
        text: Qt.formatDateTime(new Date(), "h:mm:ss ap")
        font.pixelSize: upper_bar_r.image2_size * 0.7
        font.bold: true
        anchors.centerIn: parent

    }
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: time.text = Qt.formatDateTime(new Date(), "h:mm:ss ap")
    }

    Row {
        padding: 2
        spacing: 3
        anchors.right: parent.right
        Image {
            source: "qrc:/new/prefix1/profile_circle.png"
            width: upper_bar_r.image2_size
            height: upper_bar_r.image2_size
            // anchors.right: down_list_profile.left
        }
        Text{
            text:"Driver"
            font.pixelSize:upper_bar_r.image2_size*0.7
            anchors.verticalCenter:parent.verticalCenter
        }

        Image {
            id: down_list_profile
            source: "qrc:/new/prefix1/down_chevron.png"
            width: upper_bar_r.image2_size
            height: upper_bar_r.image2_size
            // anchors.right: parent.right
        }
    }
}

