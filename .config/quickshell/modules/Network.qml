import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import ".."

Module {
    id: root

    property var wifiDevice: Networking.devices.values.find(d => d.type === DeviceType.Wifi)
    property var active: wifiDevice ? wifiDevice.networks.values.find(n => n.connected) : null
    readonly property bool ethernetConnected: active.some(dev => dev.networks === undefined && dev.connected)
    readonly property color iconColor: (active) ? Theme.white1 : Theme.yellow
    property string iconIcon: getIcon()
    function getIcon() {
        if (active) {
            const s = active.signalStrength ?? 0;
            if (s >= 0.8) return "󰤨";
            if (s >= 0.6) return "󰤥";
            if (s >= 0.4) return "󰤢";
            if (s > 0.2) return "󰤟";
            return "󰤯";
        }
        return "󰤮";
        if (ethernetConnected) return "󰈀";
    }

    // panel
    panelSize: [Theme.moduleHeight, Theme.moduleWidth]
    panelPosition: [screen.width, Theme.topBarHeight]
    panelSource: Component {
        Text {
            text: "network!"
            font: Theme.font
            color: Theme.iconcl
        }
    }
}