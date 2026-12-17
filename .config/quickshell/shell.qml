//@ pragma IconTheme Papirus
//@ pragma UseQApplication

import Quickshell
import QtQuick
import Quickshell.Hyprland
import Quickshell.Wayland
import "modules"


ShellRoot {
    id: root

    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            id: topBar

            required property var modelData
            screen: modelData

            // --- Fullscreen Detection Logic ---
            readonly property HyprlandMonitor monitor: Hyprland.monitorFor(screen)
            // readonly property var toplevel: ToplevelManager.activeToplevel
            // visible: topLevel ? toplevel.fullscreen : true
            visible: !FullscreenState.isFullscreen(monitor)

            signal closeAllPopups()

            // Connections {
            //     target: 
            //     function onOpened() {
            //         // console.log("heard")
            //         topBar.closeAllPopups()
            //     }
            // }

            // Listen to Hyprland events to close popups when focus changes
            Connections {
                target: Hyprland
                function onRawEvent(event) {
                    // Close popups when active window changes or layer closes
                    if (event.name === "activewindow" || event.name === "activewindowv2") {
                        topBar.closeAllPopups()
                    }
                }
            }

            // --- Layer Shell Configuration ---
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "quickshell-topbar"

            color: Theme.barbg
            implicitHeight: Theme.topBarHeight

            anchors {
                top: true
                left: true
                right: true
            }

            Workspaces {
                id: workspace

                targetMonitor: modelData.name

                anchors {
                    left: parent.left
                    leftMargin: Theme.barMargin
                    verticalCenter: parent.verticalCenter
                }
            }

            Clock {
                id: clockModule

                anchors {
                    horizontalCenter: parent.horizontalCenter
                    verticalCenter: parent.verticalCenter
                }
            }

            Row {
                id: systemIcons

                anchors {
                    right: parent.right
                    rightMargin: Theme.barMargin
                    verticalCenter: parent.verticalCenter
                }

                spacing: 2

                Media {}

                Volume {}

                Brightness {}

                Bluetooth {}

                Network {}

                Battery {}
            }
            Rectangle {
                anchors {
                    verticalCenter: parent.verticalCenter
                    right: parent.right
                }
                implicitHeight: Theme.topBarHeight
                implicitWidth: 5
                color: Theme.grey1
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    propagateComposedEvents: true
                    preventStealing: true
                    cursorShape: Qt.PointingHandCursor
                    // onPressed: icon.scale = 1.2
                    // onReleased: icon.scale = 1.0
                    // onClicked: changePopup()
                }
            }
            // Click overlay to close popups - sits on top but propagates clicks
            // MouseArea {
            //     anchors.fill: parent
            //     propagateComposedEvents: true
            //     onClicked: (mouse) => {
            //         topBar.closeAllPopups()
            //         mouse.accepted = false
            //     }
            // }
            PopupWindow {
                id: popup

                property bool isOpen: false
                visible: isOpen

                property string tgt: ""
                property var position: [0, 0]
                property var size: [Theme.moduleHeight, Theme.moduleWidth]

                anchor {
                    window: topBar
                    rect.x: position[0]
                    rect.y: position[1]
                    adjustment: PopupAdjustment.None
                    edges: Edges.Top | Edges.Right
                    gravity: Edges.Bottom | Edges.Left
                }
                implicitHeight: size[0]
                implicitWidth: size[1]
                color: Theme.barbg

                Loader {
                    id: popupLoader
                    anchors.fill: parent
                }

                function setCloseTimer(b) {
                    closeTimer.running = b
                }

                Timer {
                    id: closeTimer
                    interval: 1500
                    repeat: false
                    running: false
                    onTriggered: popup.isOpen = false
                }
                // converto to hover handler?
                MouseArea {
                    anchors.fill: parent
                    z: -1.0
                    hoverEnabled: true
                    // propagateComposedEvents: true
                    // preventStealing: true
                    onEntered: popup.setCloseTimer(false)
                    onExited: popup.setCloseTimer(true)
                }

                HyprlandFocusGrab {
                    id: focusGrab
                    windows: [popup, topBar]
                    active: popup.isOpen
                    onCleared: popup.isOpen = false
                }
            }
        }
    }
}