import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    Rectangle {
        width: 400
        height: 200
        color: "darkblue"
        x: 100
        y: 100

        // Reihenfolge der Properties innerhalb eines QML-Elementes spielt keine Rolle!
        // Ein Element ohne definierte Größe (ohne width und height) wird nicht angezeigt

        gradient: Gradient {  // Qt Quick Toolbar einblenden (rechte Maustaste auf Rectangle oder Gradient) einblenden
            GradientStop {
                position: 0.30;
                color: "lightgrey";
            }
            GradientStop {
                position: 0.94;
                color: "darkblue";
            }
        }
        // Property "color" und "gradient" definieren die gleiche Eigenschaft, gradient überschreibt color

        border.width: 2
        border.color: "grey"
        radius: 20

        // Das grouped-property "border" kann auch so genutzt werden
        // border {
        //     width:2
        //     color:"red"
        // }

        //QtCreator/Build/QML Preview  kann während der Entwicklung genutzt werden, wenn es rein um QML-Entwicklung geht
        //QML-Pretty-Print:  Markierung und STRG+I

    }

    // Ein zweites Element Rectangle auf der gleichen Ebene: Reihenfolge bestimmt Render-Reihenfolge
    Rectangle {
        width: 360
        height: 160
        color: "purple"
        x: 120
        y: 120
        radius: 20
        opacity: 0.5

        // Alternative: z-Koordinate bestimmt Render-Reihenfolge
        //z: -1

        Text {
            text: "Hello World!"
            padding: 20

            // Qt Quick Toolbar einblenden (rechte Maustaste auf Text-Element)
            color: "white"
            font.bold: true
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            font.pointSize: 16
            anchors.fill: parent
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
    // Das Element "Window" hat kein property "background", das Element "ApplicationWindow" hat mehr Funktionen da könnte man den background auch anders definieren
}
