import QtQuick
import Quickshell
import qs.services
import qs.config

Item {
    id: root

    Row {
        anchors.centerIn: parent
        spacing: 10

        Text {
            id: dateLabel

            text: Time.date
            color: Theme.blue4
            font: Theme.font

            MouseArea {
                id: mouseDate
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                // onClicked: getClicked()
            }
        }

        Text {
            id: timeLabel

            text: Time.time
            color: Theme.blue2
            font: Theme.font

            MouseArea {
                id: mouseTime
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                // onClicked: getClicked()
            }
        }

        Text {
            id: zoneLabel

            text: Time.zone
            color: Theme.green
            font: Theme.font

            MouseArea {
                id: mouseZone
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                // onClicked: getClicked()
            }
        }

    }

    // CalendarWidget {
    //     id: calendarWidget

    //     visible: false
    // }

}
