import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: security_card
    Layout.fillHeight: true
    Layout.fillWidth: true
    Layout.preferredWidth: 1
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder
    property bool is_armed: true
    property bool is_locked: false

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.gap * 0.75

        RowLayout {
            id: header_row
            Layout.fillWidth: true

            Text {
                text: "Security"
                font.pixelSize: Theme.gap * 0.9
                color: Theme.textPrimary
                Layout.minimumWidth: 0
            }

            Item { Layout.fillWidth: true }

            Rectangle {
                Layout.preferredWidth: security_status_text.implicitWidth + Theme.gap
                Layout.preferredHeight: security_status_text.implicitHeight + Theme.gap * 0.2
                Layout.maximumWidth: security_card.width * 0.5
                Layout.minimumWidth: 0
                radius: height / 2
                color: security_card.is_armed ? Theme.securityArmedBg : Theme.securityDisarmedBg

                Behavior on color {
                    ColorAnimation { duration: 200 }
                }

                Text {
                    id: security_status_text
                    anchors.fill: parent
                    anchors.leftMargin: Theme.gap * 0.2
                    anchors.rightMargin: Theme.gap * 0.2
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: security_card.is_armed ? Theme.securityArmedText : Theme.securityDisarmedText
                    text: security_card.is_armed ? "Armed" : "Disarmed"
                    font.pixelSize: Theme.gap * 0.7
                    fontSizeMode: Text.Fit
                    minimumPixelSize: 6

                    Behavior on color {
                        ColorAnimation { duration: 200 }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        security_card.is_armed = !security_card.is_armed
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumWidth: 0
            Layout.minimumHeight: 0
            gradient: Gradient {
                GradientStop { position: 0; color: Theme.securityCamTop }
                GradientStop { position: 1; color: Theme.securityCamBottom }
            }
            radius: Theme.gap * 0.5

            Rectangle {
                color: Theme.securityLiveBadge
                width: live_text.implicitWidth + Theme.gap * 0.6
                height: live_text.implicitHeight + Theme.gap * 0.2
                anchors.margins: Theme.gap * 0.5
                anchors.top: parent.top
                anchors.left: parent.left
                radius: Theme.gap * 0.2

                Text {
                    id: live_text
                    text: "Live"
                    font.pixelSize: Theme.gap * 0.6
                    font.weight: Font.Bold
                    anchors.centerIn: parent
                    horizontalAlignment: Text.AlignHCenter
                    color: Theme.textPrimary
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Text {
                id: lock_icon
                text: security_card.is_locked ? "🔒" : "🔓"
                font.pixelSize: Theme.gap * 1.25
                Layout.alignment: Qt.AlignVCenter
            }

            Text {
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                text: "Door " + (security_card.is_locked ? "locked" : "unlocked")
                font.pixelSize: Theme.gap * 0.9
                fontSizeMode: Text.Fit
                minimumPixelSize: 6
                verticalAlignment: Text.AlignVCenter
                Layout.alignment: Qt.AlignVCenter
                color: Theme.textPrimary
            }

            Switch {
                id: _switch
                Layout.preferredWidth: Theme.gap * 2.2
                Layout.preferredHeight: Theme.gap * 1.1
                Layout.alignment: Qt.AlignVCenter
                padding: 0

                indicator: Rectangle {
                    implicitWidth: Theme.gap * 2.2
                    implicitHeight: Theme.gap * 1.1
                    x: _switch.leftPadding
                    y: parent.height / 2 - height / 2
                    radius: height / 2
                    color: _switch.checked ? Theme.sidebarButtonActiveBorder : Theme.switchThumb
                    border.color: _switch.checked ? Theme.accentPrimary : Theme.switchThumbPressed

                    Behavior on color {
                        ColorAnimation { duration: 400 }
                    }

                    Rectangle {
                        x: _switch.checked ? parent.width - width : 0
                        width: parent.height
                        height: parent.height
                        radius: height / 2
                        color: _switch.down ? Theme.switchThumbPressed : Theme.switchThumb
                        border.color: _switch.checked ? (_switch.down ? Theme.switchThumbBorderOnPressed : Theme.switchThumbBorderOn) : Theme.switchThumbBorderOff

                        Behavior on x {
                            NumberAnimation { duration: 400 }
                        }
                    }
                }

                onCheckedChanged: {
                    if (checked) {
                        security_card.is_locked = true
                    } else {
                        security_card.is_locked = false
                    }
                }
            }
        }
    }
}