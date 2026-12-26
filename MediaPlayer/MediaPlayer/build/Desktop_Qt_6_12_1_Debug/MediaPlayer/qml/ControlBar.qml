import QtQuick

Item {
    id:controlBar
    required property AudioPlayer player
    readonly property real transportShift:Theme.dp(40)
    readonly property real volumeGap: Theme.dp(40)

    readonly property real volumeWidth:
        (width-transport.width)/2+transportShift-volumeGap

    signal openFolder()
    SourceButtons{
        anchors.left:parent.left
        anchors.verticalCenter:parent.verticalCenter
        onOpenFolder:{
            controlBar.openFolder()
        }
    }

    TransportControls{
        id:transport
        anchors.centerIn:parent
        anchors.horizontalCenterOffset:-controlBar.transportShift
        player:controlBar.player

    }
    VolumeControl{
        anchors.right:parent.right
        anchors.verticalCenter:parent.verticalCenter
        width:Math.min(controlBar.volumeWidth,Theme.dp(350))
        player:controlBar.player
    }
}
