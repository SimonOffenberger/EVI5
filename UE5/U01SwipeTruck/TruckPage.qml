import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material


Rectangle{
    id: thirdPage
    color: "transparent"

    Image{
        source: "img/truck.png"
        anchors.centerIn: parent
    }

    Image{
        id: sLB
        source: "img/truck-sensor-left-bottom.png"
        anchors.centerIn: parent
    }

    Image{
        id: sRB
        source: "img/truck-sensor-right-bottom.png"
        anchors.centerIn: parent
    }

    Image{
        id: sRT
        source: "img/truck-sensor-right-top.png"
        anchors.centerIn: parent
    }

    Image{
        id: sLT
        source: "img/truck-sensor-left-top.png"
        anchors.centerIn: parent
    }

    MouseArea{
            height: 200
            width: 200
            anchors.left: parent.left
            anchors.top: parent.top
            onClicked: sRT.visible = !sRT.visible
    }

    MouseArea{
            height: 200
            width: 200
            anchors.right: parent.right
            anchors.top: parent.top
            onClicked: sRB.visible = !sRB.visible
        }
        MouseArea{
            height: 200
            width: 200
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            onClicked: sLT.visible = !sLT.visible
        }
        MouseArea{
            height: 200
            width: 200
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            onClicked: sLB.visible = !sLB.visible
        }

}