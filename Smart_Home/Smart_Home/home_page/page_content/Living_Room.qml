import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
Rectangle {
    id: living_room_card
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
                font.pixelSize: Theme.gap *1.2
                font.weight:Font.DemiBold
                text: "Living Room"
                color: Theme.textPrimary
            }
            Item {
                Layout.fillWidth: true
            }
            Text {
                verticalAlignment: Text.AlignBottom
                fontSizeMode: Text.Fit
                font.pixelSize: Theme.gap * 0.85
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
            columnSpacing: Theme.gap * 0.6
            rowSpacing: Theme.gap * 0.6
            property color rec_color: "#1B2C44"
            property color rec_border_color: "#263B59"


            Card{

                id: mainLight
                imgSrcOn:"qrc:/new/prefix2/lightbulb.svg"
                imgSrcOff:"qrc:/new/prefix2/lightbulb_white.svg"
                text:"Main Light"
                is_slider:true;
                is_rotate_on:false;

            }
            Card{
                id: tv
                imgSrcOn:"qrc:/new/prefix2/smart_tv.svg"
                imgSrcOff:"qrc:/new/prefix2/smart_tv_white.svg"
                text:"TV"
                is_slider:false;
                is_rotate_on:false;

            }
            Card{
                id: fan
                imgSrcOn:"qrc:/new/prefix1/fan_yellow.svg"
                imgSrcOff:"qrc:/new/prefix1/fan_white.svg"
                text:"Fan"
                is_slider:true;
                is_rotate_on:true;

            }
            Card{
                id: speaker
                imgSrcOn:"qrc:/new/prefix2/speaker_yellow.svg"
                imgSrcOff:"qrc:/new/prefix2/speaker_white.svg"
                text:"Speaker"
                is_slider:true;
                is_rotate_on:false;

            }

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
        property bool is_slider
        property bool is_rotate_on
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
            spacing:0
            anchors.fill: parent
            RowLayout{
                Layout.fillWidth: true
                Item{

                    Layout.preferredWidth: Theme.gap*1.5
                    Layout.preferredHeight: Theme.gap*1.5
                    Image{
                        id:imgSrcOnID
                        anchors.fill: parent
                        source: device_card.imgSrcOff
                        visible:(device_card.is_rotate_on && !imgSrcOffID.opacity) || (!device_card.is_rotate_on)
                        fillMode: Image.PreserveAspectFit
                    }
                    Image {
                        id: imgSrcOffID
                        anchors.fill: parent
                        source: device_card.imgSrcOn
                        fillMode: Image.PreserveAspectFit
                        opacity: _switch.checked ? 1.0 : 0.0
                        FrameAnimation {
                            running: device_card.is_rotate_on && _switch.checked
                            onTriggered: {
                                var speed = 90 + (light_slider.value * 4)
                                imgSrcOffID.rotation = (imgSrcOffID.rotation + speed * frameTime) % 360
                            }
                            onRunningChanged: {
                                if (!running) {
                                    imgSrcOffID.rotation = 0
                                }
                            }
                        }

                        Behavior on opacity {
                            enabled:!device_card.is_rotate_on
                            NumberAnimation { duration: 400 }
                        }
                    }
                }
                Item{Layout.fillWidth: true}
                Switch{
                    id:_switch
                    Layout.preferredWidth: Theme.gap * 2.2
                    Layout.preferredHeight: Theme.gap * 1.1
                    padding:0
                    indicator: Rectangle {
                        implicitWidth: Theme.gap * 2.2
                        implicitHeight: Theme.gap * 1.1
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




                    onCheckedChanged:{
                        if(checked){
                            light_slider.value=20
                            light_slider.enabled=true
                        }
                        else{
                            light_slider.value=0
                            light_slider.enabled=false
                        }
                    }
                }
            }
            ColumnLayout{

                Layout.fillWidth: true


                spacing:0
                Text{
                    text: device_card.text
                    color: Theme.textPrimary
                    font.pixelSize: Theme.gap *0.9
                    verticalAlignment: Text.AlignTop
                    fontSizeMode: Text.Fit
                }
                Text{
                    id:light_percentage
                    Layout.margins:0
                    property string stateText:"Off"
                    text: device_card.is_slider ? "0%" :"Off"
                    color: Theme.textSecondary
                    font.pixelSize: Theme.gap *0.7
                    verticalAlignment: Text.AlignTop
                    fontSizeMode: Text.Fit
                    Behavior on opacity{
                        NumberAnimation{duration:200}
                    }
                    onStateTextChanged:{
                        if (text !== stateText && ! device_card.is_slider)
                            opacity = 0
                        else{
                            text = stateText
                        }
                    }
                    onOpacityChanged: {
                        if (opacity === 0 && text !== stateText) {
                            text = stateText
                            opacity = 1
                        }
                    }

                }
            }
            Item { Layout.fillHeight: true }
            Slider{
                id:light_slider
                visible:device_card.is_slider
                Layout.fillWidth:true
                Layout.preferredHeight: Theme.gap * 1.2
                Layout.minimumHeight: 0
                padding: 0
                Material.accent:Theme.accentPrimary
                from:0
                to:100
                value:0
                enabled:false
                onValueChanged:{
                    if (value===0){
                        _switch.checked = false
                        if (!device_card.is_slider){
                            light_percentage.stateText= "Off";
                        }
                        else{
                            light_percentage.stateText=Math.round(value)+"%";
                        }

                    }
                    else{
                        if (!device_card.is_slider){
                            light_percentage.stateText= "On";
                        }
                        else{
                            light_percentage.stateText=Math.round(value)+"%";
                        }
                    }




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

