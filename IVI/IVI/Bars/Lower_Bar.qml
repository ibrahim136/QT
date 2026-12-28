import QtQuick
import QtQuick.Layouts

Rectangle {
    id: lower_bar
    Layout.fillWidth: true
    Layout.preferredHeight: Theme.lower_bar_height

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

