import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Mpris
import ".."

Module {
    id: mediaWidget

    // todo use filter to only access spotify

    property var player: Mpris.players.values[0]
    property string track: player.trackTitle
    property string artist: player.trackArtist

    property int textWidth: screen.width / 3

    property string textText: player.identity != "" ? track + " - " + artist : ""
    readonly property color iconColor: Theme.iconcl
    property string iconIcon: getIcon()
    // property list<string> iconSet: ["", "", ""]
    function getIcon() {
        if (player.desktopEntry === "") return ""
        if (player.playbackState === 0) return ""
        if (player.playbackState === 1) return ""
        if (player.playbackState === 2) return ""
    }

    Connections {
        target: player
        function onTrackChanged() {
            widgetText.opacity = 1.0
            showInfoTimer.running = true
        }
    }

    Timer {
        id: showInfoTimer
        interval: 5000
        repeat: false
        running: true
        // todo
        onTriggered: widgetText.opacity = 0.0
    }
    panelSize: [Theme.moduleHeight, Theme.moduleWidth]
    panelPosition: [screen.width, Theme.topBarHeight]
    panelSource: Component {
        Text {
            text: "media!"
            font: Theme.font
            color: Theme.iconcl
        }
    }
}