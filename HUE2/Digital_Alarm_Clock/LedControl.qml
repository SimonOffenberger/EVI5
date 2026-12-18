import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls

Row {
    id: root
    property string txt
    property bool checked: false
    property url iconSource: "img/icons/lightbulb.svg"
    property color ledColor: "green"
    spacing: 20

    onCheckedChanged: {
        if (root.txt)
            console.debug("[LED]", root.txt, root.checked ? "ein" : "aus")
    }

    Label {
        anchors.verticalCenter: ledSwitch.verticalCenter
        width: 76
        text: root.txt
        font.pixelSize: 24
        TapHandler { onTapped: root.checked = !root.checked }
    }

    Switch {
        id: ledSwitch
        Accessible.name: root.txt
        checked: root.checked
        onToggled: root.checked = checked
        height: 64
    }

    ToolButton {
        anchors.verticalCenter: ledSwitch.verticalCenter
        width: 72
        height: width
        padding: 0
        text: root.txt
        display: AbstractButton.IconOnly
        icon.source: root.iconSource
        icon.width: width
        icon.height: height
        icon.color: root.checked ? root.ledColor : "gray"
        onClicked: root.checked = !root.checked
    }
}
