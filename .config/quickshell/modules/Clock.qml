import QtQuick
import Quickshell
import ".."


Item {
    id: clockModule

    readonly property string date: Qt.formatDateTime(clock.date, "dddd d MMM yyyy")
    readonly property string time: Qt.formatDateTime(clock.date, "h:mm:ss")
    readonly property string zone: Qt.formatDateTime(clock.date, "t")
    // Reactive clock source tracking seconds.
    
    function changePopup(m) {
        popupLoader.sourceComponent = m.panelSource
        popup.position = m.panelPosition

        if (popup.tgt !== m.toString()) {
            popup.tgt = m.toString()
            popup.isOpen = true
            return
        }
        popup.isOpen = !popup.isOpen
    }
    
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    Row {
        anchors.centerIn: parent
        spacing: 10

        Text {
            id: dateLabel

            text: date
            color: Theme.blue4
            font: Theme.font

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                // onPressed: dateLabel.scale = 1.2
                // onReleased: dateLabel.scale = 1.0
                onClicked: changePopup(parent)
            }
            property var panelPosition: [(screen.width + Theme.moduleWidth) / 2, Theme.topBarHeight]
            property var panelSource: Component {
                Text {
                    text: "calendar!"
                    font: Theme.font
                    color: Theme.iconcl
                }
            }
        }

        Text {
            id: timeLabel

            text: time
            color: Theme.blue2
            font: Theme.font
        }

        Text {
            id: zoneLabel

            text: zone
            color: Theme.green
            font: Theme.font
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                // onPressed: dateLabel.scale = 1.2
                // onReleased: dateLabel.scale = 1.0
                onClicked: changePopup(parent)
            }
            property var panelPosition: [(screen.width + Theme.moduleWidth) / 2, Theme.topBarHeight]
            property var panelSource: Component {
                Text {
                    text: "timeZone!"
                    font: Theme.font
                    color: Theme.iconcl
                }
            }
        }

    }

}
