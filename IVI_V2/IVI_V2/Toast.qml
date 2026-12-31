import QtQuick

// Toast: popup message appears for a moment and fades away
Rectangle{
    id:toast
    property int duration: 1500
    function show(message)
    {
        label.text=message
        toast.shown=true
        hideTimer.restart()
        dump.restart()
    }
    property bool shown:false
    implicitWidth:content.implicitWidth +75
    implicitHeight:75
    radius:height/2
    border.color:Theme.toastBorderColor
    border.width:2
    gradient:Gradient{
        GradientStop{position:0.0;color:Theme.toastBckgroundColor1}
        GradientStop{position:1.0;color:Theme.toastBckgroundColor2}
    }
    opacity:shown?1.0:0.0
    Behavior on opacity{
        NumberAnimation{duration:50;easing.type:Easing.OutCubic}
    }

    Row{
        id: content
        anchors.centerIn:parent
        spacing:18
        Text{
            id:label
            color:"white"
            anchors.verticalCenter:parent.verticalCenter
            font.pixelSize:28
            font.weight:Font.DemiBold
        }
    }

    Timer{
        id:hideTimer
        interval:toast.duration
        onTriggered:{
            toast.shown=false
        }
    }

    SequentialAnimation{
        id:dump
        NumberAnimation{
            target:toast
            property:"scale"
            to:1.09
            duration:100
        }
        NumberAnimation{
            target:toast
            property:"scale"
            to:1.0
            duration:150
        }

    }

}
