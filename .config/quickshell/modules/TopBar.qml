import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.services
import qs.config

Variants {
    id: root

    model: Quickshell.screens

    delegate: PanelWindow {
        id: topBar

        required property var modelData
        // --- Fullscreen Detection Logic ---
        readonly property HyprlandMonitor monitor: Hyprland.monitorFor(screen)
        // readonly property var toplevel: ToplevelManager.activeToplevel

        function f() {console.log("abc")}
        
        
        screen: modelData
        // --- Layer Shell Configuration ---
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "quickshell-topbar"
        // visible: !monitor.activeWorkspace.hasFullscreen
        visible: !monitor.activeWorkspace.hasFullscreen
        color: '#cc000000'
        implicitHeight: Layout.topBarHeight

        // --- Geometry & Positioning ---
        anchors {
            top: true
            left: true
            right: true
        }

        // --- Core Modules ---
        Workspaces {
            id: workspaceModule

            targetMonitor: modelData.name

            anchors {
                left: parent.left
                leftMargin: Layout.barMargin
                verticalCenter: parent.verticalCenter
            }
        }

        Clock {
            id: clockModule

            anchors.centerIn: parent

            // Text {

            //     // property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1 + monitorCorrectinonFactor)

            //     anchors.verticalCenter: parent.verticalCenter
            //     // anchors.right: parent.right
            //     // anchors.centerIn: parent
            //     text: monitor.activeWorkspace.toplevels.values.find(w => w.fullscreen).title
            //     color: Theme.white1
            //     font: Theme.font
            // }
        }

        // SystemTray {
        //     id: statusModule

        //     windowHandle: mainBar

        //     anchors {
        //         right: commandCenterModule.left
        //         rightMargin: Layout.barMargin
        //         verticalCenter: parent.verticalCenter
        //     }

        // }

        System {
            id: systemModule

            anchors {
                right: parent.right
                rightMargin: Layout.barMargin
                verticalCenter: parent.verticalCenter
            }

        }

    }

}
