import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Dialogs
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

        //============APP Title================
        Text{
            text: qsTr("Media Player")
            font.bold:true
            font.pixelSize:Theme.dp(30)
            color:Theme.textColor
            Layout.alignment:Qt.AlignHCenter
            Layout.topMargin:Theme.dp(5)


        }
        //============Audio Meta Data================
        NowPlaying{
            player:media_player
            Layout.alignment:Qt.AlignHCenter

        }
        //============Audio Silder================
        //elapsed time + slider + remaining time
        ProgressRow{
            player:media_player
            Layout.alignment:Qt.AlignHCenter
            Layout.leftMargin:Theme.dp(20)
            Layout.rightMargin:Theme.dp(20)
        }
        //============PlayBack controls + volume/muting controls================

        ControlBar{
            player:media_player
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.buttonSize
            Layout.leftMargin:Theme.dp(20)
            Layout.rightMargin:Theme.dp(20)
            onOpenFolder:{
                folderDialog.open();
            }
        }


    }
    FolderDialog{
        id:folderDialog
        onAccepted:{


            media_player.local.loadFolder(selectedFolder);
        }
    }



}
