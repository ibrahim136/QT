import QtQuick
import QtQuick.Layouts
RowLayout{
    id:nowPlaying
    required property AudioPlayer player
    spacing:Theme.dp(15)
    Image{
        source: nowPlaying.player.audioImage ?
                    nowPlaying.player.audioImage :
                    Theme.icon("audio")
        Layout.preferredWidth:Theme.iconSize
        Layout.preferredHeight:Theme.iconSize
        sourceSize.width:Theme.iconSize
        sourceSize.height:Theme.iconSize

    }

    ColumnLayout
    {
        Layout.maximumWidth:nowPlaying.Window.width*0.5

        //Audio Title
        Text{
            Layout.fillWidth:true
            text: qsTr(nowPlaying.player.audioTitle)
            font.bold:true
            font.pixelSize:Theme.dp(20)
            wrapMode:Text.WordWrap
            color:Theme.textColor
        }

        //Audio Author
        Text{
            Layout.fillWidth:true
            text: qsTr(nowPlaying.player.audioAuthor)
            font.bold:true
            font.pixelSize:Theme.dp(18)
            wrapMode:Text.WordWrap
            color:Theme.textColor
        }

        //Audio Album
        Text{
            Layout.fillWidth:true
            text: qsTr(nowPlaying.player.audioAlbum)
            font.bold:true
            font.pixelSize:Theme.dp(18)
            wrapMode:Text.WordWrap
            color:Theme.textColor
            visible:!text===""
        }

        //Audio Genre
        Text{
            Layout.fillWidth:true
            text: qsTr(nowPlaying.player.audioType)
            font.bold:true
            wrapMode:Text.WordWrap
            font.pixelSize:Theme.dp(18)
            color:Theme.textColor
        }
    }
}
