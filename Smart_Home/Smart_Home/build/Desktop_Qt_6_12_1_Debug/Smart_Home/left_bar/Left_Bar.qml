    import QtQuick
    import QtQuick.Layouts

    Rectangle {
        id:left_bar
        color: Theme.sidebarBackground

        property int currentIndex: 0
        property int next_y
        onCurrentIndexChanged: {
            var items = [home, lighting, climate, security, energy, settings]
            if (items[currentIndex]) {
                items[currentIndex].icon_click()
            }
        }
        NumberAnimation {
            id:rec_animation
            target: outter_rec
            property: "y"
            duration: 200
            from : outter_rec.y
            to : left_bar.next_y
        }
        Rectangle {
            id: outter_rec
            x:home.x + Theme.gap * 0.1
            y:home.y + Theme.gap*0.7
            width: left_bar.width - (x * 2)
            height:home.height
            color:Theme.sidebarButtonActiveBorder
            radius:Theme.gap*0.3
            Rectangle{
                id: inner_rec
                x: outter_rec.x + Theme.gap*0.2
                width:parent.width-x
                height:parent.height
                radius: outter_rec.radius
                border.width: 1
                border.color: Theme.sidebarButtonActiveBorder
                gradient:Gradient{
                    orientation:Gradient.Horizontal
                    GradientStop{position:0 ; color:Theme.sidebarButtonActiveStart}
                    GradientStop{position:1 ; color:Theme.sidebarButtonActiveEnd}
                }
            }

        }
        Rectangle {
            id: sidebar_border
            width: 1
            color: Theme.sidebarBorder
            anchors {
                top: parent.top
                bottom: parent.bottom
                right: parent.right
            }
        }
        ColumnLayout {
            anchors.topMargin:Theme.gap*0.7
            anchors.leftMargin:Theme.gap*1.1
            anchors.fill:parent
            Icon_Text {

                size: Theme.gap*1.1
                image_Text_Spacing: Theme.gap*0.8
                imgSrc: "qrc:/new/prefix3/smart_home_logo.svg"
                text: "Smart Home"
                isActive:false
                clickable:false

            }
            Item{Layout.preferredHeight:Theme.gap*0.7}
            Icon_Text {
                id:home
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/home.svg"
                text: "Home"
                isActive: left_bar.currentIndex === 0
                onIcon_click: {
                    left_bar.currentIndex = 0
                    left_bar.next_y = y+ Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Icon_Text {
                id:lighting
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/lighting.svg"
                text: "Lighting"
                isActive: left_bar.currentIndex === 1
                onIcon_click: {
                    left_bar.currentIndex = 1
                    left_bar.next_y = y + Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Icon_Text {
                id:climate
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/climate.svg"
                text: "Climate"
                isActive: left_bar.currentIndex === 2
                onIcon_click: {
                    left_bar.currentIndex = 2
                    left_bar.next_y = y + Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Icon_Text {
                id: security
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/security.svg"
                text: "Security"
                isActive: left_bar.currentIndex === 3
                onIcon_click: {
                    left_bar.currentIndex = 3
                    left_bar.next_y = y + Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Icon_Text {
                id: energy
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/energy.svg"
                text: "Energy"
                isActive: left_bar.currentIndex === 4
                onIcon_click: {
                    left_bar.currentIndex = 4
                    left_bar.next_y = y + Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Icon_Text {
                id : settings
                size: Theme.gap
                image_Text_Spacing: Theme.gap * 0.7
                imgSrc: "qrc:/new/prefix3/settings.svg"
                text: "Settings"
                isActive: left_bar.currentIndex === 5
                onIcon_click: {
                    left_bar.currentIndex = 5
                    left_bar.next_y = y + Theme.gap*0.7
                    rec_animation.running = true
                }
            }

            Item {
                Layout.fillHeight: true
            }


        }
        component Icon_Text:Item{
            id: icon_text
            property bool clickable: true
            property real size
            property real image_Text_Spacing
            property url imgSrc
            property string text
            signal icon_click()
            property bool isActive
            Layout.fillWidth: true
            Layout.preferredHeight: icon_text.size * 2.2

            RowLayout {
                anchors.fill: parent
                spacing: icon_text.image_Text_Spacing
                anchors.margins:Theme.gap*0.1
                Image {
                    Layout.preferredHeight: icon_text.size*1.25
                    Layout.preferredWidth: icon_text.size*1.25
                    fillMode:Image.PreserveAspectFit
                    source: icon_text.imgSrc
                    Layout.alignment: Qt.AlignVCenter
                }
                Text {
                    fontSizeMode: Text.HorizontalFit
                    minimumPixelSize: 8
                    Layout.fillWidth: true
                    text: icon_text.text
                    font.pixelSize: icon_text.size
                    Layout.alignment: Qt.AlignVCenter
                    color:"#E2E8F0"
                }
            }
            TapHandler {
                id: tapHandler
                enabled:icon_text.clickable
                gesturePolicy: TapHandler.ReleaseWithinBounds
                onTapped: {
                    icon_text.icon_click()

                }
            }
        }
    }
