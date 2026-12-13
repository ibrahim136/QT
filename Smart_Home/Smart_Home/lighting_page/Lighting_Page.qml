import QtQuick
import QtQuick.Layouts
ColumnLayout {
    id: right_area
    Layout.fillHeight: true
    Layout.fillWidth: true
    spacing: Theme.gap
    Light_Mode{
        Layout.topMargin: Theme.gap * 2
        Layout.fillWidth: true
        Layout.fillHeight: false
        Layout.preferredHeight: Theme.gap * 3.2
    }
    Item{Layout.fillHeight:true}


}
