import QtQuick
import Quickshell
import ".."

Rectangle {

    anchors.verticalCenter: parent.verticalCenter
    implicitHeight: Theme.topBarHeight
    implicitWidth: Theme.iconWidth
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

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top 
        implicitHeight: 3
        implicitWidth: parent.implicitWidth
        color: barColor
    }
}