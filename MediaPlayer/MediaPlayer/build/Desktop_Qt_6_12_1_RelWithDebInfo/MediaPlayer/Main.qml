import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 800
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("MediaPlayer")
    color:Theme.backgroundColor

    AudioPlayer{
        id:media_player
    }

    Binding{
        target:Theme
        property: "scaleFactor"
        value:Math.min(window.width/800,window.height/480)
    }

    // ----------Main Layout ---------

    ColumnLayout{
        anchors.fill:parent
        anchors.margins:Theme.dp(10)
        Text{
            text: qsTr("Media Player")
            font.bold:true
            font.pixelSize:Theme.dp(30)
            color:Theme.textColor
            Layout.alignment:Qt.AlignHCenter
            Layout.topMargin:Theme.dp(5)


        }
        NowPlaying{
            player:media_player
            Layout.alignment:Qt.AlignHCenter

        }
        ProgressRow{
            player:media_player
            Layout.alignment:Qt.AlignHCenter
            Layout.leftMargin:Theme.dp(20)
            Layout.rightMargin:Theme.dp(20)
        }
        TransportControls{
            player:media_player
            Layout.alignment:Qt.AlignHCenter

        }

    }



}
