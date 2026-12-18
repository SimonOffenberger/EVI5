import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls

Item {
    BackgroundImageAnimation {
        anchors.fill: parent
        animationFadeTime: 1000
        firstImageSource: "img/Background_Uhrzeit_1.png"
        pauseTime: 5000
        secondImageSource: "img/Background_Uhrzeit_2.png"
    }

    Rectangle {
        anchors.centerIn: parent
        color: Material.background
        height: controls.implicitHeight + 20
        radius: 6
        width: controls.implicitWidth + 36

        Column {
            id: controls

            anchors.centerIn: parent

            LedControl {
                checked: true
                ledColor: Material.color(Material.Green)
                text: "LED1"
            }

            LedControl {
                ledColor: Material.color(Material.Orange)
                text: "LED2"
            }

            LedControl {
                ledColor: Material.color(Material.Red)
                text: "LED3"
            }
        }
    }
}
