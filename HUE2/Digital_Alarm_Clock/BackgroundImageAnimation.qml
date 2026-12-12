import QtQuick

Item {

    id:root
    property string srcImg1;
    property string srcImg2;
    property int pauseTime:5000;
    property int animationFadeTime: 1000;


    Image {
        anchors.fill: parent
        source: root.srcImg1
    }

    Image {
        id: background2
        anchors.fill: parent
        source: root.srcImg2
        opacity: 0

        SequentialAnimation on opacity {
            running: true
            loops: Animation.Infinite

            PauseAnimation {
                duration: root.pauseTime
            }

            NumberAnimation {
                from: 0
                to: 1
                duration: root.animationFadeTime
            }

            PauseAnimation {
                duration: root.pauseTime
            }

            NumberAnimation {
                from: 1
                to: 0
                duration: root.animationFadeTime
            }
        }
    }
}
