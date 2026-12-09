import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
Rectangle {
    Layout.fillHeight: true
    Layout.fillWidth: true
    //Layout.preferredWidth: 1
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder
    ColumnLayout {
        Layout.fillHeight: true
        Layout.fillWidth: true
        anchors.fill: parent
        anchors.margins: Theme.gap * 0.75
        spacing: Theme.gap * 0.75
        RowLayout {
            Layout.fillWidth: true
            Text {
                verticalAlignment: Text.AlignVCenter
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap*0.8
                text: "Living Room"
                color: Theme.textPrimary
            }
            Item {
                Layout.fillWidth: true
            }
            Text {
                verticalAlignment: Text.AlignBottom
                fontSizeMode: Text.Fit
                font.pixelSize: 15
                text: "4 devices"
                color: "#7B8898"
            }
        }
        GridLayout {
            id: devices
            columns: 2
            Layout.fillWidth: true
            Layout.fillHeight: true
            //Layout.preferredHeight: 10
            columnSpacing: 15*0.75
            rowSpacing: 15*0.75
            property color rec_color: "#1B2C44"
            property color rec_border_color: "#263B59"
            Card_with_percentage{
                imgSrcOn:"qrc:/new/prefix2/lightbulb.svg"
                imgSrcOff:"qrc:/new/prefix2/lightbulb_white.svg"
                text:"Main Light"

            }

            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                radius: 15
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
                border.width: 1
                border.color: parent.rec_border_color
                ColumnLayout{
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    anchors.fill: parent
                    RowLayout{
                        Layout.margins: 20*0.25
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
                            id:_TV_

                            indicator: Rectangle {
                                implicitWidth: 40
                                implicitHeight: implicitWidth/2
                                x: _TV_.leftPadding
                                y: parent.height / 2 - height / 2
                                radius: 13
                                color: _TV_.checked ? "#38BDF8" : "#ffffff"
                                border.color: _TV_.checked ? "#38BDF8" : "#cccccc"

                                Rectangle {
                                    x: _TV_.checked ? parent.width - width : 0
                                    width: parent.implicitHeight
                                    height: parent.implicitHeight
                                    radius: 13
                                    color: _TV_.down ? "#cccccc" : "#ffffff"
                                    border.color: _TV_.checked ? (_TV_.down ? "#17a81a" : "#21be2b") : "#999999"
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
                        Layout.margins: 20*0.25
                        spacing:0
                        Text{
                            text: "Smart TV"
                            color: "#E2E8F0"
                            font.pixelSize: 16
                            verticalAlignment: Text.AlignTop
                            fontSizeMode: Text.Fit
                        }
                        Text{
                            id:_TV_state
                            Layout.margins:0
                            text: "Off"
                            color: "#7B8898"
                            font.pixelSize: 12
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
                radius: 15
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
                border.width: 1
                border.color: parent.rec_border_color
            }
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                radius: 15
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
                border.width: 1
                border.color: parent.rec_border_color
            }
        }
    }
    component Card_with_percentage:Rectangle {
        id:card_with_percentage
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: Theme.gap * 0.8
        property url imgSrcOn
        property url imgSrcOff
        property string text
        gradient : Gradient {
            orientation: Gradient.Vertical
            GradientStop {
                position: 0.0
                color: Theme.deviceCardStart
            }
            GradientStop {
                position: 1.0
                color: Theme.deviceCardEnd
            }
        }
        border.width: 1
        border.color: Theme.deviceCardBorder


        ColumnLayout{
            Layout.fillHeight: true
            Layout.fillWidth: true
            anchors.margins: Theme.gap * 0.2
            anchors.fill: parent
            RowLayout{
                Layout.fillWidth: true
                //Layout.margins: Theme.gap * 0.2
                Item{

                    Layout.preferredWidth: Theme.gap*1.7
                    Layout.preferredHeight: Theme.gap*1.7
                    Image{
                        id:white_bulb
                        anchors.fill: parent
                        source: card_with_percentage.imgSrcOff
                        fillMode: Image.PreserveAspectFit
                    }
                    Image {
                        id: yellow_bulb
                        anchors.fill: parent
                        source: card_with_percentage.imgSrcOn
                        fillMode: Image.PreserveAspectFit
                        opacity: _switch.checked ? 1.0 : 0.0

                        Behavior on opacity {
                            NumberAnimation { duration: 400 }
                        }
                    }
                }
                Item{Layout.fillWidth: true}
                Switch{
                    id:_switch

                    indicator: Rectangle {
                        implicitWidth: 40
                        implicitHeight: implicitWidth/2
                        x: _switch.leftPadding
                        y: parent.height / 2 - height / 2
                        radius: 13
                        color: _switch.checked ? Theme.sidebarButtonActiveBorder : Theme.switchThumb
                        border.color: _switch.checked ? Theme.accentPrimary : Theme.switchThumbPressed

                        Behavior on color{
                            ColorAnimation{duration:400}
                        }
                        Rectangle {
                            x: _switch.checked ? parent.width - width : 0
                            width: parent.implicitHeight
                            height: parent.implicitHeight
                            radius: 13
                            color: _switch.down ? Theme.switchThumbPressed : Theme.switchThumb
                            border.color: _switch.checked ? (_switch.down ? Theme.switchThumbBorderOnPressed : Theme.switchThumbBorderOn) : Theme.switchThumbBorderOff
                            Behavior on x{
                                NumberAnimation{duration:400}
                            }
                        }
                    }




                    onCheckedChanged:{
                        if(checked){
                            yellow_bulb.opacity=1
                            light_slider.value=20
                            light_slider.enabled=true
                        }
                        else{
                            yellow_bulb.opacity=0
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
                Layout.margins: 20*0.25
                spacing:0
                Text{
                    text: card_with_percentage.text
                    color: "#E2E8F0"
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignTop
                    fontSizeMode: Text.Fit
                }
                Text{
                    id:light_percentage
                    Layout.margins:0
                    text: "0%"
                    color: "#7B8898"
                    font.pixelSize: 12
                    verticalAlignment: Text.AlignTop
                    fontSizeMode: Text.Fit
                }
            }
            Slider{
                id:light_slider
                Layout.fillWidth:true
                Layout.margins:20
                Material.accent:"#38BDF8"
                from:0
                to:100
                value:0
                enabled:false
                onValueChanged:{
                    if (value===0){
                        _switch.checked = false
                    }
                    light_percentage.text=Math.round(value)+"%"


                }
                Behavior on value{
                    NumberAnimation{duration:400}
                }
            }

            Item {
                Layout.fillHeight: true
                Layout.fillWidth: true
            }
        }
    }

}

