import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material

RowLayout {
    id:volumeControl
    required property AudioPlayer player
    spacing:Theme.dp(10)
    IconButton{
        size:Theme.muteIconSize
        source:Theme.icon(volumeControl.player.muted || volumeControl.player.volume ===0?
                              "mute":"unmute")
        onClicked:{
            volumeControl.player.muted= !volumeControl.player.muted
        }
    }
    Slider{
        Layout.fillWidth:true
        Material.accent:Theme.accentColor
        from:0
        to:1
        value: volumeControl.player.volume
        onMoved:{
            volumeControl.player.volume=value
        }
    }
    Text{
        Layout.preferredWidth:Theme.dp(40)
        font.pixelSize:Theme.dp(15)
        color:Theme.textColor
        text:Math.round(volumeControl.player.volume*100) + " %"
    }
}
