import QtQuick
import QtQuick.Layouts

RowLayout
{
    id:transport
    required property AudioPlayer player
    spacing:Theme.dp(15)
    //Playing+Pausing
    IconButton{
        source:Theme.icon(transport.player.playing? "paused" : "play")
        onClicked:{
            transport.player.playpause();
        }
    }
    IconButton{
        source:Theme.icon("stop")
        onClicked:{
            transport.player.stop();
        }
    }
}
