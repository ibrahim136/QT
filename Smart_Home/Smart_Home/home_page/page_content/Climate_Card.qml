import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
Rectangle {
    id:climate_card
    property real temperature: 18
    readonly property real max_temp:28
    readonly property real min_temp:16
    Layout.fillHeight: true
    Layout.fillWidth: true
    Layout.preferredWidth: 1
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.gap*0.8
        spacing: Theme.gap*0.2
        Text {
            text: "Climate"
            color: Theme.modeText
            font.pixelSize: Theme.gap*1.2
            font.weight:Font.DemiBold
            verticalAlignment: Text.AlignBottom
            fontSizeMode: Text.Fit
        }

        Shape{
            id:gaugeShape
            Layout.fillWidth:true
            Layout.fillHeight:true
            preferredRendererType: Shape.CurveRenderer
            ShapePath{
                fillColor:"transparent"
                strokeWidth:Theme.gap*0.5
                capStyle:ShapePath.RoundCap
                strokeColor:Theme.gaugeclimateindicatorcolorInActive
                PathAngleArc{
                    centerX:gaugeShape.width/2
                    centerY:gaugeShape.height/2
                    radiusX:Math.min(gaugeShape.width/2,gaugeShape.height/2)*0.8
                    radiusY:radiusX
                    startAngle:135
                    sweepAngle:270
                }
            }
            ShapePath{
                fillColor:"transparent"
                strokeWidth:Theme.gap*0.5
                capStyle:ShapePath.RoundCap
                strokeColor:Theme.gaugeclimateindicatorcolorActive
                PathAngleArc{
                    centerX:gaugeShape.width/2
                    centerY:gaugeShape.height/2
                    radiusX:Math.min(gaugeShape.width/2,gaugeShape.height/2)*0.8
                    radiusY:radiusX
                    startAngle:135
                    sweepAngle:270 * ((climate_card.temperature-climate_card.min_temp)/(climate_card.max_temp-climate_card.min_temp))
                    Behavior on sweepAngle{
                        NumberAnimation{duration: 400}
                    }
                }

            }

        }
        RowLayout{
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.gap*0.6
            Item{
                id:plus_button
                Rectangle{

                }

                Text{

                }
            }
        }

    }
}

