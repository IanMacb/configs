import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import ".."

Item {
    id: root
    implicitHeight: Theme.topBarHeight
    implicitWidth: Theme.iconWidth
    // Layout.rightMargin: 8

    required property var topBar
    // property int popupWidth: 200
    // property int popupHeight: 150
    // property int popupXOffset: 200
    property bool moduleOpen: false
    // property string stemAlignment: "center"  // "left", "center", or "right"
    property alias popupContent: popupLoader.sourceComponent

    signal opened()

    default property alias iconContent: iconContainer.data

    // function setOpen(b) {
    //     moduleOpen = b
    // }

    function setCloseTimer(b) {
        closeTimer.running = b
    }

    Timer {
        id: closeTimer
        interval: 1200
        repeat: false
        running: false
        onTriggered: moduleOpen = false
    }

    Connections {
        target: topBar
        function onCloseAllPopups() {
            moduleOpen = false
        }
    }

    // icon container
    Rectangle {
        id: iconContainer
        anchors.centerIn: parent
        anchors.fill: parent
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
            onClicked: {
                moduleOpen = !moduleOpen
                if (moduleOpen) {
                    root.opened()
                }
            }
        }
    }

    HyprlandFocusGrab {
        id: focusGrab
        windows: [popup]
        active: moduleOpen
        onCleared: moduleOpen = false
    }

    // modulewindow
    PopupWindow {
        id: popup
        visible: moduleOpen
        anchor.window: topBar
        anchor.rect.x: 1920 - Theme.moduleWidth
        anchor.rect.y: Theme.topBarHeight
        implicitWidth: Theme.moduleWidth
        implicitHeight: Theme.moduleHeight
        color: "transparent"

        // Main card with notch corners
        Rectangle {
            id: moduleWindow

            anchors.fill: parent
            implicitWidth: parent.implicitWidth
            implicitHeight: parent.implicitHeight
            radius: 4

            color: Theme.grey00
        }
        // Canvas {
        //     id: cardRect
        //     anchors.fill: parent

        //     property int rawStemWidth: iconContainer.width + 16
        //     property int stemWidth: Math.min(rawStemWidth, width - 60)  // ensure room for notch corners
        //     property int stemHeight: 12
        //     property int notchRadius: 10
        //     property int cardRadius: 12

        //     onStemWidthChanged: requestPaint()

        //     onPaint: {
        //         var ctx = getContext("2d")
        //         ctx.reset()
        //         ctx.fillStyle = Theme.colBg

        //         var sw = stemWidth
        //         var sh = stemHeight
        //         var nr = notchRadius
        //         var r = cardRadius
        //         var w = width
        //         var h = height

        //         // Calculate stem center based on alignment
        //         var cx
        //         if (root.stemAlignment === "right") {
        //             cx = w - sw/2 - 10
        //         } else if (root.stemAlignment === "left") {
        //             cx = sw/2 + 10
        //         } else {
        //             cx = w / 2
        //         }

        //         var stemLeft = cx - sw/2
        //         var stemRight = cx + sw/2

        //         ctx.beginPath()
        //         ctx.moveTo(stemLeft + r, 0)
        //         ctx.lineTo(stemRight - r, 0)
        //         ctx.arcTo(stemRight, 0, stemRight, r, r)
        //         ctx.lineTo(stemRight, sh - nr)
        //         ctx.arcTo(stemRight, sh, stemRight + nr, sh, nr)
        //         ctx.lineTo(w - r, sh)
        //         ctx.arcTo(w, sh, w, sh + r, r)
        //         ctx.lineTo(w, h - r)
        //         ctx.arcTo(w, h, w - r, h, r)
        //         ctx.lineTo(r, h)
        //         ctx.arcTo(0, h, 0, h - r, r)
        //         ctx.lineTo(0, sh + r)
        //         ctx.arcTo(0, sh, r, sh, r)
        //         ctx.lineTo(stemLeft - nr, sh)
        //         ctx.arcTo(stemLeft, sh, stemLeft, sh - nr, nr)
        //         ctx.lineTo(stemLeft, r)
        //         ctx.arcTo(stemLeft, 0, stemLeft + r, 0, r)
        //         ctx.closePath()
        //         ctx.fill()
        //     }
        // }

        MouseArea {
            anchors.fill: parent
        }

        Loader {
            id: popupLoader
            anchors.fill: parent
            anchors.topMargin: cardRect.stemHeight + 8
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            anchors.bottomMargin: 8
        }

        onVisibleChanged: {
            if (!visible) {
                moduleOpen = false
            }
        }
    }
}
