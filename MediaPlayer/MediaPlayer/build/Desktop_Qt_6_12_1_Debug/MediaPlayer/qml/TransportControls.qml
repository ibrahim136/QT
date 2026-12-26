import QtQuick
import QtQuick.Layouts

RowLayout
{
    id:transport
    required property AudioPlayer player
    spacing:Theme.dp(15)
    IconButton{
        source:Theme.icon("prev")
        enabled:transport.player.canGoPrev
        onClicked:{
            transport.player.prev();
        }
    }

    //Playing+Pausing
    IconButton{
        source:Theme.icon(transport.player.playing? "pause" : "play")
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
    IconButton{
        source:Theme.icon("next")
        enabled:transport.player.canGoNext
        onClicked:{
            transport.player.next();
        }
    }
}
