import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls
import QtQuick.Layouts

Item {

    BackgroundImageAnimation{
        anchors.fill: parent
        srcImg1: "img/Background_Uhrzeit_1.png"
        srcImg2: "img/Background_Uhrzeit_2.png"
        pauseTime: 5000
        animationFadeTime: 1000
    }


    Rectangle {
        anchors.centerIn: parent
        width: controls.implicitWidth + 36
        height: controls.implicitHeight + 20
        radius: 6
        color: Material.background

        Column {
            id: controls
            anchors.centerIn: parent

            LedControl {
                txt: "LED1"
                ledColor: Material.color(Material.Green)
                checked: true
            }
            LedControl {
                txt: "LED2"
                ledColor: Material.color(Material.Orange)
            }
            LedControl {
                txt: "LED3"
                ledColor: Material.color(Material.Red)
            }
        }
    }
}
