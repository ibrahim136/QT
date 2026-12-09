import QtQuick
import QtQuick.Layouts
import "../left_bar"
import "../home_page"

RowLayout {
    anchors.fill: parent
    anchors.rightMargin: 20
    spacing: 20
    Left_Bar {
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
    }
    Home_Page{

    }

}

