import QtQuick
import QtQuick.Controls

Item {
    id: root

    property int snozzeTime;
    readonly property int pulseDuration: 1000

    signal clicked()
    signal snoozeClicked()

    Rectangle {
        id: background
        anchors.fill: parent
        color: "white"

        MouseArea{
            anchors.fill: parent
            onClicked: root.clicked();
        }

        Rectangle {
            id: alarmIcon

            anchors.centerIn: parent

            width: Math.min(root.width, root.height)
            height: width
            radius: width / 2

            color: "black"
            scale: 0.1

            Text {
                id: exclamation
                anchors.centerIn: parent

                text: "!"
                font.bold: true
                font.pixelSize: alarmIcon.height * 0.8
                color: "white"
            }
        }
        Button {
            anchors.horizontalCenter: parent.horizontalCenter;
            anchors.bottom: parent.bottom;
            id: snoozeBtn
            text: "Snooze " + snozzeTime + "min";
            onClicked: snoozeClicked();
        }
    }

    SequentialAnimation {
            running: root.visible
            loops: Animation.Infinite

            ParallelAnimation {
                PropertyAnimation {
                    target: alarmIcon
                    property: "scale"
                    from: 0.1
                    to: 1.0
                    duration: root.pulseDuration
                    easing.type: Easing.InOutQuad
                }

                ColorAnimation {
                    target: background
                    property: "color"
                    from: "white"
                    to: "yellow"
                    duration: root.pulseDuration
                }

                ColorAnimation {
                    target: exclamation
                    property: "color"
                    from: "white"
                    to: "red"
                    duration: root.pulseDuration
                }
            }

            ParallelAnimation {
                PropertyAnimation {
                    target: alarmIcon
                    property: "scale"
                    from: 1.0
                    to: 0.1
                    duration: root.pulseDuration
                    easing.type: Easing.InOutQuad
                }

                ColorAnimation {
                    target: background
                    property: "color"
                    from: "yellow"
                    to: "white"
                    duration: root.pulseDuration
                }

                ColorAnimation {
                    target: exclamation
                    property: "color"
                    from: "red"
                    to: "white"
                    duration: root.pulseDuration
                }
            }
        }
    }
