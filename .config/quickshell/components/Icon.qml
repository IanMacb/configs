import QtQuick
import Quickshell
import qs.config

// Text {
//     id: icon

//     // signal clicked
//     text: getIcon()
//     color: iconColor
//     font: Theme.font
//     // anchors.verticalCenter: parent.verticalCenter


//     Behavior on color { ColorAnimation { duration: 150 } }
//     Behavior on scale { NumberAnimation { duration: 50 } }


//     scale: mouse.pressed ? 1.2 : 1.0
    
//     MouseArea {
//         id: mouse
//         anchors.centerIn: parent
//         implicitHeight: topBar.implicitHeight
//         implicitWidth: parent.implicitWidth + 10
//         hoverEnabled: true
//         cursorShape: Qt.PointingHandCursor
//         onClicked: getClicked()
//     }
// }


Rectangle {
    id: root

    anchors.verticalCenter: parent.verticalCenter
    implicitHeight: topBar.implicitHeight
    implicitWidth: 30
    color: "transparent"
    Text {
        id: icon
        anchors.centerIn: parent
        text: getIcon()
        color: iconColor
        font: Theme.font
        scale: mouse.pressed ? 1.2 : 1.0

        Behavior on color { ColorAnimation { duration: 150 } }
        Behavior on scale { NumberAnimation { duration: 50 } }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            togglePanel()
        }
    }

    // Rectangle {
    //     anchors.horizontalCenter: parent.horizontalCenter
    //     anchors.top: parent.top 
    //     implicitHeight: 3
    //     implicitWidth: parent.implicitWidth
    //     color: barColor
    // }

}