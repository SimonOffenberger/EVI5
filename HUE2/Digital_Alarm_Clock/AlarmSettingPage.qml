import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property alias hours: hourTumbler.currentIndex
    property alias minutes: minuteTumbler.currentIndex
    property alias alarmEnabled: alarmSwitch.checked

    signal checked();
    signal unChecked();

    BackgroundImageAnimation{
        anchors.fill: parent
        srcImg1: "img/Background_Uhrzeit_1.png"
        srcImg2: "img/Background_Uhrzeit_2.png"
        pauseTime: 5000
        animationFadeTime: 1000
    }


    Rectangle{
        color: Material.background
        anchors.centerIn: parent
        width: 240
        height: 380
        radius: 5
        Material.theme: Material.Dark

        Column {
            anchors.centerIn: parent
            spacing: 15

            Row {
                Tumbler {
                    id: hourTumbler
                    model: 24
                    visibleItemCount: 5
                    width: 90
                    height: 270
                    wrap: true
                }

                Tumbler {
                    id: minuteTumbler
                    model: 60
                    visibleItemCount: 5
                    width: 90
                    height: 270
                    wrap: true
                }
            }

            Switch {
                id: alarmSwitch
                text: "Alarm aktivieren"
                onCheckedChanged: {
                    if(checked){
                        root.checked()
                    }
                    else{
                        root.unChecked()
                    }
                }
            }
        }
    }
}


