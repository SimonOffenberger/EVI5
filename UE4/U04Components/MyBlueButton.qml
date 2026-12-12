import QtQuick
import QtQuick.Controls
import QtQuick.Layouts


Rectangle {
    id: rect1
    height: 60
    color: mouseArea1.pressed ? "black" : "darkblue"
    
    x: parent.width/2 - width/2
    y: parent.height/2 - height/2
    
    border.width: 2
    border.color: "grey"
    radius: 20

    Text {
        text: "My Button 1"
        font.pointSize: 12
        color: "white"
        anchors.centerIn: parent
    }
    
    // Hilfe: Mouse Events (Code-Snippet kopieren)
    // hoverEnabled aktiviert onEntered Events
    // onClicked mit weiteren Javascript Ausdrücken setzt die Farbe
    MouseArea {
        id: mouseArea1
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            console.log("area clicked: " + rect1.color)
        }
        
    }
}
