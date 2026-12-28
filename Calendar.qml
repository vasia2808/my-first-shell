import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

ColumnLayout {
    property date date: new Date()
    property date monthDate: resetMonth()

    readonly property int year: monthDate.getFullYear()
    readonly property int month: monthDate.getMonth()

    readonly property int firstDay: {
        const day = new Date(year, month, 1).getDay()
        return (day + 6) % 7
    }

    readonly property int daysInMonth:
        new Date(year, month + 1, 0).getDate()


    readonly property string monthName: {
        const names = [
            "January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December"
        ]

        return names[month]
    }

    function previousMonth() {
        monthDate = new Date(year, month - 1, 1)
    }

    function nextMonth() {
        monthDate = new Date(year, month + 1, 1)
    }

    function resetMonth() {
        monthDate = Qt.binding(function() { return date })
    }

    spacing: 2

    Text {
        text: `${monthName} ${year}`
        color: "#ffead3"

        font {
            family: Theme.fontFamilyPropo
            pixelSize: 13
            bold: true
        }
    }

    RowLayout {
        spacing: 8

        Repeater {
            model: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]

            Text {
                required property string modelData

                text: modelData
                color: "#ffcc66"

                font {
                    family: Theme.fontFamilyPropo
                    pixelSize: 13
                    bold: true
                }
            }
        }
    }

    GridLayout {
        id: days
        columns: 7

        rowSpacing: 2
        columnSpacing: 8

        Repeater {
            model: daysInMonth + firstDay

            WrapperRectangle {
                required property int index

                readonly property int day:
                    index - firstDay + 1

                readonly property bool valid:
                    day >= 1 && day <= daysInMonth

                readonly property bool today:
                    day === date.getDate() &&
                    month === date.getMonth() &&
                    year === date.getFullYear()

                color: "transparent"
                resizeChild: false

                Text {
                    text: parent.valid ? String(parent.day).padStart(2, " ") : ""
                    color: parent.today ? Theme.accent : Theme.foreground

                    font {
                        family: Theme.fontFamilyPropo
                        pixelSize: 13
                        bold: parent.today
                    }
                }
            }
        }
    }
}

