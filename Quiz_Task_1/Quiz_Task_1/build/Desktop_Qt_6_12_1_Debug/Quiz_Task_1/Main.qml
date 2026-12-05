import QtQuick

//import QtQuick.Layouts
Window {
    id: root
    height: 600
    width: 800
     minimumWidth: 500
    // minimumHeight: 600
    // maximumWidth: 800
    // maximumHeight: 600
    visible: true
    color: "#279CF5"

    Rectangle {
        id: spacer
        width: root.width
        height: parent.height*50/600
        visible:false
    }

    Rectangle {
        id: upper_bar
        width: root.width
        height: spacer.height
        anchors.top: spacer.top
        anchors.bottom:spacer.bottom
        anchors.left: spacer.left
        anchors.right: spacer.right
        anchors.margins: 5
        gradient: Gradient {
                 orientation: Gradient.Horizontal
                 GradientStop { position: 0.0; color: "lightsteelblue" }
                 GradientStop { position: 0.35; color: "blue" }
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
            }
            Image {
                source: "qrc:/new/prefix1/wifi.png"
                width: r1.image2_size
                height: r1.image2_size
            }
            Image {
                id: volume_icon
                source: "qrc:/new/prefix1/volume_on.png"
                width: r1.image2_size
                height: r1.image2_size
            }
            Text {

                text: upper_bar.volume
                font.pixelSize: r1.image2_size*0.65
            }
        }
        Text {
            text: Qt.formatDateTime(new Date(), "h:mm ap")
            font.pixelSize: r1.image2_size*0.9
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
            //anchors.verticalCenter:parent.verticalCenter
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
        anchors.bottom:parent.bottom
        height: parent.height*100/600
        width: root.width
        visible:false
    }
    Row {
        id: middle_bar
        width: root.width
        height: parent.height*450/600
        anchors.top: upper_bar.bottom
        anchors.bottom:lower_bar.top
        anchors.left: spacer2.left
        anchors.right: spacer2.right
        anchors.margins: 5
        padding: 2

        property int volume: 50
        Rectangle {
            id: r2
            color: "red"
            radius: 15
            width: middle_bar.width*0.5
            height: middle_bar.height - 2*middle_bar.padding
            property int image_size: parent.height
            Image {
                source: "qrc:/new/prefix2/home.png"
                width: r2.image_size
                height: r2.image_size
            }

        }
    }
    Rectangle {
        id: lower_bar
        width: root.width
        height: spacer2.height
        anchors.top: spacer2.top
        anchors.bottom:spacer2.bottom
        anchors.left: spacer2.left
        anchors.right: spacer2.right
        anchors.margins: 5

        color: "#095B9A"
        radius: 15
        //border.color:root.color
        property int volume: 50
        Row {id: r3
            spacing: 70
            padding: 2
            property int image_size: parent.height
            Image {
                source: "qrc:/new/prefix2/home.png"
                width: r3.image_size
                height: r3.image_size
            }
            Image {
                source: "qrc:/new/prefix2/navigation.png"
                width: r3.image_size
                height: r3.image_size
            }
            Image {
                source: "qrc:/new/prefix2/media.png"
                width: r3.image_size
                height: r3.image_size
            }
            Image {
                source: "qrc:/new/prefix2/phone.png"
                width: r3.image_size
                height: r3.image_size
            }
            Image {
                source: "qrc:/new/prefix2/settings.png"
                width: r3.image_size
                height: r3.image_size
            }

        }
    }
}
