pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
Rectangle {
    id: living_room_card
    Layout.fillHeight: true
    Layout.fillWidth: true
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder

    function applyMode(modeIndex) {
        var devicesList = [mainLight, tv, fan, speaker]
        var modesConfig = [
                    [ [true, 40],  [false, 0], [true, 30],  [false, 0]  ],
                    [ [false, 0],  [false, 0], [false, 0],  [false, 0]  ],
                    [ [true, 15],  [true, 0],  [true, 20],  [true, 75]  ],
                    [ [true, 90],  [false, 0], [true, 50],  [false, 0]  ]
                ]

        var currentConfig = modesConfig[modeIndex]
        if (!currentConfig) return
        var i=0
        for (; i < devicesList.length; i++) {
            devicesList[i].setDeviceState(currentConfig[i][0], currentConfig[i][1])
        }
    }
    GridLayout {
        id: devices
        anchors.fill: parent
        anchors.margins: Theme.gap * 0.75
        columns: 3
        columnSpacing: Theme.gap * 0.6
        rowSpacing: Theme.gap * 0.6
        property color rec_color: "#1B2C44"
        property color rec_border_color: "#263B59"


        Card{

            id: mainLight
            imgSrcOn:"qrc:/new/prefix2/lightbulb.svg"
            imgSrcOff:"qrc:/new/prefix2/lightbulb_white.svg"
            text:"Main Light"
            text_first_device:"Main Chandelier"
            text_second_device:"Floor Lamp"

        }
        Card{
            id: tv
            imgSrcOn:"qrc:/new/prefix2/smart_tv.svg"
            imgSrcOff:"qrc:/new/prefix2/smart_tv_white.svg"
            text:"TV"

        }
        Card{
            id: fan
            imgSrcOn:"qrc:/new/prefix1/fan_yellow.svg"
            imgSrcOff:"qrc:/new/prefix1/fan_white.svg"
            text:"Fan"

        }
        Card{
            id: speaker
            imgSrcOn:"qrc:/new/prefix2/speaker_yellow.svg"
            imgSrcOff:"qrc:/new/prefix2/speaker_white.svg"
            text:"Speaker"

        }
        Card{
            id: speaker1
            imgSrcOn:"qrc:/new/prefix2/speaker_yellow.svg"
            imgSrcOff:"qrc:/new/prefix2/speaker_white.svg"
            text:"Speaker"

        }
        Card{
            id: speaker2
            imgSrcOn:"qrc:/new/prefix2/speaker_yellow.svg"
            imgSrcOff:"qrc:/new/prefix2/speaker_white.svg"
            text:"Speaker"

        }

    }
    // CAAAAAAAAAARD
    component Card:Rectangle {
        id:device_card
        Layout.fillHeight: true
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        radius: Theme.gap * 0.8
        property url imgSrcOn
        property url imgSrcOff
        property string text
        property string text_first_device
        property string text_second_device
        //property bool is_slider
        function setDeviceState(on, val) {
            _switch.checked = on
            light_slider.value = val
        }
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

            anchors.margins: Theme.gap * 0.35
            spacing:Theme.gap*0.5
            anchors.fill: parent
            RowLayout{
                Layout.fillWidth: true
                Item{

                    Layout.preferredWidth: device_card.width*0.2
                    Layout.preferredHeight: Layout.preferredWidth
                    Image{
                        id:imgSrcOnID
                        anchors.fill: parent
                        source: device_card.imgSrcOff
                        visible:!imgSrcOffID.opacity
                        fillMode: Image.PreserveAspectFit
                        sourceSize.width:parent.width
                        sourceSize.height:parent.height

                    }
                    Image {
                        id: imgSrcOffID
                        anchors.fill: parent
                        source: device_card.imgSrcOn
                        fillMode: Image.PreserveAspectFit
                        opacity: _switch.checked ? 1.0 : 0.0
                        sourceSize.width:parent.width
                        sourceSize.height:parent.height


                    }
                }
                ColumnLayout{
                    Layout.fillHeight:true
                    spacing:0
                    Text{
                        id:primary_location
                        text: device_card.text
                        color: Theme.textPrimary
                        font.pixelSize: device_card.width*0.08
                        verticalAlignment: Text.AlignTop
                        fontSizeMode: Text.Fit
                    }
                    Text{
                        text: "2 Devices"
                        color: Theme.textSecondary
                        font.pixelSize: primary_location.height*0.6
                        verticalAlignment: Text.AlignTop
                        fontSizeMode: Text.Fit
                    }
                }
                Item{Layout.fillWidth: true}
                Switch{
                    id:_switch
                    padding:0
                    checked: device1.value > 0 || device2.value > 0
                    indicator: Rectangle {
                        implicitWidth: device_card.width*0.17
                        implicitHeight: implicitWidth/2
                        x: _switch.leftPadding
                        y: parent.height / 2 - height / 2
                        radius: height/2
                        color: _switch.checked ? Theme.sidebarButtonActiveBorder : Theme.switchThumb
                        border.color: _switch.checked ? Theme.accentPrimary : Theme.switchThumbPressed
                        Behavior on color{
                            ColorAnimation{duration:400}
                        }
                        Rectangle {
                            x: _switch.checked ? parent.width - width : 0
                            width: parent.height
                            height: parent.height
                            radius: height/2
                            color: _switch.down ? Theme.switchThumbPressed : Theme.switchThumb
                            border.color: _switch.checked ? (_switch.down ? Theme.switchThumbBorderOnPressed : Theme.switchThumbBorderOn) : Theme.switchThumbBorderOff
                            Behavior on x{
                                NumberAnimation{duration:400}
                            }
                        }
                    }




                    onToggled: {
                        if (checked) {
                            if (device1.value == 0 && device2.value == 0) {
                                device1.value = 20
                                device2.value = 20
                            }
                        } else {
                            device1.value = 0
                            device2.value = 0
                        }
                    }
                }
            }

            Rectangle{
                Layout.fillWidth:true
                Layout.preferredHeight:row.height
                RowLayout{
                    id:row
                    anchors.fill:parent
                    anchors.verticalCenter:parent.verticalCenter
                    anchors.leftMargin:Theme.gap*0.5
                    anchors.rightMargin:anchors.leftMargin

                    Text{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        text:"Warm"
                    }
                    Text{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        text:"Warm"
                    }
                    Text{
                        Layout.fillHeight:true
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        text:"Warm"
                    }
                }
            }

            Item { Layout.fillHeight: true }
            Device_specs{
                id:device1
            }

            Device_specs{
                id:device2

            }
        }
    }
    component Device_specs:ColumnLayout{
        id:device_specs
        property string text_device
        property alias value: light_slider.value
        Layout.fillWidth: true
        RowLayout{



            spacing:0

            Text{
                id:light_name
                Layout.margins:0
                text: device_specs.text_device
                color: Theme.textPrimary
                font.pixelSize: device_specs.width*0.07
                verticalAlignment: Text.AlignTop
                fontSizeMode: Text.Fit
                font.bold:true
                Behavior on opacity{
                    NumberAnimation{duration:200}
                }
            }
            Item { Layout.fillWidth: true }
            Text{
                id:light_percentage
                Layout.margins:0
                text: "0%"
                color: Theme.textSecondary
                font.pixelSize: device_specs.width*0.07
                verticalAlignment: Text.AlignTop
                fontSizeMode: Text.Fit
                Behavior on opacity{
                    NumberAnimation{duration:200}
                }
            }
        }

        Slider{
            id:light_slider
            Layout.fillWidth:true
            Layout.preferredHeight: Theme.gap * 1.2
            handle.width: Theme.gap * 0.75
            handle.height: handle.width
            Layout.minimumHeight: 0
            padding: 0
            from:0
            to:100
            enabled:true
            Material.accent: value!==0 ? Theme.accentPrimary : Theme.sliderOffColor
            onValueChanged:{
                light_percentage.text = Math.round(value) + "%"
            }
            Behavior on value{
                NumberAnimation{duration:400}
            }
        }

    }

}

