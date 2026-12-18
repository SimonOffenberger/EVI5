import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls

Item {
    id: root

    property alias alarmEnabled: alarmSwitch.checked
    readonly property int defaultSnoozeMinutes: 9
    property alias hours: hourTumbler.currentIndex
    readonly property int hoursPerDay: 24
    property alias minutes: minuteTumbler.currentIndex
    readonly property int minutesPerHour: 60
    readonly property int snoozeMinutes: snoozeTimeInput.value
    readonly property int tumblerHeight: 270
    readonly property int tumblerVisibleItemCount: 5
    readonly property int tumblerWidth: 90

    signal checked
    signal unchecked

    BackgroundImageAnimation {
        anchors.fill: parent
        animationFadeTime: 1000
        firstImageSource: "img/Background_Uhrzeit_1.png"
        pauseTime: 5000
        secondImageSource: "img/Background_Uhrzeit_2.png"
    }

    Rectangle {
        id: settingsPanel

        anchors.centerIn: parent
        color: Material.background
        height: 420
        radius: 5
        width: 240

        Column {
            anchors.centerIn: parent
            spacing: 12
            width: parent.width - 32

            Row {
                anchors.horizontalCenter: parent.horizontalCenter

                Tumbler {
                    id: hourTumbler

                    enabled: !alarmSwitch.checked
                    height: root.tumblerHeight
                    model: root.hoursPerDay
                    visibleItemCount: root.tumblerVisibleItemCount
                    width: root.tumblerWidth
                    wrap: true
                }

                Tumbler {
                    id: minuteTumbler

                    enabled: !alarmSwitch.checked
                    height: root.tumblerHeight
                    model: root.minutesPerHour
                    visibleItemCount: root.tumblerVisibleItemCount
                    width: root.tumblerWidth
                    wrap: true
                }
            }

            Switch {
                id: alarmSwitch

                anchors.horizontalCenter: parent.horizontalCenter
                text: "Alarm aktivieren"

                onCheckedChanged: {
                    if (checked) {
                        root.checked();
                    } else {
                        root.unchecked();
                    }
                }
            }

            Column {
                spacing: 6
                width: parent.width

                Label {
                    horizontalAlignment: Text.AlignHCenter
                    text: "Snooze-Zeit (Minuten)"
                    width: parent.width
                }

                SpinBox {
                    id: snoozeTimeInput

                    anchors.horizontalCenter: parent.horizontalCenter
                    editable: false
                    from: 1
                    to: 60
                    value: root.defaultSnoozeMinutes
                    width: parent.width

                    onValueModified: console.debug("[Snooze] Dauer eingestellt:", value, "Minuten")
                }
            }
        }
    }
}
