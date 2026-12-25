pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
Rectangle {
    id:climate_card
    property bool seperate
    property bool fan
    property real target_temperature: 18
    property real now_temperature: 18
    readonly property real max_temp:28
    readonly property real min_temp:16
    property bool is_celsius: true
    property string upper_title
    property real prev_mode
    property bool turned_off:false
    property int humidity:45
    property int air_quality_aqi: 35
    property int selected_mode: 0
    readonly property string air_quality_text:
        air_quality_aqi <= 50  ? "Good" :
        air_quality_aqi <= 100 ? "Moderate" :
        air_quality_aqi <= 150 ? "Fair" :
        air_quality_aqi <= 200 ? "Unhealthy" :
        air_quality_aqi <= 300 ? "Very Bad" : "Hazardous"

    readonly property color air_quality_color:
        air_quality_aqi <= 50  ? Theme.airQualityGood :
        air_quality_aqi <= 100 ? Theme.airQualityModerate :
        air_quality_aqi <= 150 ? Theme.airQualitySensitive :
        air_quality_aqi <= 200 ? Theme.airQualityUnhealthy :
        air_quality_aqi <= 300 ? Theme.airQualityVeryBad : Theme.airQualityHazardous
    function mode_selected(index)
    {
        if (index == 1){
            prev_mode = selected_mode
            selected_mode=3
            turned_off=true
        }
        else if(turned_off && index!=1){
            turned_off=false
            selected_mode=prev_mode
        }
    }

    Layout.fillHeight: true
    Layout.fillWidth: true
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.gap*0.8
        spacing: Theme.gap*0.8
        Text {
            id:title
            text: climate_card.upper_title
            color: Theme.modeText
            font.pixelSize: Theme.gap*1.2
            font.weight:Font.DemiBold
            fontSizeMode: Text.Fit
        }

        Shape{
            id:gaugeShape
            Layout.preferredWidth:Math.min(parent.width,parent.height)*0.7
            Layout.preferredHeight:Layout.preferredWidth
            Layout.alignment:Qt.AlignHCenter
            preferredRendererType: Shape.CurveRenderer
            readonly property real boxSize: Layout.preferredWidth
            ShapePath{
                fillColor:"transparent"
                strokeWidth:Theme.gap*0.8
                capStyle:ShapePath.RoundCap
                strokeColor:Theme.gaugeclimateindicatorcolorInActive
                PathAngleArc{
                    centerX:gaugeShape.width/2
                    centerY:gaugeShape.height/2
                    radiusX:gaugeShape.boxSize/2
                    radiusY:gaugeShape.boxSize/2
                    startAngle:135
                    sweepAngle:270
                }
            }
            ShapePath{
                fillColor:"transparent"
                strokeWidth:Theme.gap*0.8
                capStyle:ShapePath.RoundCap
                strokeColor:(select_rec.x==cool.x ? Theme.hvacCoolColor : select_rec.x==heat.x ? Theme.hvacHeatColor
                                                                                               : select_rec.x==auto.x? Theme.hvacAutoColor : Theme.hvacOffColor)

                Behavior on strokeColor{
                    ColorAnimation{duration:200}
                }
                strokeGradient: ConicalGradient {
                    centerX: gaugeShape.width / 2
                    centerY: gaugeShape.height / 2
                    angle: -90
                    GradientStop {
                        position: 0.75
                        color: climate_card.selected_mode === 0 ? Theme.hvacCoolStrong: climate_card.selected_mode === 1 ? Theme.hvacHeatSoft
                                                                                                     : climate_card.selected_mode === 2 ? Theme.hvacAutoStrong : Theme.hvacOffStrong
                        Behavior on color { ColorAnimation { duration: 200 } }
                    }

                    GradientStop {
                        position: 0
                        color: climate_card.selected_mode === 0 ? Theme.hvacCoolSoft: climate_card.selected_mode === 1 ? Theme.hvacHeatStrong
                                                                                                   : climate_card.selected_mode === 2 ? Theme.hvacAutoSoft
                                                                                                                            : Theme.hvacOffSoft
                        Behavior on color { ColorAnimation { duration: 200 } }
                    }
                }
                PathAngleArc{
                    centerX:gaugeShape.width/2
                    centerY:gaugeShape.height/2
                    radiusX:gaugeShape.boxSize/2
                    radiusY:gaugeShape.boxSize/2
                    startAngle:135
                    sweepAngle:270 * ((climate_card.target_temperature-climate_card.min_temp)/(climate_card.max_temp-climate_card.min_temp))
                    Behavior on sweepAngle{
                        NumberAnimation{duration: 400}
                    }
                }

            }
            ColumnLayout{
                anchors.centerIn:parent
                spacing:0
                Text{
                    Layout.alignment:Qt.AlignHCenter
                    text:"Target"
                    font.pixelSize:gaugeShape.boxSize*0.08
                    color:Theme.textSecondary
                }
                Text{
                    Layout.alignment:Qt.AlignHCenter
                    text:climate_card.target_temperature.toFixed(1) + (climate_card.is_celsius? " ℃" : " ℉")
                    font.pixelSize:gaugeShape.boxSize*0.2
                    color:Theme.textPrimary
                }
                Text{
                    Layout.alignment:Qt.AlignHCenter
                    text:"Now " + climate_card.now_temperature.toFixed(1) + (climate_card.is_celsius? " ℃" : " ℉")
                    font.pixelSize:gaugeShape.boxSize*0.1
                    color:Theme.textSecondary
                    font.weight:Font.DemiBold
                }

            }


        }
        RowLayout{
            Layout.fillWidth:true
            Layout.leftMargin:0.2*parent.width
            Layout.rightMargin:Layout.leftMargin
            Layout.topMargin: -Theme.gap * 1.2
            Rectangle{
                id:minus_back
                Layout.preferredHeight:Theme.gap*1.8
                Layout.preferredWidth:Layout.preferredHeight
                radius:Theme.gap*0.2
                color:Theme.plus_minus_backgound_color
                Text{
                    id:minus_text
                    anchors.centerIn:parent
                    text:"-"
                    color:Theme.plus_minus_icon_color
                    font.pixelSize:minus_back.height*0.9
                }
                MouseArea{
                    anchors.fill:parent
                    onClicked:{
                        if(climate_card.target_temperature != climate_card.min_temp)
                        {
                            climate_card.target_temperature-=0.5
                        }
                    }
                }
            }
            Item{Layout.fillWidth:true}
            Rectangle{
                id:plus_back
                Layout.preferredHeight:Theme.gap*1.8
                Layout.preferredWidth:Layout.preferredHeight
                radius:Theme.gap*0.2
                color:Theme.plus_minus_backgound_color
                Text{
                    id:plus_text
                    anchors.centerIn:parent
                    text:"+"
                    color:Theme.plus_minus_icon_color
                    font.pixelSize:plus_back.height*0.9
                }
                MouseArea{
                    anchors.fill:parent
                    onClicked:{
                        if(climate_card.target_temperature != climate_card.max_temp)
                        {
                            climate_card.target_temperature+=0.5
                        }
                    }
                }
            }
        }
        Rectangle{
            id:_HVAC_BAR
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.gap*1.5
            radius:Theme.gap*0.5
            color:Theme.hvacBarBackground
            Rectangle{
                id:select_rec
                height:_HVAC_BAR.height
                width:_HVAC_BAR.width/4
                anchors.verticalCenter:parent.verticalCenter

                color: climate_card.selected_mode === 0 ? Theme.hvacCoolColor :
                                       climate_card.selected_mode === 1 ? Theme.hvacHeatColor :
                                       climate_card.selected_mode === 2 ? Theme.hvacAutoColor : Theme.hvacOffColor
                border.width:1
                border.color: climate_card.selected_mode === 0 ? Theme.hvacCoolBorderColor :
                            climate_card.selected_mode === 1 ? Theme.hvacHeatBorderColor :
                          climate_card.selected_mode === 2 ? Theme.hvacAutoBorderColor : Theme.hvacOffBorderColor
                radius:Theme.gap*0.4
                x: climate_card.selected_mode * width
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
                anchors.verticalCenter:parent.verticalCenter
                anchors.fill:parent
                spacing:0
                HVAC_state_text{
                    id:cool
                    text:"Cool"
                    mode_index: 0
                }
                HVAC_state_text{
                    id:heat
                    text:"Heat"
                    mode_index: 1
                }
                HVAC_state_text{
                    id:auto
                    text:"Auto"
                    mode_index: 2
                }
                HVAC_state_text{
                    id:off
                    text:"Off"
                    mode_index: 3
                }
            }
        }
        // add fan
        Item{Layout.fillHeight:climate_card.seperate}
        RowLayout {
            Layout.preferredHeight: Theme.gap * 0.05
            spacing:Theme.gap*2
            HVAC_specs{
                first_text:"Humidity"
                second_text:climate_card.humidity+"%"
            }
            HVAC_specs{
                first_text:"Air Quality"
                second_text:climate_card.air_quality_text
                second_color: climate_card.air_quality_color
            }
        }
    }
    component HVAC_state_text: Text {
        required property int mode_index
        property bool is_selected: climate_card.selected_mode === mode_index
        color: is_selected ? Theme.hvacStateSelectedText : Theme.hvacStateUnselectedText
        font.pixelSize: parent.parent.height * 0.5
        Layout.fillWidth: true
        Layout.preferredWidth: 1
        horizontalAlignment: Text.AlignHCenter
        Behavior on color{
            ColorAnimation{duration:100}
        }

        MouseArea{
            anchors.fill:parent
            onClicked:{
                climate_card.selected_mode = parent.mode_index
            }
        }
    }
    component HVAC_specs:Rectangle{
        id:hvac_specs
        Layout.fillWidth:true
        Layout.fillHeight:true
        Layout.preferredWidth:1
        color:Theme.hvacBarBackground
        property string first_text
        property string second_text
        property color second_color:Theme.textPrimary
        radius:Theme.gap*0.8
        ColumnLayout{
            anchors.fill:parent
            anchors.centerIn:parent
            anchors.margins:Theme.gap*0.5
            spacing:Math.min(hvac_specs.height,hvac_specs.width)*0.1
            Text{
                horizontalAlignment:Text.AlignHCenter
                Layout.preferredHeight:2
                Layout.fillHeight:true
                Layout.fillWidth:true
                color:Theme.textSecondary
                text:hvac_specs.first_text
                font.pixelSize: Math.min(hvac_specs.height,hvac_specs.width)*0.18
            }
            Text{
                horizontalAlignment:Text.AlignHCenter
                Layout.fillHeight:true
                Layout.fillWidth:true
                Layout.preferredHeight:4
                color:hvac_specs.second_color
                text:hvac_specs.second_text
                font.pixelSize: Math.min(hvac_specs.height,hvac_specs.width)*0.25
                font.weight:Font.DemiBold
            }
        }
    }

}

