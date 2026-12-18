import QtQuick

Item {
    id: root

    property int animationFadeTime: 1000
    property string firstImageSource
    property int pauseTime: 5000
    property string secondImageSource

    Image {
        anchors.fill: parent
        source: root.firstImageSource
    }

    Image {
        id: background2

        anchors.fill: parent
        opacity: 0
        source: root.secondImageSource

        SequentialAnimation on opacity {
            loops: Animation.Infinite
            running: true

            PauseAnimation {
                duration: root.pauseTime
            }

            NumberAnimation {
                duration: root.animationFadeTime
                from: 0
                to: 1
            }

            PauseAnimation {
                duration: root.pauseTime
            }

            NumberAnimation {
                duration: root.animationFadeTime
                from: 1
                to: 0
            }
        }
    }
}
