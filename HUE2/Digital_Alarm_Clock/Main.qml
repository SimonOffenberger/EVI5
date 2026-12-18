import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls
import QtQuick.Layouts



ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Digital Alarm Clock")

    Material.theme: Material.Dark
    Material.accent: Material.Purple
    Material.primary: Material.BlueGrey
    color: Material.background

    readonly property string drawerIcon: "\u2630"
    readonly property string backIcon: "\u25C0"

    header: ToolBar {
        Label {
            anchors.centerIn: parent
            text: pageTitles[stackLayout.currentIndex]
        }
        ToolButton {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: drawer.position ? backIcon : drawerIcon
            onClicked: {
                console.log ("drawer:" + drawer.position);
                drawer.position === 1 ? drawer.close() : drawer.open()
            }
        }
    }

    Drawer {
        id: drawer
        width: 0.4 * window.width
        height: window.height
        y: header.height
        Material.roundedScale: Material.NotRounded

        ListView {
            id: listView
            anchors.fill: parent

            model: ListModel {
                ListElement {
                    icon: "\u25F7"
                    description: "Uhrzeit"
                }
                ListElement {
                    icon: "\u23F0\uFE0E"
                    description: "Alarm-Einstellung"
                }
                ListElement {
                    icon: "\uD83D\uDCA1\uFE0E"
                    description: "Beleuchtung"
                }
            }
            delegate: ItemDelegate {
                width: parent.width

                DrawerButton{
                    anchors.fill : parent
                    text: model.description
                    iconText: model.icon
                    onClicked:{
                        drawer.close()
                        stackLayout.currentIndex = index
                    }
                }
            }
        }
    }


    readonly property int clockPageIndex: 0
    readonly property int alarmSettingsPageIndex: 1
    readonly property int alarmPageIndex: 3
    readonly property int initialPage: clockPageIndex  // First Page
    readonly property var pageTitles: ["Aktuelle Uhrzeit", "Alarm-Einstellung","LEDs","Alarm"]

    readonly property int millisecondsPerSecond: 1000
    readonly property int secondsPerMinute: 60
    readonly property int hoursPerDay: 24

    property int timeTillAlarm: 0
    property bool alarmActive: false

    Timer{
        id: alarmTimer
        interval: window.timeTillAlarm * window.millisecondsPerSecond
        repeat: false
        running: alarmActive
        onTriggered: {
            stackLayout.currentIndex = window.alarmPageIndex;
        }
    }

    StackLayout {
        id: stackLayout
        anchors.fill: parent
        currentIndex: initialPage

        CurrentTimePage{
            id:timePage
        }
        AlarmSettingPage{
            id: alarmPage
            onChecked: {
                const now = new Date()
                const nextAlarm = new Date(now.getTime())
                nextAlarm.setHours(alarmPage.hours, alarmPage.minutes, 0)
                if (nextAlarm < now)
                    nextAlarm.setHours(alarmPage.hours + window.hoursPerDay, alarmPage.minutes, 0)
                window.timeTillAlarm = (nextAlarm - now) / window.millisecondsPerSecond
                window.alarmActive = true
            }
            onUnChecked: {
                window.alarmActive = false
                window.timeTillAlarm = 0
            }
        }
        LEDPage{
            id:ledPage
        }
        AlarmPage{
            id:alarm
            snozzeTime: alarmPage.snozzeTime;
            onClicked:{
                stackLayout.currentIndex = window.alarmSettingsPageIndex
            }
            onSnoozeClicked:{
                stackLayout.currentIndex = window.clockPageIndex;

                // Snooze starts now, even when the original alarm rang earlier.
                window.timeTillAlarm = alarmPage.snozzeTime * window.secondsPerMinute
                window.alarmActive = true
                alarmTimer.restart()
            }
        }
    }
}
