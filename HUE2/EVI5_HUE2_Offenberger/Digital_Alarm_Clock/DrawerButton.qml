import QtQuick
import QtQuick.Controls

Item {
    id: root

    property int fontSize: 18
    property int iconSize: 24
    property string iconText: ""
    property string text: ""

    signal clicked

    height: 40

    Button {
        id: button

        anchors.fill: parent
        padding: 8

        contentItem: Row {
            spacing: 12

            Label {
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: root.iconSize
                horizontalAlignment: Text.AlignHCenter
                text: root.iconText
                width: root.iconSize
            }

            Label {
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: root.fontSize
                text: root.text
            }
        }

        onClicked: root.clicked()
    }
}
