import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property alias hours: hourTumbler.currentIndex
    property alias minutes: minuteTumbler.currentIndex
    property alias alarmEnabled: alarmSwitch.checked
    readonly property int snozzeTime: snoozeTimeInput.acceptableInput ? Number(snoozeTimeInput.text): defaultSnoozeMinutes;

    readonly property int hoursPerDay: 24
    readonly property int minutesPerHour: 60
    readonly property int tumblerVisibleItemCount: 5
    readonly property int tumblerWidth: 90
    readonly property int tumblerHeight: 270
    readonly property int defaultSnoozeMinutes: 9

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
        height: 420
        radius: 5

        Column {
            anchors.centerIn: parent
            spacing: 15

            Row {
                Tumbler {
                    id: hourTumbler
                    model: root.hoursPerDay
                    visibleItemCount: root.tumblerVisibleItemCount
                    width: root.tumblerWidth
                    height: root.tumblerHeight
                    wrap: true
                    enabled: !alarmSwitch.checked
                }

                Tumbler {
                    id: minuteTumbler
                    model: root.minutesPerHour
                    visibleItemCount: root.tumblerVisibleItemCount
                    width: root.tumblerWidth
                    height: root.tumblerHeight
                    wrap: true
                    enabled: !alarmSwitch.checked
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
            Column {
                Label{
                    text: "Snooze Zeit [min]:"
                }
                TextField {
                    id: snoozeTimeInput
                    text: root.defaultSnoozeMinutes.toString()

                    validator: IntValidator{
                        bottom: 1
                        top: 60
                    }
                }
            }
        }
    }
}


