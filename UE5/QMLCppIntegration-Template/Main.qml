import QtQuick
import QtQuick.Controls
import QMLCppIntegration


Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("QMLCppIntegration")

    // *** C++ Objekt wird in C++ erzeugt und fertig an QML übergeben ***//

    // Schritt 1: C++ Objekt von Button.onClicked() Funktion aus ausrufen
    // TODO cppObject in QML zur Verfügung stellen

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 10
        spacing: 4
        Button {
            text: "Execute Function in Cpp"
            onClicked: {
                var result = "String from QML";
                //var result = cppObject.postMessage("String from QML");
                labelResult.text = result
            }
            onPressAndHold: {

            }
        }
        Label {
            id: labelResult
            text: ""
            width: 200
            wrapMode: Text.Wrap
        }
        Label {
            id: labelSignal
            text: ""
            width: 200
            wrapMode: Text.Wrap
        }
        // Schritt 2: Funktion von C++ Objekt aus aufrufen und an QML Funktion übergeben
        // TODO Connections Element
        //      Wenn Signal von cppObject "sendSignalToQML" aufgerufen wird, soll in QML eine Log-Ausgabe und Text gesetzt werden.

        Rectangle {
            width: 80
            height: 5
            color: "darkgrey"
        }

        // *** C++ Klasse definiert ein instanzierbares QML Element  ***//

        // TODO Message mit id: myMessage1 hier instazieren

        Button {
            text: "Get Author name from Message"
            onClicked: {
                messageResult.text = "myMessage1.author"
            }
        }
        Label {
            id: messageResult
            text: ""
            width: 200
            wrapMode: Text.Wrap
        }
        Label {
            id: messageWithPropertyBinding
            text: "myMessage1.author" + "\n" + "myMessage1.creationDate"
            width: 200
            wrapMode: Text.Wrap
        }

        // TODO myMessage2 instanzieren und author mit "Kevin" belegen und creationDate neu setzen


        Label {
            id: message2WithPropertyBinding
            text: "myMessage2.author" + "\n" + "myMessage2.creationDate"
            width: 200
            wrapMode: Text.Wrap
        }
        Rectangle {
            width: 80
            height: 5
            color: "darkgrey"
        }

        // *** C++ Klasse definiert ein Singleton QML Element  ***//

        // TODO Singleton Theme zur Verfügung stellen

        Label {
            id: themecolor
            text: "Theme color is: " + "Theme.color"
            width: 200
            wrapMode: Text.Wrap
        }
        Rectangle {
            width: 80
            height: 50
            //color: Theme.color
        }

    }
}
