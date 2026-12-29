import QtQuick
import Quickshell
import ".."


Item {
    id: clockModule

    implicitWidth: container.width

    readonly property string date: Qt.formatDateTime(clock.date, "dddd d MMM yyyy")
    readonly property string time: Qt.formatDateTime(clock.date, "h:mm:ss")
    readonly property string zone: Qt.formatDateTime(clock.date, "t")
    // Reactive clock source tracking seconds.
    
    function changePopup(m) {
        popupLoader.sourceComponent = m.panelSource
        popup.position = m.panelPosition
        popup.size = m.panelSize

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
        id: container
        anchors.verticalCenter: parent.verticalCenter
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
                onClicked: changePopup(parent)
            }
            property var panelSize: [Theme.moduleHeight, Theme.moduleWidth]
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

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: changePopup(parent)
            }
            property var panelSize: [Theme.moduleHeight, Theme.moduleWidth]
            property var panelPosition: [(screen.width + Theme.moduleWidth) / 2, Theme.topBarHeight]
            property var panelSource: Component {
                Text {
                    text: "time!"
                    font: Theme.font
                    color: Theme.iconcl
                }
            }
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
                onClicked: changePopup(parent)
            }
            property var panelSize: [Theme.moduleHeight, Theme.moduleWidth/4]
            property var panelPosition: [(screen.width + Theme.moduleWidth) / 2, Theme.topBarHeight]
            property var panelSource: Component {
                Row {
                    topPadding: 10
                    Column {
                        spacing: 10
                        Repeater {
                            model: ["AST", "EST", "CST", "MST", "PST"]
                            Rectangle {
                                required property int index
                                required property string modelData
                                implicitHeight: 30
                                implicitWidth: 50
                                radius : 4
                                color: zone === modelData ? Theme.blue3 : "transparent"
                                Behavior on color { ColorAnimation { duration: 150 } }
                                
                                MouseArea {  
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    // onClicked: setPowerProfile(index)
                                }
                                Text {
                                    anchors.centerIn: parent
                                    color: Theme.white1
                                    font: Theme.font
                                    text: modelData
                                }
                            }
                        }
                    }
                    Column {
                        spacing: 10
                        Repeater {
                            model: ["ADT", "EDT", "CDT", "MDT", "PDT"]
                            Rectangle {
                                required property int index
                                required property string modelData
                                implicitHeight: 30
                                implicitWidth: 50
                                radius : 4
                                color: zone === modelData ? Theme.blue3 : "transparent"
                                Behavior on color { ColorAnimation { duration: 150 } }
                                
                                MouseArea {  
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    // onClicked: setPowerProfile(index)
                                }
                                Text {
                                    anchors.centerIn: parent
                                    color: Theme.white1
                                    font: Theme.font
                                    text: modelData
                                }
                            }
                        }
                        Text {
                            // anchors.centerIn: parent
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: Theme.white1
                            font: Theme.font
                            text: "ZULU"
                        }
                    }
                }
            }
        }

    }

}
