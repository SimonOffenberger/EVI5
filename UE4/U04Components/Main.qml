import QtQuick
import QtQuick.Controls
import QtQuick.Layouts


Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Components")

    ColumnLayout {
        anchors.fill: parent
        anchors.leftMargin: 20
        anchors.rightMargin: 20

        MyBlueButton {
            id: button1
            Layout.fillWidth: true
        }

        MyBlueButton {
            id: button2
            Layout.fillWidth: true
        }

        MyPurpleButton{
            id: button3;
            Layout.fillWidth: true
            buttonText: "My Purple Button3"
        }


        MyPurpleButton{
            id: button4;
            Layout.fillWidth: true
            buttonText: "My Purple Button4"
            colorPressed: "yellow"
            onClicked:{
                console.log("button4 clicked");
                button3.visible = !button3.visible;
            }
        }

    }

}
