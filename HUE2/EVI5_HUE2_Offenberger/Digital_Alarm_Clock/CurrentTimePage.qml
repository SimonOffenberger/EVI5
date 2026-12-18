import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material

Item {
    id: root

    property date currentDate: new Date()
    property alias currentDateTime: root.currentDate

    BackgroundImageAnimation {
        anchors.fill: parent
        animationFadeTime: 1000
        firstImageSource: "img/Background_Uhrzeit_1.png"
        pauseTime: 5000
        secondImageSource: "img/Background_Uhrzeit_2.png"
    }

    SecondsRing {
        anchors.centerIn: parent
        backgroundColor: "transparent"
        fillColor: root.Material.accent
        height: width
        seconds: root.currentDate.getSeconds()
        width: 430
    }

    Column {
        id: clock

        anchors.centerIn: parent
        spacing: 10

        Timer {
            interval: 1000
            repeat: true
            running: true

            onTriggered: root.currentDate = new Date()
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            font.pixelSize: 72
            text: Qt.formatTime(root.currentDate, "hh:mm:ss")
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            font.pixelSize: 32
            text: root.currentDate.toLocaleDateString(Qt.locale("de_AT"), "dddd, dd.MM.yyyy")
        }
    }
}
