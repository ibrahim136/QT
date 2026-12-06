import QtQuick
import QtQuick.Layouts

//import QtQuick.Layouts
Window {
    id: root
    height: 600
    width: 1080
    minimumWidth: 550
    minimumHeight: 450
    // maximumWidth: 800
    // maximumHeight: 600
    visible: true
    color: "#279CF5"
    title: "appQuiz_Task_1 (" + width + " x " + height + ")"
    Rectangle {
        id: spacer
        width: root.width
        height: parent.height * 50 / 600
        visible: false
    }

    Rectangle {
        id: upper_bar
        width: root.width
        height: spacer.height
        anchors.top: spacer.top
        anchors.bottom: spacer.bottom
        anchors.left: spacer.left
        anchors.right: spacer.right
        anchors.margins: 5
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                position: 0.0
                color: "lightsteelblue"
            }
            GradientStop {
                position: 0.35
                color: lower_bar.color
            }
        }
        color: "#095B9A"
        radius: 15
        //border.color:root.color
        property int volume: 50
        Row {
            id: r1
            property int image2_size: parent.height
            spacing: 3
            padding: 2
            Image {
                source: "qrc:/new/prefix1/bluetooth.png"
                width: r1.image2_size
                height: r1.image2_size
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
                width: r1.image2_size
                height: r1.image2_size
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
                id: volume_icon
                source: "qrc:/new/prefix1/volume_on.png"
                width: r1.image2_size
                height: r1.image2_size
                MouseArea {
                    anchors.fill: volume_icon
                    property bool flag: true
                    onClicked: {
                        if (flag) {
                            volume_icon.source = "qrc:/new/prefix1/volume_muted.png";
                            volume_cross.visible = true;
                            flag = false;
                        } else {
                            volume_icon.source = "qrc:/new/prefix1/volume_on.png";
                            volume_cross.visible = false;
                            flag = true;
                        }
                    }
                }
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: upper_bar.volume
                font.pixelSize: r1.image2_size * 0.65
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
            font.pixelSize: r1.image2_size * 0.7
            font.bold: true
            anchors.centerIn: parent
            //anchors.verticalCenter:parent.verticalCenter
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
                id: down_list_profile
                source: "qrc:/new/prefix1/down_chevron.png"
                width: r1.image2_size
                height: r1.image2_size
                // anchors.right: parent.right
            }
            Image {
                source: "qrc:/new/prefix1/profile_circle.png"
                width: r1.image2_size
                height: r1.image2_size
                // anchors.right: down_list_profile.left
            }
        }
    }
    Rectangle {
        id: spacer2
        anchors.bottom: parent.bottom
        height: parent.height * 100 / 600
        width: root.width
        visible: false
    }
    Row {
        id: middle_bar
        width: root.width
        height: parent.height * 450 / 600
        anchors.top: upper_bar.bottom
        anchors.bottom: lower_bar.top
        anchors.left: spacer2.left
        anchors.right: spacer2.right
        anchors.margins: 5
        padding: 2
        spacing: 5
        property color cc: lower_bar.color
        Rectangle {
            id: r2
            color: middle_bar.cc
            radius: 15
            width: middle_bar.width * 0.5 - middle_bar.spacing
            height: middle_bar.height - 2 * middle_bar.padding
            property int image_size: parent.height
        }
        Rectangle {
            id: r33
            color: middle_bar.cc
            radius: 15
            width: middle_bar.width * 0.25 - middle_bar.spacing
            height: middle_bar.height - 2 * middle_bar.padding
            property int image_size: parent.height
            Column {
                anchors.fill: parent
                anchors.margins: 5
                spacing:5
                RowLayout {
                    id: _Media_Row
                    height: 0.10 * parent.height
                    width: parent.width
                    spacing: 5
                    Image {
                        id: media_icon
                        source: "qrc:/new/prefix3/music_note.png"
                        Layout.preferredHeight: parent.height * 0.7
                        Layout.preferredWidth: parent.height * 0.7
                        fillMode: Image.PreserveAspectFit
                        MouseArea {
                            anchors.fill: parent
                            property bool flag: true
                            onClicked: {
                                if (flag) {
                                    media_icon.source = "qrc:/new/prefix3/music_note_on.png";
                                    flag = false;
                                } else {
                                    media_icon.source = "qrc:/new/prefix3/music_note.png";
                                    flag = true;
                                }
                            }
                        }
                    }

                    Text {
                        text: "Media Player"
                        color: "white"
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: parent.height * 0.55
                        fontSizeMode: Text.Fit
                        minimumPixelSize: 10
                        elide: Text.ElideRight
                    }

                    Image {
                        source: "qrc:/new/prefix3/chevron_right.png"
                        Layout.preferredHeight: parent.height * 0.7
                        Layout.preferredWidth: parent.height * 0.7
                        fillMode: Image.PreserveAspectFit
                    }
                }
                Rectangle {
                    width: parent.width
                    height: parent.height*0.005
                    color: r3.split_color
                }
            }
        }
        Rectangle {
            id: r4
            color: middle_bar.cc
            radius: 15
            width: middle_bar.width * 0.25 - middle_bar.spacing
            height: middle_bar.height - 2 * middle_bar.padding
            property int image_size: parent.height
            Column {
                anchors.fill: parent
                anchors.margins: 5
                spacing:5
                RowLayout {
                    id: _HVAC_Row
                    height: 0.10 * parent.height
                    width: parent.width
                    spacing: 5
                    Image {
                        id: _HVAC_icon
                        source: "qrc:/new/prefix3/ac_unit.svg"
                        Layout.preferredHeight: parent.height * 0.7
                        Layout.preferredWidth: parent.height * 0.7
                        fillMode: Image.PreserveAspectFit
                        MouseArea {
                            anchors.fill: parent
                            property bool flag: true
                            onClicked: {
                                if (flag) {
                                    _HVAC_icon.source = "qrc:/new/prefix3/ac_unit_on.png";
                                    flag = false;
                                } else {
                                    _HVAC_icon.source = "qrc:/new/prefix3/ac_unit.svg";
                                    flag = true;
                                }
                            }
                        }
                    }

                    Text {
                        text: "HVAC"
                        color: "white"
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: parent.height * 0.55
                        fontSizeMode: Text.Fit
                        minimumPixelSize: 10
                        elide: Text.ElideRight
                    }

                    Image {
                        source: "qrc:/new/prefix3/chevron_right.png"
                        Layout.preferredHeight: parent.height * 0.7
                        Layout.preferredWidth: parent.height * 0.7
                        fillMode: Image.PreserveAspectFit
                    }
                }
                Rectangle {
                    width: parent.width
                    height: parent.height*0.005
                    color: r3.split_color
                }
                Rectangle {
                    width: parent.width
                    height: parent.height*0.60
                    //color: r3.split_color
                }
                Rectangle {
                    width: parent.width
                    height: parent.height*0.005
                    color: r3.split_color
                }
                Rectangle {
                    width: parent.width
                    height: parent.height*0.15
                    //color: r3.split_color
                }
            }
        }
    }
    Rectangle {
        id: lower_bar
        width: root.width
        height: spacer2.height
        anchors.top: spacer2.top
        anchors.bottom: spacer2.bottom
        anchors.left: spacer2.left
        anchors.right: spacer2.right
        anchors.margins: 5

        color: "#095B9A"
        radius: 15
        //border.color:root.color
        property int volume: 50
        RowLayout {
            id: r3
            anchors.fill: parent
            anchors.margins: 5
            property int image_size: height
            property color split_color: "#EDDFDF"
            Image {
                source: "qrc:/new/prefix2/home.png"
                Layout.fillWidth: true
                Layout.preferredHeight: r3.image_size
                fillMode: Image.PreserveAspectFit
            }
            Rectangle {
                Layout.preferredWidth: 2
                Layout.fillHeight: true
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                color: r3.split_color
            }
            Image {
                source: "qrc:/new/prefix2/navigation.png"
                Layout.fillWidth: true
                Layout.preferredHeight: r3.image_size
                fillMode: Image.PreserveAspectFit
            }
            Rectangle {
                Layout.preferredWidth: 2
                Layout.fillHeight: true
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                color: r3.split_color
            }
            Image {
                source: "qrc:/new/prefix2/media.png"
                Layout.fillWidth: true
                Layout.preferredHeight: r3.image_size
                fillMode: Image.PreserveAspectFit
            }
            Rectangle {
                Layout.preferredWidth: 2
                Layout.fillHeight: true
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                color: r3.split_color
            }
            Image {
                source: "qrc:/new/prefix2/phone.png"
                Layout.fillWidth: true
                Layout.preferredHeight: r3.image_size
                fillMode: Image.PreserveAspectFit
            }
            Rectangle {
                Layout.preferredWidth: 2
                Layout.fillHeight: true
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                color: r3.split_color
            }
            Image {
                source: "qrc:/new/prefix2/settings.png"
                Layout.fillWidth: true
                Layout.preferredHeight: r3.image_size
                fillMode: Image.PreserveAspectFit
            }
        }
    }
}
