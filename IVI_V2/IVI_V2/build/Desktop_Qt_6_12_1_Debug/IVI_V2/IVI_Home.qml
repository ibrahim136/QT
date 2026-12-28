import QtQuick
import QtQuick.Layouts

// Home Screen: TopStatusBar+ Map/Media/HVAC Cards + bottomNavigation bar
// Home screen receive the itemClicked Signal then fires popup with the clickinh message

Rectangle{
    id:home
    width:1600
    height:900
    color:Theme.homeBackgroundColor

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
        property real iconSize: 32
        property bool highlighted:false

        implicitWidth: 75
        implicitHeight:75
        radius:width/2
        color:circle_btn_tap.pressed?Theme.circleBtnpressedColor :highlighted ?
                                          Theme.circleBtnhighlitedColor:Theme.circleBtnunpressedColor
        border.color:highlighted? Theme.circleBtnBorderhighlitedColor : Theme.circleBtnBorderunhighlitedColor
        TapHandler{
            id:circle_btn_tap
            gesturePolicy:TapHandler.ReleaseWithinBounds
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
            height:95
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
                    leftMargin:24
                    rightMargin:24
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
            Layout.preferredHeight:85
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