import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello Positioning")

    Rectangle {
        id: rect1
        width: 400
        height: 200
        color: "darkblue"

        // Rechteck soll immer mittig innerhalb des Fensters sein
        // Durch Property-Binding zwischen rect1 und parent ändert sich die Position mit
        x: parent.width/2 - width/2
        y: parent.height/2 - height/2
        // Das Rectangle bekommt mit id:rect1 einen Namen
        // Das zweite Rectangle soll die Position von rect1 vererben
        // Das Window bekommt mit id:root einen Namen. In rect1 kann man via "parent" oder "root" auf das Element Window zugreifen, beides ist identisch.
        // identisch:  x: root.height/2 + height/2
        // Gültigkeitsbereich der Variable "root" ist in der gesamten Datei Main.qml

        border.width: 2
        border.color: "grey"
        radius: 20
    }

    Rectangle {
        id: rect2
        width: 360
        height: 160
        color: "purple"

        // Anchors: mit centerIn kann man zentrieren
        anchors.centerIn: rect1
        //x: rect1.x + rect1.radius
        //y: rect1.y + rect1.radius

        radius: rect1.radius
        opacity: 0.5

        Text {
            text: "Hello World!"
            padding: 20

            color: "white"
            font.bold: true
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            font.pointSize: 16
            anchors.fill: parent
        }
    }

    // Anchors: Relative Positionierung,  Hilfe: "Positioning with Anchors"
    // Zusätzliches graues Rechteck unter rect1 mit Abstand mittels "anchors" positionieren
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
        // Beachte: Hier haben wir keine absolute Positionierung mit x und y

        //Innerhalb des Rectangles wollen wir nebeneinander 2 Komponenten plazieren
        //Dafür gibt es 2 Möglichkeiten: Mit "Row" oder "RowLayout"
        //   Row ist ein Positioner der nur die Position vorgibt aber nicht die Größe. Hilfe: "Item Positioners"
        //   RowLayout ist ein Layout, das Position und Größe der beinhalteten Elemente definiert. Hilfe: "Qt Quick Layouts Overview"
        //   RowLayout: import QtQuick.Layouts

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 20
            anchors.rightMargin: 20
            spacing: 5
            //Slider import QtQuick.Controls
            Slider {
                id: slider1
                from:1
                to:100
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
