import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Bluetooth
import ".."

Module {
    id: root

    readonly property var btAdapter: Bluetooth.defaultAdapter ?? (Bluetooth.adapters?.values?.[0] ?? null)
    readonly property bool btPowered: btAdapter?.enabled ?? false
    readonly property int btConnectedCount: (btAdapter?.devices?.values ?? []).filter(d => d.connected).length
    readonly property color iconColor: !btPowered ? Theme.white1 : (btConnectedCount > 0 ? Theme.white1 : Theme.white1)
    property string iconIcon: getIcon()
    function getIcon() {
        if (!btPowered) return "󰂲";
        return btConnectedCount > 0 ? "󰂱" : "";
    }

    // panel
    panelSize: [Theme.moduleHeight, Theme.moduleWidth]
    panelPosition: [screen.width, Theme.topBarHeight]
    panelSource: Component {
        Text {
            text: "bluetooth!"
            font: Theme.font
            color: Theme.iconcl
        }
    }
}