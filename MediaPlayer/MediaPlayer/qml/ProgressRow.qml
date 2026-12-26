import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material

RowLayout{
    id:progressRow
    required property AudioPlayer player
    readonly property real shownPosition: seekSlider.pressed? seekSlider.value: player.position
    Text{
        //elapsed time
        text:progressRow.player.formattime(progressRow.shownPosition)
        font.pixelSize:Theme.dp(15)
        color:Theme.textColor
    }
    Slider{
        id:seekSlider
        Material.accent:Theme.accentColor

        Layout.fillWidth:true
        from:0
        to:progressRow.player.duration
        Binding on value{
            when:!seekSlider.pressed
            value:progressRow.player.position
            restoreMode:Binding.RestoreNone
        }
        onPressedChanged:{
            if (!pressed)
            {
                progressRow.player.position=value

            }
        }

        onMoved:{
            if (!pressed)
            {
                progressRow.player.position=value

            }
        }
    }
    Text{
        //remaining time
        text:progressRow.player.formattime(progressRow.player.duration-progressRow.shownPosition)
        font.pixelSize:Theme.dp(15)
        color:Theme.textColor
    }
}
