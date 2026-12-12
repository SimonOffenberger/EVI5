import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property int seconds: 0
    property int lineWidth: 8
    property int startAnglePos: -90
    property string fillColor: "whilte"
    property string backgroundColor: "transparent"

    Shape {
        anchors.fill: parent

        ShapePath {
            strokeColor: root.fillColor
            strokeWidth: root.lineWidth
            fillColor: root.backgroundColor

            PathAngleArc {
                centerX: root.width / 2
                centerY: root.height / 2

                radiusX: root.width / 2 - root.lineWidth/2
                radiusY: root.height / 2 - root.lineWidth/2

                startAngle: root.startAnglePos
                sweepAngle: root.seconds * (360/60)
            }
        }
    }
}