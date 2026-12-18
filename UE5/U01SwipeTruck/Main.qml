import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material


ApplicationWindow {
    id: window
    width: 800
    height: 480
    visible: true
    title: qsTr("Truck Cockpit")


    Image {
        id: backgroundImage
        anchors.fill: parent
        source: "img/background_cropped.png"
    }

    SwipeView {
        id: swipeView
        currentIndex: bar.currentIndex
        anchors.fill: parent


        TruckPage {
            id: firstPage
        }
        StatisticsPage {
            id: secondPage
            anchors.verticalCenter: parent.verticalCenter
        }
        AboutPage {
            id: thirdPage
        }
    }

    PageIndicator {
        id: indicator

        count: swipeView.count
        currentIndex: swipeView.currentIndex

        anchors.bottom: swipeView.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Material.theme: Material.Dark;
    Material.accent: "#09FFFE"

    header: TabBar {
        id: bar
        currentIndex: swipeView.currentIndex;


        width: parent.width
        TabButton {
            text: qsTr("Truck")
        }
        TabButton {
            text: qsTr("Statistic")
        }
        TabButton {
            text: qsTr("About")
        }
    }
}
