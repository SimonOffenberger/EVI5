import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("TouchImageAnimation")

    Rectangle {
        id: rect1
        width: 400
        height: 200
        color: "darkblue"

        x: parent.width/2 - width/2
        y: parent.height/2 - height/2

        border.width: 2
        border.color: "grey"
        radius: 20

        // Hilfe: Mouse Events (Code-Snippet kopieren)
        // hoverEnabled aktiviert onEntered Events
        // onClicked mit weiteren Javascript Ausdrücken setzt die Farbe
        MouseArea {
            id: mouseArea1
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                console.log("area clicked: " + rect1.color)
                if (rect1.color == "#000000") {
                    rect1.color = "darkblue"
                } else {
                    rect1.color = "black"
                }
                imageAnimation.running = true;
            }
            onDoubleClicked: console.log("area double clicked")
            onEntered: console.log("mouse entered the area")
            onExited: console.log("mouse left the area")
        }
        //Eleganter: Property binding nutzen
        //color: mouseArea1.pressed ? "black" : "darkblue"
    }

    Rectangle {
        id: rect3
        width: rect1.width
        height: 50
        color: "lightgrey"
        radius: 20
        border.width: 2
        border.color: "grey"

        anchors.top:  rect1.bottom
        anchors.left: rect1.left
        anchors.topMargin: 10

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 20
            anchors.rightMargin: 20
            spacing: 5
            Slider {
                id: slider1
                from:1
                to:360
                stepSize: 1
                Layout.preferredWidth: parent.width/2
            }
            Text {
                text: slider1.value
                font.family: "Consolas"
                font.pointSize: 30
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter

                Layout.preferredWidth: parent.width/2
                Layout.fillHeight: true
            }
        }
    }

    Rectangle {
        id: rect2
        width: 360
        height: 160
        color: "purple"
        anchors.centerIn: rect1
        radius: rect1.radius
        opacity: 0.5


    }
    Image {
        id: image1
        anchors.fill: rect2
        fillMode: Image.PreserveAspectFit

        // als lokale Ressource, beste Performance (Alternative: Via http-URL oder lokale Datei mit vollständigem Pfad)
        // Rechts-Click auf "app03TouchImageAnimation", Add Existing Files, Ressource wird in CMakeLists.txt hinzugefügt
        source: "cat-icon.png"  // http://www.sequality.at/download/evi5/cat-icon.png

        rotation: slider1.value

        // Rotation nach 100ms verändern (nicht effiziente Animation)
        Timer {
            interval: 100
            running: false
            repeat: true
            onTriggered: {
                image1.rotation += 10  // Achtung: Property-Binding geht verloren hier, slider funktioniert nicht mehr
            }
        }
        // Animation der Rotation (effiziente Animation)
        PropertyAnimation {
            id: imageAnimation
            target: image1
            properties: "rotation"
            from: 0; to: 360;
            duration: 1000
            running: false
            loops: Animation.Infinite
            easing.type: Easing.Linear   // Tip: Show Qt Quick Toolbar
        }
    }

    // Rectangle für den Hintergrund
    Rectangle {
        gradient: Gradient {
            GradientStop {
                position: 0.00;
                color: "#0d0c0c";
            }
            GradientStop {
                position: 0.65;
                color: "#384044";
            }
            GradientStop {
                position: 1.00;
                color: "#0ea1ea";
            }
        }
        anchors.fill: parent
        z: -10
    }
}
