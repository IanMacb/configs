import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import ".."

Item {
    id: root

    // vars out
    property var widgetContainer: widgetContainer
    property var widgetIcon: widgetIcon
    property var widgetText: widgetText

    // vars in
    property var panelSource: null
    property var panelPosition: null

    implicitHeight: Theme.topBarHeight
    implicitWidth: widgetContainer.width

    function changePopup() {
        popupLoader.sourceComponent = panelSource
        popup.position = panelPosition

        if (popup.tgt !== root.toString()) {
            popup.tgt = root.toString()
            popup.isOpen = true
            return
        }
        popup.isOpen = !popup.isOpen
    }

    Row {
        id: widgetContainer

        spacing: Theme.iconSpacing

        // optional text
        Text {
            id: widgetText

            anchors.verticalCenter: parent.verticalCenter

            text: textText || ""
            color: Theme.blue1
            font: Theme.font
            horizontalAlignment: Text.AlignRight
            elide: Text.ElideRight
            width: textWidth

            Behavior on opacity { NumberAnimation { duration: 500 } }

        }

        Rectangle {
            id: widgetIcon

            implicitHeight: Theme.topBarHeight
            implicitWidth: Theme.iconWidth

            color: "transparent"

            Text {
                id: icon
                anchors.centerIn: parent
                text: iconIcon
                color: iconColor
                font: Theme.font

                Behavior on color { ColorAnimation { duration: 150 } }
                Behavior on scale { NumberAnimation { duration: 30 } }
            }
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                // propagateComposedEvents: true
                // preventStealing: true
                cursorShape: Qt.PointingHandCursor
                onPressed: icon.scale = 1.2
                onReleased: icon.scale = 1.0
                onClicked: changePopup()
            }
        }
    }
}
