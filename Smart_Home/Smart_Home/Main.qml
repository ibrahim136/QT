import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.Material

Window {
    id: main
    width: 1080
    height: 720
    minimumWidth: 820
    minimumHeight: 540
    visible: true
    color: "#0B131E"
    property real scaleFactor: Math.min(width / 1080, height / 720)

    property int radius: Math.round(15 * scaleFactor)
    property int margin_no: Math.round(20 * scaleFactor)
    property int spacing_no: Math.round(15 * scaleFactor)
    property color right_area_text_color: "#E2E8F0"
    property color right_area_small_text_color: "#7B8898"
    RowLayout {
        anchors.fill: parent
        anchors.rightMargin: main.margin_no
        spacing: main.margin_no
        Rectangle {
            id: left_area
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 1.25
            color: "#0D1623"
        }
        ColumnLayout {
            id: right_area
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 5
            spacing: main.spacing_no
            Layout.bottomMargin: main.margin_no
            Layout.topMargin: main.margin_no
            property color rec_color: "#122031"
            property color rec_border_color: "#263449"
            property int rec_border_width: 1
            RowLayout {
                id: header_area
                Layout.fillHeight: true
                Layout.preferredHeight: 4
                Layout.fillWidth: true
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 2
                    ColumnLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Text {

                            text: "Good evening, Ibrahim"
                            fontSizeMode: Text.Fit
                            font.pixelSize: Math.max(12, Math.round(26 * main.scaleFactor))
                            color: main.right_area_text_color
                        }
                        Text {
                            id: date_text
                            text: Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
                            fontSizeMode: Text.Fit
                            font.pixelSize: Math.max(9, Math.round(14 * main.scaleFactor))
                            color: main.right_area_small_text_color
                        }
                        Timer {
                            interval: 1000 * 60
                            running: true
                            repeat: true
                            onTriggered: date_text.text = Qt.formatDateTime(new Date(), "dddd, d MMMM · h:mm ap")
                        }
                    }
                }
                Item {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                }
                RowLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 10
                    spacing: main.spacing_no
                    Image {
                        Layout.preferredWidth: Math.max(24, Math.round(50 * main.scaleFactor))
                        Layout.preferredHeight: Math.max(24, Math.round(50 * main.scaleFactor))
                        source: "qrc:/new/prefix1/weather.svg"
                        fillMode: Image.PreserveAspectFit
                    }
                    ColumnLayout {
                        Text {
                            id: weather_text
                            text: "21 ℃"
                            fontSizeMode: Text.Fit
                            font.pixelSize: Math.max(10, Math.round(14 * main.scaleFactor))
                            color: main.right_area_small_text_color
                        }
                        Text {

                            text: "Alexandria"
                            fontSizeMode: Text.Fit
                            font.pixelSize: Math.max(11, Math.round(20 * main.scaleFactor))
                            color: main.right_area_text_color
                        }
                    }
                }
            }
            GridLayout {
                id: status_row
                Layout.fillHeight: true
                Layout.preferredHeight: 5
                Layout.fillWidth: true
                columnSpacing: main.spacing_no
                property color rec_selected_border_color: "#6D4CC2"
                property color rec_selected_start_pos: "#56389E"
                property color rec_selected_end_pos: "#2F1F63"
                property int selected_index: 0
                property var status_nos: [status_1, status_2, status_3, status_4]
                property double status_text_size: Math.max(11, Math.round(20 * main.scaleFactor))
                property double status_image_size: Math.max(24, Math.round(24 * main.scaleFactor))
                function updateSelection(newIndex) {
                    selected_index = newIndex;
                    var i = 0;
                    var isSelected = false;
                    for (; i < status_nos.length; i++) {
                        isSelected = (i === selected_index);
                        status_nos[i].border.color = isSelected ? rec_selected_border_color : right_area.rec_border_color;
                        status_nos[i].gradient.stops[0].color = isSelected ? rec_selected_start_pos : right_area.rec_color;
                        status_nos[i].gradient.stops[1].color = isSelected ? rec_selected_end_pos : right_area.rec_color;
                    }
                }

                Rectangle {
                    id: status_1
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius

                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop {
                            position: 0.0
                            color: status_row.rec_selected_start_pos
                        }
                        GradientStop {
                            position: 1.0
                            color: status_row.rec_selected_end_pos
                        }
                    }
                    border.width: right_area.rec_border_width
                    border.color: status_row.rec_selected_border_color
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: main.margin_no * 0.5
                        anchors.centerIn: parent
                        Image {
                            Layout.preferredWidth: status_row.status_image_size
                            Layout.preferredHeight: status_row.status_image_size
                            source: "qrc:/new/prefix1/morning.svg"
                            fillMode: Image.PreserveAspectFit
                        }
                        Text {
                            text: "Morning"
                            fontSizeMode: Text.Fit
                            font.pixelSize: status_row.status_text_size
                            color: main.right_area_text_color
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            status_row.updateSelection(0);
                            bulb_switch.checked=true;
                            light_slider.value=10;
                            _TV_switch.checked=false;
                        }
                    }
                }
                Rectangle {
                    id: status_2
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop {
                            position: 0.0
                            color: right_area.rec_color
                        }
                        GradientStop {
                            position: 1.0
                            color: right_area.rec_color
                        }
                    }
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: main.margin_no * 0.5
                        anchors.centerIn: parent
                        Image {
                            Layout.preferredWidth: status_row.status_image_size
                            Layout.preferredHeight: status_row.status_image_size
                            source: "qrc:/new/prefix1/away.svg"
                            fillMode: Image.PreserveAspectFit
                        }
                        Text {
                            text: "Away"
                            fontSizeMode: Text.Fit
                            font.pixelSize: status_row.status_text_size
                            color: main.right_area_text_color
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            status_row.updateSelection(1);
                            light_slider.value=0;
                            _TV_switch.checked=false;
                        }
                    }
                }
                Rectangle {
                    id: status_3
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop {
                            position: 0.0
                            color: right_area.rec_color
                        }
                        GradientStop {
                            position: 1.0
                            color: right_area.rec_color
                        }
                    }
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: main.margin_no * 0.5
                        anchors.centerIn: parent
                        Image {
                            Layout.preferredWidth: status_row.status_image_size
                            Layout.preferredHeight: status_row.status_image_size
                            source: "qrc:/new/prefix1/movie.svg"
                            fillMode: Image.PreserveAspectFit
                        }
                        Text {
                            text: "Movie"
                            fontSizeMode: Text.Fit
                            font.pixelSize: status_row.status_text_size
                            color: main.right_area_text_color
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            status_row.updateSelection(2);
                            bulb_switch.checked=true;
                            light_slider.value=20;
                            _TV_switch.checked=true;
                        }
                    }
                }
                Rectangle {
                    id: status_4
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    radius: main.radius
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop {
                            position: 0.0
                            color: right_area.rec_color
                        }
                        GradientStop {
                            position: 1.0
                            color: right_area.rec_color
                        }
                    }
                    border.width: right_area.rec_border_width
                    border.color: right_area.rec_border_color
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: main.margin_no * 0.5
                        anchors.centerIn: parent
                        Image {
                            Layout.preferredWidth: status_row.status_image_size
                            Layout.preferredHeight: status_row.status_image_size
                            source: "qrc:/new/prefix1/night.svg"
                            fillMode: Image.PreserveAspectFit
                        }
                        Text {
                            text: "Night"
                            fontSizeMode: Text.Fit
                            font.pixelSize: status_row.status_text_size
                            color: main.right_area_text_color

                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            status_row.updateSelection(3);
                            bulb_switch.checked=true;
                            light_slider.value=40;
                            _TV_switch.checked=false;
                        }
                    }
                }
            }
            RowLayout {
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.fillWidth: true
                spacing: main.spacing_no
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 6
                    spacing: main.spacing_no
                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredHeight: 6
                        ColumnLayout {
                            Rectangle {
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 1
                                radius: main.radius
                                color: right_area.rec_color
                                border.width: right_area.rec_border_width
                                border.color: right_area.rec_border_color
                                ColumnLayout {
                                    Layout.fillHeight: true
                                    Layout.fillWidth: true
                                    anchors.fill: parent
                                    anchors.margins: main.margin_no
                                    spacing: main.spacing_no
                                    RowLayout {
                                        Layout.fillHeight: true
                                        Layout.preferredHeight: 1
                                        Layout.fillWidth: true
                                        Text {
                                            verticalAlignment: Text.AlignVCenter
                                            fontSizeMode: Text.Fit
                                            font.pixelSize: Math.max(16, Math.round(20 * main.scaleFactor))
                                            text: "Living Room"
                                            color: main.right_area_text_color
                                        }
                                        Item {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                        }
                                        Text {
                                            verticalAlignment: Text.AlignBottom
                                            fontSizeMode: Text.Fit
                                            font.pixelSize: 15
                                            text: "4 devices"
                                            color: main.right_area_small_text_color
                                        }
                                    }
                                    GridLayout {
                                        id: devices
                                        columns: 2
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        Layout.preferredHeight: 10
                                        columnSpacing: main.spacing_no*0.75
                                        rowSpacing: main.spacing_no*0.75
                                        property color rec_color: "#1B2C44"
                                        property color rec_border_color: "#263B59"
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            gradient: Gradient {
                                                    orientation: Gradient.Vertical
                                                    GradientStop {
                                                        position: 0.0
                                                        color: "#1E324B"
                                                    }
                                                    GradientStop {
                                                        position: 1.0
                                                        color: "#17263B"
                                                    }
                                                }
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                            ColumnLayout{
                                                Layout.fillHeight: true
                                                Layout.fillWidth: true
                                                anchors.fill: parent
                                                RowLayout{
                                                    Layout.margins: main.margin_no*0.25
                                                    Layout.fillHeight: true
                                                    Layout.preferredHeight:1
                                                    Layout.fillWidth: true
                                                    Image{
                                                        id:bulb

                                                        Layout.preferredWidth: 25
                                                        Layout.preferredHeight: 25
                                                        source: "qrc:/new/prefix2/lightbulb_white.svg"
                                                        fillMode: Image.PreserveAspectFit
                                                    }
                                                    Item{Layout.fillWidth: true}
                                                    Switch{
                                                        id:bulb_switch

                                                        indicator: Rectangle {
                                                            implicitWidth: 40
                                                            implicitHeight: implicitWidth/2
                                                            x: bulb_switch.leftPadding
                                                            y: parent.height / 2 - height / 2
                                                            radius: 13
                                                            color: bulb_switch.checked ? "#38BDF8" : "#ffffff"
                                                            border.color: bulb_switch.checked ? "#38BDF8" : "#cccccc"

                                                            Rectangle {
                                                                x: bulb_switch.checked ? parent.width - width : 0
                                                                width: parent.implicitHeight
                                                                height: parent.implicitHeight
                                                                radius: 13
                                                                color: bulb_switch.down ? "#cccccc" : "#ffffff"
                                                                border.color: bulb_switch.checked ? (bulb_switch.down ? "#17a81a" : "#21be2b") : "#999999"
                                                            }
                                                        }




                                                        onCheckedChanged:{
                                                            if(checked){
                                                                bulb.source="qrc:/new/prefix2/lightbulb.svg"
                                                                light_slider.value=20
                                                                light_slider.enabled=true
                                                            }
                                                            else{
                                                                bulb.source="qrc:/new/prefix2/lightbulb_white.svg"
                                                                light_slider.value=0
                                                                light_slider.enabled=false
                                                            }
                                                        }
                                                    }
                                                }
                                                ColumnLayout{
                                                    Layout.fillHeight: true
                                                    Layout.fillWidth: true
                                                    Layout.preferredHeight:1
                                                    Layout.margins: main.margin_no*0.25
                                                    spacing:0
                                                    Text{
                                                        text: "Main Light"
                                                        color: main.right_area_text_color
                                                        font.pixelSize: Math.max(16, Math.round(16 * main.scaleFactor))
                                                        verticalAlignment: Text.AlignTop
                                                        fontSizeMode: Text.Fit
                                                    }
                                                    Text{
                                                        id:light_percentage
                                                        Layout.margins:0
                                                        text: "0%"
                                                        color: main.right_area_small_text_color
                                                        font.pixelSize: Math.max(12, Math.round(12 * main.scaleFactor))
                                                        verticalAlignment: Text.AlignTop
                                                        fontSizeMode: Text.Fit
                                                    }
                                                }
                                                Slider{
                                                    id:light_slider
                                                    Material.accent:"#38BDF8"
                                                    from:0
                                                    to:100
                                                    value:0
                                                    enabled:false
                                                    onValueChanged:{
                                                        if (value===0){
                                                            bulb_switch.checked = false
                                                        }
                                                        light_percentage.text=Math.round(value)+"%"


                                                    }
                                                }

                                                Item {
                                                    Layout.fillHeight: true
                                                    Layout.fillWidth: true
                                                }
                                            }
                                        }
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            gradient: Gradient {
                                                    orientation: Gradient.Vertical
                                                    GradientStop {
                                                        position: 0.0
                                                        color: "#1E324B"
                                                    }
                                                    GradientStop {
                                                        position: 1.0
                                                        color: "#17263B"
                                                    }
                                                }
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                            ColumnLayout{
                                                Layout.fillHeight: true
                                                Layout.fillWidth: true
                                                anchors.fill: parent
                                                RowLayout{
                                                    Layout.margins: main.margin_no*0.25
                                                    Layout.fillHeight: true
                                                    Layout.preferredHeight:1
                                                    Layout.fillWidth: true
                                                    Image{
                                                        id:_TV

                                                        Layout.preferredWidth: 25
                                                        Layout.preferredHeight: 25
                                                        source: "qrc:/new/prefix2/smart_tv_white.svg"
                                                        fillMode: Image.PreserveAspectFit
                                                    }
                                                    Item{Layout.fillWidth: true}
                                                    Switch{
                                                        id:_TV_switch

                                                        indicator: Rectangle {
                                                            implicitWidth: 40
                                                            implicitHeight: implicitWidth/2
                                                            x: _TV_switch.leftPadding
                                                            y: parent.height / 2 - height / 2
                                                            radius: 13
                                                            color: _TV_switch.checked ? "#38BDF8" : "#ffffff"
                                                            border.color: _TV_switch.checked ? "#38BDF8" : "#cccccc"

                                                            Rectangle {
                                                                x: _TV_switch.checked ? parent.width - width : 0
                                                                width: parent.implicitHeight
                                                                height: parent.implicitHeight
                                                                radius: 13
                                                                color: _TV_switch.down ? "#cccccc" : "#ffffff"
                                                                border.color: _TV_switch.checked ? (_TV_switch.down ? "#17a81a" : "#21be2b") : "#999999"
                                                            }
                                                        }




                                                        onCheckedChanged:{
                                                            if(checked){
                                                                _TV.source="qrc:/new/prefix2/smart_tv.svg"
                                                                _TV_state.text="On"

                                                            }
                                                            else{
                                                                _TV.source="qrc:/new/prefix2/smart_tv_white.svg"
                                                                _TV_state.text="Off"

                                                            }
                                                        }
                                                    }
                                                }
                                                ColumnLayout{
                                                    Layout.fillHeight: true
                                                    Layout.fillWidth: true
                                                    Layout.preferredHeight:1
                                                    Layout.margins: main.margin_no*0.25
                                                    spacing:0
                                                    Text{
                                                        text: "Smart TV"
                                                        color: main.right_area_text_color
                                                        font.pixelSize: Math.max(16, Math.round(16 * main.scaleFactor))
                                                        verticalAlignment: Text.AlignTop
                                                        fontSizeMode: Text.Fit
                                                    }
                                                    Text{
                                                        id:_TV_state
                                                        Layout.margins:0
                                                        text: "Off"
                                                        color: main.right_area_small_text_color
                                                        font.pixelSize: Math.max(12, Math.round(12 * main.scaleFactor))
                                                        verticalAlignment: Text.AlignTop
                                                        fontSizeMode: Text.Fit
                                                    }
                                                }


                                                Item {
                                                    Layout.fillHeight: true
                                                    Layout.fillWidth: true
                                                }
                                            }
                                        }

                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            gradient: Gradient {
                                                    orientation: Gradient.Vertical
                                                    GradientStop {
                                                        position: 0.0
                                                        color: "#1E324B"
                                                    }
                                                    GradientStop {
                                                        position: 1.0
                                                        color: "#17263B"
                                                    }
                                                }
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                        Rectangle {
                                            Layout.fillHeight: true
                                            Layout.fillWidth: true
                                            Layout.preferredWidth: 1
                                            radius: main.radius
                                            gradient: Gradient {
                                                    orientation: Gradient.Vertical
                                                    GradientStop {
                                                        position: 0.0
                                                        color: "#1E324B"
                                                    }
                                                    GradientStop {
                                                        position: 1.0
                                                        color: "#17263B"
                                                    }
                                                }
                                            border.width: right_area.rec_border_width
                                            border.color: parent.rec_border_color
                                        }
                                    }
                                }
                            }
                        }
                    }
                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredHeight: 4
                        spacing: main.spacing_no
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                        }
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                        }
                    }
                }
                ColumnLayout {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.preferredWidth: 4

                    RowLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true

                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            radius: main.radius
                            color: right_area.rec_color
                            border.width: right_area.rec_border_width
                            border.color: right_area.rec_border_color
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: main.margin_no
                                spacing: main.spacing_no
                                Text {
                                    text: "Climate"
                                    color: main.right_area_text_color
                                    font.pixelSize: Math.max(16, Math.round(20 * main.scaleFactor))
                                    verticalAlignment: Text.AlignBottom
                                    fontSizeMode: Text.Fit
                                }

                                Item{
                                    Layout.fillHeight:true
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
