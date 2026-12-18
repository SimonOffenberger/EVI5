import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window

    property bool alarmActive: false
    readonly property int alarmPageIndex: 3
    readonly property int alarmSettingsPageIndex: 1
    readonly property string backIcon: "<"
    readonly property int clockPageIndex: 0
    readonly property string drawerIcon: "\u2261"
    readonly property int hoursPerDay: 24
    readonly property int initialPage: clockPageIndex  // First Page
    readonly property int millisecondsPerSecond: 1000
    readonly property int pageDesignHeight: 432
    readonly property int pageDesignWidth: 640
    readonly property var pageTitles: ["Aktuelle Uhrzeit", "Alarm-Einstellung", "LEDs", "Alarm"]
    readonly property int secondsPerMinute: 60
    property int timeTillAlarm: 0

    Material.accent: Material.Purple
    Material.primary: Material.BlueGrey
    Material.theme: Material.Dark
    color: Material.background
    height: 480
    title: qsTr("Digital Alarm Clock")
    visible: true
    width: 640

    header: ToolBar {
        Label {
            anchors.centerIn: parent
            text: window.pageTitles[stackLayout.currentIndex]
        }

        ToolButton {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: drawer.position ? window.backIcon : window.drawerIcon

            onClicked: {
                drawer.position === 1 ? drawer.close() : drawer.open();
            }
        }
    }

    Component.onCompleted: console.debug("[App] Digital Alarm Clock gestartet")

    Drawer {
        id: drawer

        Material.roundedScale: Material.NotRounded
        height: window.height
        width: 0.4 * window.width
        y: window.header.height

        onClosed: console.debug("[Navigation] Menü geschlossen")
        onOpened: console.debug("[Navigation] Menü geöffnet")

        ListView {
            id: listView

            anchors.fill: parent

            delegate: ItemDelegate {
                width: parent.width

                DrawerButton {
                    anchors.fill: parent
                    iconText: model.icon
                    text: model.description

                    onClicked: {
                        drawer.close();
                        stackLayout.currentIndex = index;
                    }
                }
            }
            model: ListModel {
                ListElement {
                    description: "Uhrzeit"
                    icon: "\u231A\uFE0E"
                }

                ListElement {
                    description: "Alarm-Einstellung"
                    icon: "\u23F0\uFE0E"
                }

                ListElement {
                    description: "Beleuchtung"
                    icon: "\uD83D\uDCA1\uFE0E"
                }
            }
        }
    }

    Timer {
        id: alarmTimer

        interval: window.timeTillAlarm * window.millisecondsPerSecond
        repeat: false
        running: window.alarmActive

        onTriggered: {
            console.debug("[Alarm] Ausgelöst um", Qt.formatDateTime(new Date(), "dd.MM.yyyy hh:mm:ss"));
            stackLayout.currentIndex = window.alarmPageIndex;
        }
    }

    StackLayout {
        id: stackLayout

        anchors.centerIn: parent
        currentIndex: window.initialPage
        height: Math.max(window.pageDesignHeight, parent.height)
        scale: Math.min(1, parent.width / width, parent.height / height)
        width: Math.max(window.pageDesignWidth, parent.width)

        onCurrentIndexChanged: console.debug("[Navigation] Seite:", window.pageTitles ? window.pageTitles[currentIndex] : currentIndex)

        CurrentTimePage {
            id: timePage

        }

        AlarmSettingPage {
            id: alarmPage

            onChecked: {
                const now = new Date();
                const nextAlarm = new Date(now.getTime());
                nextAlarm.setHours(alarmPage.hours, alarmPage.minutes, 0);
                if (nextAlarm < now)
                    nextAlarm.setHours(alarmPage.hours + window.hoursPerDay, alarmPage.minutes, 0);
                window.timeTillAlarm = (nextAlarm - now) / window.millisecondsPerSecond;
                window.alarmActive = true;
                console.debug("[Alarm] Aktiviert für", Qt.formatDateTime(nextAlarm, "dd.MM.yyyy hh:mm:ss"), "- Restzeit:", window.timeTillAlarm, "Sekunden");
            }
            onUnchecked: {
                window.alarmActive = false;
                window.timeTillAlarm = 0;
                console.debug("[Alarm] Deaktiviert");
            }
        }

        LedPage {
            id: ledPage

        }

        AlarmPage {
            id: alarm

            snoozeMinutes: alarmPage.snoozeMinutes

            onClicked: {
                console.debug("[Alarm] Anzeige per Berührung beendet");
                stackLayout.currentIndex = window.alarmSettingsPageIndex;
            }
            onSnoozeClicked: {
                stackLayout.currentIndex = window.clockPageIndex;

                // Snooze starts now, even when the original alarm rang earlier.
                window.timeTillAlarm = alarmPage.snoozeMinutes * window.secondsPerMinute;
                window.alarmActive = true;
                alarmTimer.restart();
                console.debug("[Snooze] Timer neu gestartet für", alarmPage.snoozeMinutes, "Minuten");
            }
        }
    }
}
