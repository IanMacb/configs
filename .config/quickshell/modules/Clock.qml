import QtQuick
// import qs.bar.widgets.calendar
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
        }

        Text {
            id: timeLabel

            text: Time.time
            color: Theme.blue2
            font: Theme.font
        }

        Text {
            id: zoneLabel

            text: Time.zone
            color: Theme.green
            font: Theme.font
        }

    }
}
