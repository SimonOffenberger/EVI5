import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material


Image{
    id: secondPage
    source: "img/statistics_mockup.png"
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: 120
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 123
        color: "white"
        text: "27.7"
        font.pixelSize: 42
    }
}
