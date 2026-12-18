import QtQuick
import QtQuick.Controls.Material
import QtQuick.Shapes

Item {
    id: root

    property color backgroundColor: "transparent"
    property color fillColor: Material.accent
    property int lineWidth: 8
    property int seconds: 0
    property int startAnglePos: -90

    Shape {
        anchors.fill: parent

        ShapePath {
            fillColor: root.backgroundColor
            strokeColor: root.fillColor
            strokeWidth: root.lineWidth

            PathAngleArc {
                centerX: root.width / 2
                centerY: root.height / 2
                radiusX: root.width / 2 - root.lineWidth / 2
                radiusY: root.height / 2 - root.lineWidth / 2
                startAngle: root.startAnglePos
                sweepAngle: root.seconds * (360 / 60)
            }
        }
    }
}
