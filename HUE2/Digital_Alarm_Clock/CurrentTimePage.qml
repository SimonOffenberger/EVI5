import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material

Item {
    id: root

    property alias curDateTime: root.currentDate

    BackgroundImageAnimation{
        anchors.fill: parent
        srcImg1: "img/Background_Uhrzeit_1.png"
        srcImg2: "img/Background_Uhrzeit_2.png"
        pauseTime: 5000
        animationFadeTime: 1000
    }

    property date currentDate: new Date()

    SecondsRing{
        anchors.centerIn: parent
        width: 430
        height: width
        backgroundColor: "transparent"
        fillColor: root.Material.accent
        seconds: root.currentDate.getSeconds()
    }


    Column {
        id: clock

        anchors.centerIn: parent
        spacing: 10

        Timer {
            interval: 1000
            running: true
            repeat: true

            onTriggered: root.currentDate = new Date()
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter

            text: Qt.formatTime(root.currentDate, "hh:mm:ss")
            font.pixelSize: 100
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter

            text: root.currentDate.toLocaleDateString(
                      Qt.locale("de_AT"), "dddd, dd.MM.yyyy")

            font.pixelSize: 40
        }
    }

}
