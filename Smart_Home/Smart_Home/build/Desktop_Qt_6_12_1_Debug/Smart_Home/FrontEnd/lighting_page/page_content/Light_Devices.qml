pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
import Smart_Home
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

            id: mainLight1
            imgSrcOn:"qrc:/new/prefix4/living_room_active.svg"
            imgSrcOff:"qrc:/new/prefix4/living_room_inactive.svg"
            text:"Living Room"
            text_first_device:"Main Chandelier"
            text_second_device:"Floor Lamp"
            device1_index:LightController.LivingRoom

        }
        Card{

            id: mainLight2
            imgSrcOn:"qrc:/new/prefix4/kitchen_active.svg"
            imgSrcOff:"qrc:/new/prefix4/kitchen_inactive.svg"
            text:"Kitchen"
            text_first_device:"Ceiling Spots"
            text_second_device:"Under-Cabinet LED"
            device1_index:LightController.Kitchen

        }
        Card{

            id: mainLight3
            imgSrcOn:"qrc:/new/prefix4/outdoor_patio_active.svg"
            imgSrcOff:"qrc:/new/prefix4/outdoor_patio_inactive.svg"
            text:"Outdoor Patio"
            text_first_device:"Patio Pendant"
            text_second_device:"Garden Pathway"
            device1_index:LightController.OutdoorPatio

        }
        Card{

            id: mainLight4
            imgSrcOn:"qrc:/new/prefix4/master_bedroom_active.svg"
            imgSrcOff:"qrc:/new/prefix4/master_bedroom_inactive.svg"
            text:"Master Bedroom"
            text_first_device:"Main Light"
            text_second_device:"Beside Lamp"
            device1_index:LightController.MasterBedroom

        }
        Card{

            id: mainLight5
            imgSrcOn:"qrc:/new/prefix4/kids_bedroom_active.svg"
            imgSrcOff:"qrc:/new/prefix4/kids_bedroom_inactive.svg"
            text:"Kids Bedroom"
            text_first_device:"Ceiling Light"
            text_second_device:"Study Desk Lamp"
            device1_index:LightController.KidsBedroom

        }
        Card{

            id: mainLight6
            imgSrcOn:"qrc:/new/prefix4/bathroom_active.svg"
            imgSrcOff:"qrc:/new/prefix4/bathroom_inactive.svg"
            text:"Bathroom"
            text_first_device:"Ceiling Light"
            text_second_device:"Mirror Light"
            device1_index:LightController.Bathroom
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
        property int device1_index
        property int device2_index:device1_index+1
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
            anchors.bottomMargin: Theme.gap * 0.5
            spacing:Theme.gap*0.25
            anchors.fill: parent
            RowLayout{
                Layout.fillWidth: true
                Item{

                    Layout.preferredWidth: device_card.width*0.16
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
                        Behavior on opacity {
                            NumberAnimation { duration: 200 }
                        }

                    }
                }
                ColumnLayout{
                    Layout.fillHeight:true
                    spacing:0
                    Text{
                        id:primary_location
                        text: device_card.text
                        color: Theme.textPrimary
                        font.pixelSize: device_card.width*0.06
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
                            if (LightController.lights[device_card.device1_index].brightness ==0 && LightController.lights[device_card.device2_index].brightness ==0) {
                                LightController.lights[device_card.device1_index].brightness =20
                                LightController.lights[device_card.device2_index].brightness =20
                            }
                        } else {
                            LightController.lights[device_card.device1_index].brightness =0
                            LightController.lights[device_card.device2_index].brightness =0
                        }
                    }
                }
            }

            Rectangle{
                id:lightTempSettings
                property int selected_mode:0
                Layout.fillWidth:true
                Layout.preferredHeight: Theme.gap * 1.2
                radius:Theme.gap*2
                color:Theme.colorTempBarBg
                border.width:1
                border.color:Theme.colorTempBarBorder
                Rectangle{
                    width:row.width/3
                    height:row.height
                    radius:parent.radius
                    x:parent.selected_mode*row.width/3
                    color:lightTempSettings.selected_mode==0 ? Theme.colorTempWarmBg:
                                                               lightTempSettings.selected_mode==1 ? Theme.colorTempNeutralBg :
                                                                                                    Theme.colorTempCoolBg
                    border.color:lightTempSettings.selected_mode==0 ? Theme.colorTempWarmBorder:
                                                                      lightTempSettings.selected_mode==1 ? Theme.colorTempNeutralBorder :
                                                                                                           Theme.colorTempCoolBorder
                    border.width:1
                    Behavior on x{
                        NumberAnimation{duration:200}
                    }
                    Behavior on color{
                        ColorAnimation{duration:200}
                    }
                    Behavior on border.color{
                        ColorAnimation{duration:200}
                    }
                }

                RowLayout{
                    id:row
                    anchors.fill:parent
                    spacing:0
                    Text{
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        font.pixelSize:Theme.gap*0.9
                        text:"Warm"
                        color:lightTempSettings.selected_mode==0 ? Theme.colorTempWarmText:Theme.colorTempInactiveText
                        MouseArea{
                            anchors.fill:parent
                            onClicked:{
                                lightTempSettings.selected_mode=0
                            }
                        }
                        Behavior on color{
                            ColorAnimation{duration:200}
                        }
                    }
                    Text{
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        font.pixelSize:Theme.gap*0.9
                        text:"Neutral"
                        color:lightTempSettings.selected_mode==1 ? Theme.colorTempNeutralText:Theme.colorTempInactiveText
                        MouseArea{
                            anchors.fill:parent
                            onClicked:{
                                lightTempSettings.selected_mode=1
                            }
                        }
                        Behavior on color{
                            ColorAnimation{duration:200}
                        }
                    }
                    Text{
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.fillWidth:true
                        Layout.preferredWidth:1
                        fontSizeMode:Text.Fit
                        font.pixelSize:Theme.gap*0.9
                        text:"Cool"
                        color:lightTempSettings.selected_mode==2 ? Theme.colorTempCoolText:Theme.colorTempInactiveText
                        Behavior on color{
                            ColorAnimation{duration:200}
                        }
                        MouseArea{
                            anchors.fill:parent
                            onClicked:{
                                lightTempSettings.selected_mode=2
                            }
                        }
                    }
                }
            }

            Item { Layout.fillHeight: true }
            Device_specs{
                id:device1
                text_device:device_card.text_first_device
                device_index:device_card.device1_index
            }

            Device_specs{
                id:device2
                text_device:device_card.text_second_device
                device_index:device_card.device2_index

            }
        }
    }
    component Device_specs:ColumnLayout{
        id:device_specs
        property string text_device
        property alias value: light_slider.value
        Layout.fillWidth: true
        property int device_index
        RowLayout{



            spacing:0

            Text{
                id:light_name
                Layout.margins:0
                text: device_specs.text_device
                color: Theme.textPrimary
                font.pixelSize: device_specs.width*0.05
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
                text: LightController.lights[device_specs.device_index].brightness +"%"
                color: Theme.textSecondary
                font.pixelSize: device_specs.width*0.05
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
            Layout.preferredHeight: Theme.gap * 0.9
            handle.width: Theme.gap * 0.75
            handle.height: handle.width
            Layout.minimumHeight: 0
            padding: 0
            from:0
            to:100
            enabled:true
            value:LightController.lights[device_specs.device_index].brightness
            Material.accent: value!==0 ? Theme.accentPrimary : Theme.sliderOffColor
            onMoved:{
                LightController.lights[device_specs.device_index].brightness = value
            }
            Behavior on value{
                NumberAnimation{duration:400}
            }
        }

    }

}

