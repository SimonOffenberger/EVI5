import QtQuick
import QtQuick.Controls

Row {
    id: root

    property bool checked: false
    property url iconSource: "img/icons/lightbulb.svg"
    property color ledColor: "green"
    property string text

    spacing: 20

    onCheckedChanged: {
        if (root.text)
            console.debug("[LED]", root.text, root.checked ? "ein" : "aus");
    }

    Label {
        anchors.verticalCenter: ledSwitch.verticalCenter
        font.pixelSize: 24
        text: root.text
        width: 76

        TapHandler {
            onTapped: root.checked = !root.checked
        }
    }

    Switch {
        id: ledSwitch

        Accessible.name: root.text
        checked: root.checked
        height: 64

        onToggled: root.checked = checked
    }


    ToolButton {
        anchors.verticalCenter: ledSwitch.verticalCenter
        display: AbstractButton.IconOnly
        height: width
        icon.color: root.checked ? root.ledColor : "gray"
        icon.height: height
        icon.source: root.iconSource
        icon.width: width
        padding: 0
        text: root.text
        width: 72

        onClicked: root.checked = !root.checked
    }
}
