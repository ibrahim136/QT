import QtQuick
import QtQuick.Layouts
pragma ComponentBehavior: Bound
Rectangle {
    id:energy_card
    property var energy_list: [4.8, 3.5, 6.2, 8.9, 6.8, 11.4, 14.2]
    Layout.fillHeight: true
    Layout.fillWidth: true
    radius: Theme.gap * 0.75
    color: Theme.cardBackground
    border.width: 1
    border.color: Theme.cardBorder
    property int selected_index:6
    property var days_list: {
        const dayMs = 24 * 60 * 60 * 1000
        let arr = []
        for (let i = 6; i >= 0; i--) {
            arr.push(Qt.formatDate(new Date(Date.now() - i * dayMs), "ddd"))
        }
        return arr
    }
    ColumnLayout{
        anchors.margins:Theme.gap*0.6
        anchors.fill:parent
        spacing:0
        Text{
            color:Theme.textPrimary
            font.pixelSize:Theme.gap*1.2
            text:"Energy"
        }
        RowLayout{
            Layout.fillWidth:true
            Text{
                id:energy_Number
                color:Theme.textPrimary
                font.pixelSize:Theme.gap*1.5
                text:energy_card.energy_list[energy_card.selected_index]
                font.weight:Font.DemiBold
                Layout.alignment: Qt.AlignBaseline
            }
            Text{
                color:Theme.textSecondary
                font.pixelSize:Theme.gap*0.75

                text: energy_card.selected_index === 6
                      ? "kWh today"
                      : "kWh (" + energy_card.days_list[energy_card.selected_index] + ")"
                Layout.alignment:Qt.AlignBaseline
            }
        }
        RowLayout{
            Layout.fillWidth:true
            Layout.fillHeight:true
            Repeater{
                model:energy_card.energy_list.length
                delegate:Rectangle{
                    id: bar_item
                    required property int index
                    Layout.fillWidth:true
                    Layout.preferredWidth:1
                    Layout.preferredHeight: energy_card.height*0.55 *(energy_card.energy_list[index]/Math.max(...energy_card.energy_list))
                    Layout.alignment:Qt.AlignBottom
                    radius: Theme.gap * 0.25
                    color: energy_card.selected_index === index ? Theme.hvacCoolColor : Theme.hvacBarBackground
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            energy_card.selected_index=bar_item.index
                        }
                    }
                    Behavior on color{
                        ColorAnimation{duration:200}
                    }
                }
            }

        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.gap * 0.4

            Repeater {
                model: energy_card.days_list.length
                delegate: Text {
                    required property int index
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: Theme.gap * 0.65
                    Layout.minimumWidth: 0
                    fontSizeMode: Text.Fit
                    minimumPixelSize: 1
                    text: energy_card.days_list[index]
                    color: energy_card.selected_index === index ? Theme.hvacCoolColor : Theme.textSecondary
                }
            }
        }


    }
}
