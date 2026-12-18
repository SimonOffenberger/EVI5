import QtQuick
import QtQuick.Controls

Item {
    id: root

    readonly property int pulseDuration: 1000
    property int snoozeMinutes

    signal clicked
    signal snoozeClicked

    Rectangle {
        id: background

        anchors.fill: parent
        color: "white"

        MouseArea {
            anchors.fill: parent

            onClicked: root.clicked()
        }

        Rectangle {
            id: alarmIcon

            anchors.centerIn: parent
            color: "black"
            height: width
            radius: width / 2
            scale: 0.1
            width: Math.min(root.width, root.height)

            Text {
                id: exclamation

                anchors.centerIn: parent
                color: "white"
                font.bold: true
                font.pixelSize: alarmIcon.height * 0.8
                text: "!"
            }
        }

        Button {
            id: snoozeButton

            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Snooze " + root.snoozeMinutes + "min"

            onClicked: root.snoozeClicked()
        }
    }

    SequentialAnimation {
        loops: Animation.Infinite
        running: root.visible

        ParallelAnimation {
            PropertyAnimation {
                duration: root.pulseDuration
                easing.type: Easing.InOutQuad
                from: 0.1
                property: "scale"
                target: alarmIcon
                to: 1.0
            }

            ColorAnimation {
                duration: root.pulseDuration
                from: "white"
                property: "color"
                target: background
                to: "yellow"
            }

            ColorAnimation {
                duration: root.pulseDuration
                from: "white"
                property: "color"
                target: exclamation
                to: "red"
            }
        }

        ParallelAnimation {
            PropertyAnimation {
                duration: root.pulseDuration
                easing.type: Easing.InOutQuad
                from: 1.0
                property: "scale"
                target: alarmIcon
                to: 0.1
            }

            ColorAnimation {
                duration: root.pulseDuration
                from: "yellow"
                property: "color"
                target: background
                to: "white"
            }

            ColorAnimation {
                duration: root.pulseDuration
                from: "red"
                property: "color"
                target: exclamation
                to: "white"
            }
        }
    }
}
