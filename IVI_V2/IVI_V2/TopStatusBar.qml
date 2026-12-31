import QtQuick

Rectangle{
    id:root
    implicitWidth:1200
    implicitHeight:50
    radius:height/2
    gradient:Gradient{
        orientation:Gradient.Horizontal
        GradientStop{
            position:0.0
            color:Theme.topStatusBarColor1
        }
        GradientStop{
            position:0.35
            color:Theme.topStatusBarColor2
        }
        GradientStop{
            position:1.0
            color:Theme.topStatusBarColor3
        }
    }
    border.color: Theme.topStatusBarBorderColor
    border.width:2

    // state: Bind those with C++ backend
    property bool bluetoothOn: true
    property bool bluetoothConnected: true
    property bool wifiOn: true
    property int wifiStrength: 3
    property int volume:60
    property bool muted: false

    // status bar is just report the event to its parent,
    // "What was clicked" and the parent decide how to react.
    signal itemClicked(string message)

    readonly property color textColor: Theme.topStatusBarTextColor
    readonly property color offColor: Theme.topStatusBaroffColor

    //Reusable icon: to render the icons

    component Icon:Image{
        property real size:28
        width:size
        height:size
        sourceSize.width:size
        sourceSize.height:size
    }
    Row{
        anchors.left:parent.left
        anchors.leftMargin:35
        anchors.verticalCenter:parent.verticalCenter
        spacing:25

        //BT
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            source: !root.bluetoothOn ? "icons/bluetooth_off.svg":
                    root.bluetoothConnected ? "icons/bluetooth_connected.svg":
                    "icons/bluetooth_on.svg"
            opacity:btTap.pressed ? 0.5:1.0
            TapHandler{
                id:btTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:{
                    root.bluetoothOn=!root.bluetoothOn
                    root.itemClicked("Bluetooth "+(root.bluetoothOn?"ON":"OFF"))
                }
            }
        }

        // WIFI
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            source: !root.wifiOn ? "icons/wifi_off.svg":
                    root.wifiStrength ==0 ? "icons/wifi_not_connected.svg":
                    root.wifiStrength ==1 ? "icons/wifi_strength_1.svg":
                    root.wifiStrength ==2 ? "icons/wifi_strength_2.svg":
                    "icons/wifi_strength_3.svg"

            opacity:wifiTap.pressed ? 0.5:1.0
            TapHandler{
                id:wifiTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:{
                    root.wifiOn=!root.wifiOn
                    root.itemClicked("Wifi "+(root.wifiOn?"ON":"OFF"))
                }
            }
        }

        // Volume
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            source: root.muted?"icons/volume_off.svg":
                    root.volume <= 50 ? "icons/volume_low.svg":
                    "icons/volume_high.svg"

            opacity:volumeTap.pressed ? 0.5:1.0
            TapHandler{
                id:volumeTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:{
                    root.muted=!root.muted
                    root.itemClicked("Volume "+(root.muted?"Muted":"Unmuted"))
                }
            }
        }

        // Text Volume
        Text{
            text:root.volume
            color:Theme.topStatusBarTextColor
            fontSizeMode:Text.Fit
            anchors.verticalCenter:parent.verticalCenter

        }

    }

    Text {
        id: time
        text: Qt.formatDateTime(new Date(), "h:mm:ss ap")
        font.pixelSize: root.height * 0.7
        font.bold: true
        anchors.centerIn: parent
        color:Theme.topStatusBarTextColor

    }
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: time.text = Qt.formatDateTime(new Date(), "h:mm:ss ap")
    }


    //right : driver profile
    Row{
        anchors.right:parent.right
        anchors.rightMargin:35
        anchors.verticalCenter:parent.verticalCenter
        spacing:14
        opacity:profileTap.pressed?0.5:1.0
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            size:35
            source:"icons/driver_profile.svg"
        }
        Text{
            anchors.verticalCenter:parent.verticalCenter
            text:qsTr("Driver")
            color:Theme.topStatusBarTextColor
            font.pixelSize:25
        }
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            size:35
            source:"icons/chevron_down_off.svg"
        }
        TapHandler{
            id:profileTap
            gesturePolicy:TapHandler.ReleaseWithinBounds
            onTapped:{
                root.itemClicked("Driver Profile Clicked")
            }
        }
    }

}
