import QtQuick
import QtQuick.Controls.Material
import QtQuick.Controls
import QtQuick.Layouts


Item {
    id: root

    property string text: ""
    property string iconText: ""
    property int iconSize: 24
    property int fontSize: 18

    signal clicked()

    height: 40

    Button {
        id: button
        anchors.fill: parent

        padding: 8

        contentItem: Row {
            spacing: 12

            Label {
                width: root.iconSize
                anchors.verticalCenter: parent.verticalCenter

                text: root.iconText
                font.pixelSize: root.iconSize

                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                anchors.verticalCenter: parent.verticalCenter

                text: root.text
                font.pixelSize: root.fontSize
            }
        }

        onClicked: {root.clicked()}
    }
}
