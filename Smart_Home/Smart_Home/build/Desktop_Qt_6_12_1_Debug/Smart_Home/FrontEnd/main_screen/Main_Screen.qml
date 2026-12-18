pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

RowLayout {
    id:root
    spacing: Theme.gap
    Left_Bar {
        id:left_bar
        Layout.fillHeight: true
        Layout.fillWidth:true
        Layout.preferredWidth: 100
        onCurrentIndexChanged: { swipe_view.currentIndex = currentIndex }
    }
    SwipeView{
        id: swipe_view
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth:450
        orientation: Qt.Vertical
        clip: true
        Layout.topMargin: Theme.gap
        Layout.bottomMargin: Theme.gap
        Home_Page{
        }
        Lighting_Page{

        }

        Rectangle{
            color:"white"
        }
        Rectangle{
            color:"white"
        }
        Rectangle{
            color:"white"
        }
        Rectangle{
            color:"white"
        }
        currentIndex: left_bar.currentIndex
        onCurrentIndexChanged: {left_bar.currentIndex = currentIndex}

    }

    Column{
        Layout.rightMargin:Theme.gap*0.4
        Layout.alignment: Qt.AlignVCenter
        spacing: Theme.gap * 0.4
        Repeater{
            model: swipe_view.count
            delegate: Rectangle{
                required property int index

                width: Theme.gap * 0.45
                height: width
                radius: width / 2
                color: index === swipe_view.currentIndex ? Theme.accentPrimary : Theme.indicatorInactive
                TapHandler{
                    gesturePolicy: TapHandler.ReleaseWithinBounds
                    onTapped: {
                        swipe_view.currentIndex = index

                    }
                }
            }
        }

    }
}
