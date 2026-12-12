import QtQuick
import QtQuick.Controls
import QtQuick.Layouts


ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("SimpleDrawer")


    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: qsTr("=")
                onClicked:
                {
                    console.log ("drawer:" + drawer.position);
                    drawer.position === 1 ? drawer.close() : drawer.open()
                }
            }
            Label {
                text: "MyApp"
                //elide: Label.ElideRight
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                Layout.fillWidth: true
            }
            ToolButton {
                text: qsTr(":")
            }
        }
    }


    Drawer {
        id: drawer
        width: 0.66 * window.width
        height: window.height
        y: header.height

        Column {
            anchors.fill: parent
            Button {
                text: "Contents1"
                width: parent.width
                onClicked: {
                    drawer.close()
                    content1.visible = true;
                    content2.visible = false;
                }
            }

            Button {
                text: "Contents2"
                width: parent.width
                onClicked: {
                    drawer.close()
                    content1.visible = false;
                    content2.visible = true;
                }
            }
        }
    }


    Rectangle {
        id: content1
        width: parent.width
        height: parent.height

        color: "lightgreen"
        Text {
            text: "My Content 1"
            anchors.centerIn: parent
        }
    }

    Rectangle {
        id: content2
        width: parent.width
        height: parent.height
        color: "lightblue"
        Text {
            text: "My Content 2"
            anchors.centerIn: parent
        }
    }


}
