import QtQuick
import QtQuick.Layouts

Window {
    id: main_window
    height: 600
    width: 1080
    minimumWidth: 550
    minimumHeight: 450
    // maximumWidth: 800
    // maximumHeight: 600
    visible: true
    Binding{
        target:Theme
        property:"window_height"
        value:main_window.height

    }

    color: Theme.backgound_color
    title: "appIVI (" + width + " x " + height + ")"
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.margins_number
        spacing: Theme.spacing_number
        Upper_Bar{

        }
        Middle_Bar{

        }
        Lower_Bar{

        }



    }
}
