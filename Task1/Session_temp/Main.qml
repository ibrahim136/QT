import  QtQuick
import QtMultimedia

Window{
    width:800
    height:600
    id:root
    visible:true
    Rectangle{
        id:rec_
        height:root.height
        width:root.width
        anchors.centerIn:parent
        color:"black"

        Image{
            anchors.centerIn:parent
            id:logo1
            source:"qrc:/1.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo2
            source:"qrc:/2.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo3
            source:"qrc:/3.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo4
            source:"qrc:/4.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo5
            source:"qrc:/5.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo6
            source:"qrc:/6.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo7
            source:"qrc:/7.jpg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo8
            source:"qrc:/8.jpeg"
            visible:false

        }
        Image{
            anchors.centerIn:parent
            id:logo0
            source:"qrc:/2026_12_05_02s_Kleki.png"
            visible:false
        }
        property int cnt:-1
        property bool flag:true
        property bool flag2:true
        MediaPlayer {
            id: playSound
            source: "qrc:/bmw-sound-effect-zow-3-em.mp3"
            audioOutput: AudioOutput {
                id:audio
            }
        }
        MediaPlayer {
            id: playSound2
            source: "qrc:/BMW Test Drive 2 - Jack Daniel Voiceover.mp3"
            audioOutput: AudioOutput {
                id:audio2
            }
        }
        Column{
            id:col
            spacing:20
            anchors.centerIn:parent
            visible:false
            Row
            {
                spacing:10
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/01_BMW_320i_M_Sport_G20_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW 320i M Sport G20"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/02_BMW_M340i_xDrive_G20_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW M340i xDrive G20"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/03_BMW_530i_M_Sport_G60_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW 530i M Sport G60"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
            Row
            {
                spacing:10
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/04_BMW_M3_Competition_G80_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW M3 Competition G80"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/05_BMW_M5_Sedan_G90_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW M5 Sedan G90"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                Rectangle {
                    width:400
                    height:200
                    border.color:"blue"
                    border.width:5
                    radius:5
                    Image {
                        source:"qrc:/06_BMW_760i_xDrive_G70_800x400.jpg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                    }
                    Text{
                        color:"white"
                        text:"BMW 760i xDrive G70"
                        font.pixelSize:15
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }

        Item {
            Timer {
                id:timer
                interval: 2000; running: true; repeat: true
                onTriggered:
                {
                    switch(rec_.cnt)
                    {
                    case -1:
                        logo0.visible=true;
                        rec_.cnt++;
                        playSound.play()
                        timer.interval=2000
                        break;
                    case 0:
                        logo0.visible=false;
                        rec_.cnt++;
                        audio.volume=  0.05
                        timer.interval=500
                        break;
                    case 1:
                        logo1.visible=true;
                        rec_.cnt++;
                        audio.volume=1
                        timer.interval=2000
                        break;
                    case 2:
                        logo1.visible=false;
                        rec_.cnt++;
                        audio.volume=  0.05
                        timer.interval=500
                        break;
                    case 3:
                        logo2.visible=true;
                        rec_.cnt++;
                        audio.volume=1
                        timer.interval=2000
                        break;
                    case 4:
                        logo2.visible=false;
                        rec_.cnt++;

                        audio.volume=  0.05
                        timer.interval=500
                        break;
                    case 5:
                        logo3.visible=true;
                        rec_.cnt++;
                        audio.volume=1
                        timer.interval=2000
                        break;
                    case 6:
                        logo3.visible=false;
                        rec_.cnt++;
                        audio.volume=  0.05
                        timer.interval=500
                        break;
                    case 7:
                        logo4.visible=true;
                        rec_.cnt++;
                        audio.volume=1
                        timer.interval=2000
                        break;
                    case 8:
                        logo4.visible=false;
                        rec_.cnt++;
                        audio.volume=  0.05
                        timer.interval=500
                        break;
                    case 9:
                        logo5.visible=true;
                        rec_.cnt++;
                        playSound.play()
                        audio.volume=1
                        timer.interval=2000
                        break;
                    case 10:
                        logo5.visible=false;
                        rec_.cnt++;
                        audio.volume=  0.05
                        timer.interval=2000
                        break;
                    case 11:
                        playSound.stop()
                        playSound2.play()
                        col.visible=true
                        rec_.color="#0B132B"
                        root.width=Screen.width*0.90
                        root.height=Screen.height*0.90

                    }
                }
            }
        }

    }
}
