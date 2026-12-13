import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material

Rectangle {
    id: security_card
    Layout.fillHeight: true
    Layout.fillWidth: true
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder

    property bool isArmed: true
    property alias isDoorLocked: door_switch.checked

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.gap * 0.6
        spacing: Theme.gap * 0.6

        // 1. Header: Security + Armed Badge
        RowLayout {
            Layout.fillWidth: true

            Text {
                text: "Security"
                color: Theme.textPrimary
                font.pixelSize: Theme.gap * 1.1
                font.weight: Font.DemiBold
                Layout.fillWidth: true
            }

            Rectangle {
                implicitWidth: armed_text.implicitWidth + Theme.gap * 0.9
                implicitHeight: armed_text.implicitHeight + Theme.gap * 0.35
                radius: implicitHeight / 2
                color: security_card.isArmed ? Theme.securityArmedBg : Theme.securityDisarmedBg

                Text {
                    id: armed_text
                    anchors.centerIn: parent
                    text: security_card.isArmed ? "Armed" : "Disarmed"
                    color: security_card.isArmed ? Theme.securityArmedText : Theme.securityDisarmedText
                    font.pixelSize: Theme.gap * 0.65
                    font.weight: Font.DemiBold
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: security_card.isArmed = !security_card.isArmed
                }
            }
        }

        // 2. Camera Feed Area
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: Theme.gap * 0.5
            border.width: 1
            border.color: Theme.cardBorder

            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: Theme.securityCamTop }
                GradientStop { position: 1.0; color: Theme.securityCamBottom }
            }

            // LIVE Badge
            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: Theme.gap * 0.5
                implicitWidth: live_text.implicitWidth + Theme.gap * 0.6
                implicitHeight: live_text.implicitHeight + Theme.gap * 0.25
                radius: Theme.gap * 0.2
                color: Theme.securityLiveBadge

                Text {
                    id: live_text
                    anchors.centerIn: parent
                    text: "LIVE"
                    color: Theme.textPrimary
                    font.pixelSize: Theme.gap * 0.55
                    font.weight: Font.Bold
                }
            }

            // Camera Label
            Text {
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.margins: Theme.gap * 0.5
                text: "Front Door"
                color: Theme.textPrimary
                font.pixelSize: Theme.gap * 0.7
                font.weight: Font.Medium
            }
        }

        // 3. Footer: Lock Icon + Status + Custom Switch
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.gap * 0.4

            Text {
                text: door_switch.checked ? "\uD83D\uDD12" : "\uD83D\uDD13"
                color: door_switch.checked ? Theme.securityArmedText : Theme.textSecondary
                font.pixelSize: Theme.gap * 0.85
            }

            Text {
                text: door_switch.checked ? "Door locked" : "Door unlocked"
                color: Theme.textPrimary
                font.pixelSize: Theme.gap * 0.75
                font.weight: Font.Medium
                Layout.fillWidth: true
            }

            Switch {
                id: door_switch
                checked: true
                Layout.preferredWidth: Theme.gap * 2.2
                Layout.preferredHeight: Theme.gap * 1.1
                padding: 0
                indicator: Rectangle {
                    implicitWidth: Theme.gap * 2.2
                    implicitHeight: Theme.gap * 1.1
                    x: door_switch.leftPadding
                    y: parent.height / 2 - height / 2
                    radius: height / 2
                    color: door_switch.checked ? Theme.sidebarButtonActiveBorder : Theme.switchThumb
                    border.color: door_switch.checked ? Theme.accentPrimary : Theme.switchThumbPressed

                    Behavior on color {
                        ColorAnimation { duration: 400 }
                    }

                    Rectangle {
                        x: door_switch.checked ? parent.width - width : 0
                        width: parent.height
                        height: parent.height
                        radius: height / 2
                        color: door_switch.down ? Theme.switchThumbPressed : Theme.switchThumb
                        border.color: door_switch.checked
                                      ? (door_switch.down ? Theme.switchThumbBorderOnPressed : Theme.switchThumbBorderOn)
                                      : Theme.switchThumbBorderOff
                        Behavior on x {
                            NumberAnimation { duration: 400 }
                        }
                    }
                }
            }
        }
    }
}