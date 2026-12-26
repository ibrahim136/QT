import QtQuick
import QtQuick.Layouts

RowLayout {
    id:audioSources
    signal openFolder()
    spacing:Theme.dp(15)
    IconButton{

        source:Theme.icon("folder")
        onClicked:{
            audioSources.openFolder();
        }
    }
    IconButton{

        source:Theme.icon("radio")
        onClicked:{

        }
    }
    IconButton{

        source:Theme.icon("podcast")
        onClicked:{

        }
    }

}
