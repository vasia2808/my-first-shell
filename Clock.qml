import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

IconTextButton {
    id: root

    icon: "󰥔"
    text: Qt.formatTime(clock.date, "hh:mm")

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                calendar.resetMonth()
                break

            case Qt.ForwardButton:
                calendar.nextMonth()
                break

            case Qt.BackButton:
                calendar.previousMonth()
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y > 0)
            calendar.nextMonth()
        else if (wheel.angleDelta.y < 0)
            calendar.previousMonth()
    }

    Tooltip {
        wantPopup: root.containsMouse

        Calendar {
            id: calendar
            date: clock.date
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}

