import QtQuick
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

    readonly property string drawerIcon: "\u2630"
    readonly property string backIcon: "\u25C0"

    header: ToolBar {
        Material.primary: Material.BlueGrey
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
                    icon: "\uD83D\uDD14\uFE0E"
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


    readonly property int initialPage: 0  // variable definieren für erste Seite
    readonly property var pageTitles: ["Aktuelle Uhrzeit", "Alarm-Einstellung","LEDs","Alarm"]

    // Restzeit in Sekunden beim Einschalten des Alarms.
    property int timeTillAlarm: 0
    property bool alarmActive: false

    Timer{
        interval: window.timeTillAlarm * 1000
        repeat: false
        running: alarmActive
        onTriggered: {
            stackLayout.currentIndex = 3;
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
                nextAlarm.setHours(hours, minutes, 0)
                if (nextAlarm < now)
                    nextAlarm.setHours(hours + 24, minutes, 0)
                window.timeTillAlarm = (nextAlarm - now) / 1000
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
            onClicked:{
                stackLayout.currentIndex = 1
            }
        }
    }
}
