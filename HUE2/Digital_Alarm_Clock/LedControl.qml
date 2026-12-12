import QtQuick
import QtQuick.Controls

Row {
    id: root
    property string txt
    property bool checked: false
    property string icontxt: "💡︎"
    property color ledColor: "green"
    spacing: 20

    Text {
        anchors.verticalCenter: ledSwitch.verticalCenter
        width: 76
        text: root.txt
        font.pixelSize: 24
        color: "gray"
        TapHandler { onTapped: root.checked = !root.checked }
    }

    Switch {
        id: ledSwitch
        Accessible.name: root.txt
        checked: root.checked
        onToggled: root.checked = checked
        height: 64
        Material.theme: Material.Dark
        Material.accent: "gray"
    }

    Text {
        anchors.verticalCenter: ledSwitch.verticalCenter
        text: root.icontxt
        font.pixelSize: 72
        color: root.ledColor
        opacity: ledSwitch.checked ? 1 : 0.5
        TapHandler { onTapped: root.checked = !root.checked }
    }
}
