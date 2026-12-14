import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import ".."

Item {
    id: root

    property var widgetContainer: widgetContainer
    property var widgetIcon: widgetIcon
    property var widgetText: widgetText
    property var popup: popup

    implicitHeight: Theme.topBarHeight
    implicitWidth: widgetContainer.width

    property bool moduleOpen: false
    property alias popupContent: popupLoader.sourceComponent

    signal opened()

    function setModule(b) {
        moduleOpen = b
        // popup.opacity = moduleOpen
    }

    function toggleModule() {
        setModule(!moduleOpen)
    }

    function setCloseTimer(b) {
        closeTimer.running = b
    }


    Timer {
        id: closeTimer
        interval: 1500
        repeat: false
        running: false
        onTriggered: setModule(false)
    }

    Connections {
        target: topBar
        function onCloseAllPopups() {
            setModule(false)
        }
    }

    HyprlandFocusGrab {
        id: focusGrab
        windows: [popup, topBar]
        active: moduleOpen
        onCleared: setModule(false)
    }

    // widget container
    Row {
        id: widgetContainer

        // signal closeOthers()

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
        // icon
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
                scale: mouse.pressed ? 1.2 : 1.0

                Behavior on color { ColorAnimation { duration: 150 } }
                Behavior on scale { NumberAnimation { duration: 30 } }
            }
            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: toggleModule()
            }
        }
    }

    // modulewindow
    PopupWindow {
        id: popup
        visible: moduleOpen
        anchor {
            window: topBar
            rect.x: 1920
            rect.y: Theme.topBarHeight
            adjustment: PopupAdjustment.None
            edges: Edges.Top | Edges.Right
            gravity: Edges.Bottom | Edges.Left
        }
        implicitWidth: Theme.moduleWidth
        implicitHeight: Theme.moduleHeight
        color: "transparent"

        // Behavior on opacity { NumberAnimation { duration: Anim.transition; easing.type: Anim.globalCurve; easing.overshoot: Anim.globalOvershoot; easing.amplitude: Anim.globalAmplitude; easing.period: Anim.globalPeriod } }

        Rectangle {
            id: moduleWindow

            anchors.fill: parent
            radius: 0
            color: Theme.barbg
            Loader {
                id: popupLoader
                anchors.fill: parent
            }
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onExited: setCloseTimer(true)
            onEntered: setCloseTimer(false)
        }


        onVisibleChanged: {
            if (!visible) {
                moduleOpen = false
            }
        }
    }
}
