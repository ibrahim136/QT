import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Window {
    id: main
    width: 1024
    height: 640
    visible: true
    color: "#0B131E"
    property int radius: 15
    property int margin_no: 15
    property int spacing_no: 15
    RowLayout {
        anchors.fill: parent
        anchors.rightMargin: main.margin_no
        spacing: main.spacing_no
        Rectangle {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 1.25
            color: "#0D1623"
        }
        ColumnLayout {
            id: right_area
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 5
            spacing: main.spacing_no
            Layout.bottomMargin: main.margin_no
            Layout.topMargin: main.margin_no
            property color rec_color: "#122031"
            property color rec_border_color: "#263449"
            property int rec_border_width: 1
            RowLayout {
                Layout.fillHeight: true
                Layout.preferredHeight: 2
                Layout.fillWidth: true
            }
            RowLayout {
                Layout.fillHeight: true
                Layout.preferredHeight: 5
                Layout.fillWidth: true
                spacing: main.spacing_no
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    color: right_area.rec_color
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                }
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    color: right_area.rec_color
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                }
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    color: right_area.rec_color
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                }
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    color: right_area.rec_color
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                }
            }
            RowLayout {
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.fillWidth: true
                spacing: main.spacing_no
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    spacing: main.spacing_no
                    RowLayout {
                        ColumnLayout {
                            Rectangle {
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 1
                                radius: main.radius
                                color: right_area.rec_color
                                border.width: right_area.rec_border_width
                                border.color: right_area.rec_border_color
                                ColumnLayout {
                                    Layout.fillHeight: true
                                    Layout.fillWidth: true
                                    anchors.fill: parent
                                    anchors.margins: main.margin_no
                                    spacing: main.spacing_no
                                    RowLayout {
                                        Layout.fillHeight: true
                                        Layout.preferredHeight: 1
                                        Layout.fillWidth: true
                                        Text {
                                            verticalAlignment: Text.AlignVCenter
                                            fontSizeMode: Text.Fit
                                            font.pixelSize:20
                                            text: "Living Room"
                                            color: "#E2E8F0"
                                        }
                                        Item{
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                        }
                                        Text {
                                            verticalAlignment: Text.AlignBottom
                                            fontSizeMode: Text.Fit
                                            font.pixelSize:15
                                            text: "4 devices"
                                            color: "#7B8898"
                                        }
                                    }
                                    GridLayout {
                                        columns: 2
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        Layout.preferredHeight: 10
                                        columnSpacing: main.spacing_no
                                        rowSpacing: main.spacing_no
                                        property color rec_color: "#1B2C44"
                                        property color rec_border_color: "#263B59"
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            color: parent.rec_color
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            color: parent.rec_color
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            color: parent.rec_color
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            color: parent.rec_color
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                    }
                                }
                            }
                        }
                    }
                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        spacing: main.spacing_no
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                        }
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                        }
                    }
                }
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    spacing: main.spacing_no

                    RowLayout {
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                        }
                    }
                }
            }
        }
    }
}
