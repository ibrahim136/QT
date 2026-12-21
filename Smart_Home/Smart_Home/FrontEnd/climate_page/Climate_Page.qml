import QtQuick
import QtQuick.Layouts
ColumnLayout {
    id: right_area
    Layout.fillHeight: true
    Layout.fillWidth: true
    spacing: Theme.gap
    Header_Area_Climate{
    }

    Climate_Mode{

    }
    Climate_Devices{

    }
    Footer_Area_Climate{

    }

    //Item{Layout.fillHeight:true}


}
