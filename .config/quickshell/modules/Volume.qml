import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import ".."

Module {
    id: volumeWidget
    property var volumeWidget: volumeWidget

    readonly property var activeSink: Pipewire.defaultAudioSink
    readonly property bool isMuted: activeSink?.audio?.muted ?? true
    readonly property real volumeLevel: activeSink?.audio?.volume ?? 0.0
    
    readonly property color iconColor: Theme.iconcl
    property string iconIcon: getIcon()
    function getIcon() {
        if (isMuted) return "";
        if (volumeLevel >= 0.66) return "";
        if (volumeLevel >= 0.33) return "";
        if (volumeLevel > 0 ) return "";
        return "";
    }
    
    PwObjectTracker {
        objects: volumeWidget.activeSink ? [volumeWidget.activeSink] : []
    }

    panelSize: [Theme.moduleHeight, Theme.moduleWidth]
    panelPosition: [screen.width, Theme.topBarHeight]
    panelSource: Component {
        Text {
            text: "volume!"
            font: Theme.font
            color: Theme.iconcl
        }
    }
}