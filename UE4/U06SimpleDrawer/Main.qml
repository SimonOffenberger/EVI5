import QtQuick
import QtQuick.Controls
import QtQuick.Layouts


ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("DrawerApp")
    Material.theme: Material.Dark
    Material.accent: Material.Purple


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
                text: pageTitles[stackLayout.currentIndex]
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
        Material.roundedScale: Material.NotRounded

        ListView {
            id: listView
            anchors.fill: parent

            model: ListModel {
                ListElement {
                    icon: "icons/content1.svg"
                    description: "Content1"
                }
                ListElement {
                    icon: "icons/content2.svg"
                    description: "Content2"
                }

            }
            delegate: ItemDelegate {
                width: parent.width

                Button {
                    text: model.description
                    width: parent.width
                    onClicked: {
                        drawer.close()
                        stackLayout.currentIndex = index;
                    }
                }
            }
        }
    }

    readonly property int initialPage: 0
    readonly property var pageTitles: ["Header Content1", "Header Content2"];

    StackLayout{
        id: stackLayout
        anchors.fill: parent
        currentIndex: initialPage

        MyContent1 {
            id: content1
        }

        MyContent2 {
            id: content2
        }
    }


}
