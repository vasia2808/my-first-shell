import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

WrapperMouseArea {
    id: root
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.ForwardButton | Qt.BackButton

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


    WrapperRectangle {
        leftMargin: Theme.padding
        rightMargin: Theme.padding

        color: root.containsMouse ? Theme.hoverBackground : "transparent"
        radius: Theme.borderRadius
    
        RowLayout {
            spacing: 0

            Text {
                text: "󰥔 "
                color: Theme.accent
    
                font {
                    family: Theme.fontFamilyPropo
                    pixelSize: Theme.fontSize
                }
            }

            Text {
                text: Qt.formatTime(clock.date, "hh:mm")
                color: Theme.foreground
    
                font {
                    family: Theme.fontFamilyPropo
                    pixelSize: Theme.fontSize
                }
            }
        }
    }

    Tooltip {
        related: root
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

