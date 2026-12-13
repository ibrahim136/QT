import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
pragma ComponentBehavior: Bound
Rectangle {
    id:climate_card
    property real target_temperature: 18
    property real now_temperature: 18
    readonly property real max_temp:28
    readonly property real min_temp:16
    property bool is_celsius: true
    property real prev_x
    property bool turned_off:false
    property int humidity:45
    property int air_quality_aqi: 35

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
            prev_x = select_rec.x
            select_rec.x=off.x
            turned_off=true
        }
        else if(turned_off && index!=1){
            turned_off=false
            select_rec.x=prev_x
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
            text: "Climate"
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
                        color: select_rec.x == cool.x ? Theme.hvacCoolStrong: select_rec.x == heat.x ? Theme.hvacHeatSoft
                                                                                                     : select_rec.x == auto.x ? Theme.hvacAutoStrong : Theme.hvacOffStrong
                        Behavior on color { ColorAnimation { duration: 200 } }
                    }

                    GradientStop {
                        position: 0
                        color: select_rec.x == cool.x ? Theme.hvacCoolSoft: select_rec.x == heat.x ? Theme.hvacHeatStrong
                                                                                                   : select_rec.x == auto.x ? Theme.hvacAutoSoft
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
                color:(x==cool.x ? Theme.hvacCoolColor : x==heat.x ? Theme.hvacHeatColor
                                                                   : x==auto.x? Theme.hvacAutoColor : Theme.hvacOffColor)
                border.width:1
                border.color:(x==cool.x ? Theme.hvacCoolBorderColor : x==heat.x ? Theme.hvacHeatBorderColor
                                                                                : x==auto.x? Theme.hvacAutoBorderColor : Theme.hvacOffBorderColor)
                radius:Theme.gap*0.4
                x:_HVAC_BAR.x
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
                }
                HVAC_state_text{
                    id:heat
                    text:"Heat"

                }
                HVAC_state_text{
                    id:auto
                    text:"Auto"
                }
                HVAC_state_text{
                    id:off
                    text:"Off"
                }
            }
        }

        Item{Layout.fillHeight:true}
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
        property bool is_selected: select_rec.x == x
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
                select_rec.x=parent.x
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

