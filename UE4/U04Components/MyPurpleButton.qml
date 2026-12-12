import QtQuick
import QtQuick.Controls
import QtQuick.Layouts



Item{
    id: rootItem

    // nur properties die hier stehen also auf der ersten Ebene sind sichbar nach außen
    property string buttonText: "MyButton"
    property string colorPressed: "black"

    signal clicked()

    // die Größe muss vom Top-Level Element angegeben werden
     width: text1.implicitWidth + 10
     height: 60

    Rectangle {
        id: rect1
        height: parent.height
        width : parent.width

        color: mouseArea1.pressed ? rootItem.colorPressed : "purple"

        border.width: 2
        border.color: "grey"
        radius: 20

        Text {
            id: text1
            text: rootItem.buttonText
            font.pointSize: 12
            color: "white"
            anchors.centerIn: parent
        }

        MouseArea {
            id: mouseArea1
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                console.log("area clicked: " + rect1.color)
                rootItem.clicked()
            }

        }
    }
}