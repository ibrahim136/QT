import QtQuick 2.15
import QtQuick.Layouts

RowLayout {
    id: middle_bar
    Layout.fillWidth: true
    Layout.fillHeight: true
    property color cc: Theme.bar_background_color
    Rectangle {
        id: r2
        color: middle_bar.cc
        radius: 15
        Layout.fillWidth: true
                        Layout.preferredWidth: 2
        Layout.fillHeight: true
        property int image_size: parent.height
    }
    Rectangle {
        id: r33
        color: middle_bar.cc
        radius: 15
        Layout.fillWidth: true
                        Layout.preferredWidth: 1
        Layout.fillHeight: true
        property int image_size: parent.height
        Column {
            anchors.fill: parent
            anchors.margins: 5
            spacing: 5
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
                height: parent.height * 0.005
                color: Theme.split_color
            }
        }
    }
    Rectangle {
        id: r4
        color: middle_bar.cc
        radius: 15
        Layout.fillWidth: true
                        Layout.preferredWidth: 1
        Layout.fillHeight: true
        property int image_size: parent.height
        Column {
            anchors.fill: parent
            anchors.margins: 5
            spacing: 5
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
                height: parent.height * 0.005
                color: Theme.split_color
            }
            Rectangle {
                width: parent.width
                height: parent.height * 0.60
                //color: r3.split_color
            }
            Rectangle {
                width: parent.width
                height: parent.height * 0.005
                color: Theme.split_color
            }
            Rectangle {
                width: parent.width
                height: parent.height * 0.15
                //color: r3.split_color
            }
        }
    }
}

