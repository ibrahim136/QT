pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
// Home Screen: TopStatusBar+ Map/Media/HVAC Cards + bottomNavigation bar
// Home screen receive the itemClicked Signal then fires popup with the clickinh message

Rectangle{
    id:home
    width:1600
    height:900
    color:Theme.homeBackgroundColor

    // App State
    property bool playing:true
    property var eqLevels: [2,3,4,5,3,2,5,4,2,3,2,1]

    Timer{
        interval:200
        repeat:true
        running:home.playing
        onTriggered:{
            home.eqLevels=home.eqLevels.map(()=>1+(Math.floor(Math.random()*5)))
        }
    }



    //GenericHandler
    function notify(message)
    {
        console.log("[IVI] "+message)
    }
    component Icon:Image{
        property real size:28
        width:size
        height:size
        sourceSize.width:size
        sourceSize.height:size
        fillMode:Image.PreserveAspectFit
    }

    //Round Button with an icon or text
    component CircleButton:Rectangle{
        id:circle_btn
        property url iconSrc
        property string label
        property real size: 75
        property real iconSize: size * 0.42
        property bool highlighted:false
        signal clicked
        implicitWidth: size
        implicitHeight: size
        radius:width/2
        color:circle_btn_tap.pressed?Theme.circleBtnpressedColor :highlighted ?
                                          Theme.circleBtnhighlitedColor:Theme.circleBtnunpressedColor
        border.color:highlighted? Theme.circleBtnBorderhighlitedColor : Theme.circleBtnBorderunhighlitedColor
        Icon{
            anchors.centerIn: parent
            size: circle_btn.iconSize
            source: circle_btn.iconSrc
            visible: circle_btn.iconSrc.toString() !== ""
        }
        Text{
            anchors.centerIn: parent
            text: circle_btn.label
            color: Theme.topStatusBarTextColor
            font.pixelSize: Math.max(12, circle_btn.size * 0.32)
            font.weight: Font.Medium
            visible: circle_btn.label !== ""
        }

        TapHandler{
            id:circle_btn_tap
            gesturePolicy:TapHandler.ReleaseWithinBounds
            onTapped:{
                circle_btn.clicked()
            }
        }
    }

    component Card:Rectangle{
        id:card
        property string title
        property url iconSrc
        default property alias content:body.data
        signal headerClicked()
        radius:25
        border.color:Theme.cardBorderColor
        border.width:2
        gradient:Gradient{
            GradientStop{
                position:0.0
                color:Theme.cardBackgroundColor1
            }
            GradientStop{
                position:1.0
                color:Theme.cardBackgroundColor2
            }
        }
        //Header
        Item{
            id:header
            anchors{
                left:parent.left
                right:parent.right
                top:parent.top
            }
            height: Math.max(52, card.height * 0.18)
            //pressed highlight for the header
            Rectangle{
                anchors.fill:parent
                anchors.margins:2
                topRightRadius:card.radius
                topLeftRadius:card.radius
                color:Theme.cardHeaderBackgroundColor
                opacity:headerTap.pressed?0.06:0.0
            }
            TapHandler{
                id:headerTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:card.headerClicked()
            }
            RowLayout{
                anchors.fill:parent
                anchors.leftMargin:20
                anchors.rightMargin:20
                spacing:12
                Icon{
                    source:card.iconSrc
                    size:32
                    Layout.preferredWidth: size
                    Layout.preferredHeight: size
                }
                Text{
                    text:card.title
                    color:Theme.topStatusBarTextColor
                    font.pixelSize:28
                    font.weight:Font.Medium
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                }
                Icon{
                    source:"icons/chevron_right_off.svg"
                    size:32
                    Layout.preferredWidth: size
                    Layout.preferredHeight: size
                }

            }
            Rectangle{
                anchors{
                    left:parent.left
                    right:parent.right
                    bottom:parent.bottom
                }
                height:2
                color:Theme.cardBorderColor
            }
        }

        //Body
        Item{
            id:body
            anchors{
                left:parent.left
                right:parent.right
                top:header.bottom
                bottom:parent.bottom
            }
        }
    }

    //HomeScreen Layout
    ColumnLayout{
        anchors.fill:parent
        anchors.margins:20
        spacing:25
        //1. TopStatusBar
        TopStatusBar{
            Layout.fillWidth:true
            Layout.preferredHeight:55
            onItemClicked:(message)=>home.notify(message)
        }

        //2.content cards
        RowLayout{
            Layout.fillWidth:true
            Layout.fillHeight:true
            spacing:25
            //2.1. Map
            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:7
                title:"Map"
                iconSrc:"icons/map_pin_off.svg"
                onHeaderClicked:home.notify("Map Card Opened")
                Item{
                    id:mapArea
                    anchors.fill:parent
                    anchors.margins:2
                    TapHandler{
                        gesturePolicy:TapHandler.ReleaseWithinBounds
                        onTapped:{
                            home.notify("Map Tapped")
                        }
                    }
                    Image{
                        id:mapImage
                        source:"images/map_background.png"
                        anchors.fill:parent
                        fillMode: Image.PreserveAspectCrop
                        visible:false
                    }
                    //mask
                    Item{
                        id:mapMask
                        anchors.fill:parent
                        visible:false
                        layer.enabled:true
                        Rectangle{
                            y:-20
                            width:parent.width
                            height:parent.height+20
                            radius:20
                        }
                    }
                    MultiEffect{
                        anchors.fill:parent
                        source:mapImage
                        maskEnabled:true
                        maskSource:mapMask
                        maskThresholdMin:0.5
                        maskSpreadAtMin:1.0

                    }
                    Icon{
                        size:40
                        x: parent.width * 0.503 - size / 2
                        y: parent.height * 0.63 - size / 2
                        source:"images/map_arrow.png"

                    }

                }
                Column{
                    property real btnSize: Math.min(75, Math.max(36, mapArea.height * 0.22))
                    anchors{
                        left:parent.left
                        leftMargin: Math.max(10, mapArea.width * 0.05)
                        bottomMargin: Math.max(10, mapArea.height * 0.06)
                        bottom:parent.bottom
                    }
                    spacing: Math.max(8, btnSize * 0.2)
                    CircleButton{
                        size: parent.btnSize
                        label:"3D"
                        onClicked:home.notify("Map: 3D View")
                    }
                    CircleButton{
                        size: parent.btnSize
                        iconSrc:"icons/plus_off.svg"
                        onClicked:home.notify("Map: Zoom In")
                    }
                    CircleButton{
                        size: parent.btnSize
                        iconSrc:"icons/minus_off.svg"
                        onClicked:home.notify("Map: Zoom Out")
                    }
                }
            }

            //2.2. Media/Radio
            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:6
                title:"Radio"
                iconSrc:"icons/radio_off.svg"
                onHeaderClicked:home.notify("Radio Card Opened")
                ColumnLayout{
                    id:radioBody
                    anchors.fill:parent
                    anchors.margins:12
                    spacing:0
                    Item { Layout.fillHeight: true }
                    Row{
                        Layout.alignment:Qt.AlignHCenter
                        spacing:15
                        TapHandler{
                            gesturePolicy:TapHandler.ReleaseWithinBounds
                            onTapped:{
                                home.notify("Station 95.5 FM")
                            }
                        }
                        Text{
                            id:freq
                            text:qsTr("95.4")
                            color:"white"
                            font.pixelSize: Math.max(24, radioBody.width * 0.25)
                            font.weight:Font.Bold
                        }
                        Text{
                            anchors.baseline:freq.baseline
                            text:qsTr("FM")
                            color:"white"
                            font.pixelSize: Math.max(14, radioBody.width * 0.11)
                            font.weight:Font.DemiBold
                        }

                    }
                    Text{
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignHCenter
                        text: "Favorite Radio Station"
                        color: Theme.topStatusBarTextColor
                        font.pixelSize: 28
                        minimumPixelSize: 12
                        fontSizeMode: Text.Fit
                    }
                    Item { Layout.fillHeight: true }
                    //Audio Equailzer
                    Row{
                        id:audioEq
                        Layout.alignment:Qt.AlignHCenter
                        Layout.preferredHeight:5*11
                        Layout.fillWidth: true
                        spacing:8
                        Repeater{
                            model:home.eqLevels.length
                            delegate:Column{
                                id:eqColumn
                                required property int index
                                anchors.bottom:parent.bottom
                                spacing:5
                                Repeater{
                                    model:home.eqLevels[eqColumn.index]
                                    delegate:Rectangle{
                                        required property int index
                                        width: Math.max(4, (audioEq.width - 11 * audioEq.spacing) / 12)
                                        height:8
                                        color: index==0 ? Theme.cardTopRecEqLevelColor : Theme.cardRecEqLevelColor

                                    }
                                }
                            }

                        }
                    }
                    Item { Layout.fillHeight: true }

                    //Transport Controls
                    Row {
                        id: transportRow
                        Layout.alignment: Qt.AlignHCenter
                        spacing: Math.max(10, radioBody.width * 0.08)

                        property real sideSize: Math.min(75, Math.max(40, radioBody.width * 0.24))
                        property real centerSize: Math.min(100, Math.max(52, radioBody.width * 0.32))
                        CircleButton {
                            size: transportRow.sideSize
                            anchors.verticalCenter: parent.verticalCenter
                            iconSrc: "icons/previous_off.svg"
                            onClicked: home.notify("Radio: Previous station")
                        }
                        CircleButton {
                            size: transportRow.centerSize
                            anchors.verticalCenter: parent.verticalCenter
                            iconSrc: home.playing ? "icons/pause_off.svg" : "icons/play_off.svg"
                            onClicked: {
                                home.notify(home.playing ? "Radio: Paused" : "Radio: Playing")
                                home.playing = !home.playing
                            }
                        }
                        CircleButton {
                            size: transportRow.sideSize
                            anchors.verticalCenter: parent.verticalCenter
                            iconSrc: "icons/next_off.svg"
                            onClicked: home.notify("Radio: Next station")
                        }
                    }
                    Item { Layout.fillHeight: true }
                }
            }

            //2.3. HVAC Card
            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:6
                title:"HVAC"
                iconSrc:"icons/hvac_snowflake_off.svg"
                onHeaderClicked:home.notify("HVAC Card Opened")
            }
        }

    }
}