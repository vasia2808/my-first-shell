import QtQuick

Tooltip {
    required property string text
    id: root

    Text {
        text: root.text
        color: Theme.foreground

        font {
            family: Theme.fontFamilyPropo
            pixelSize: Theme.fontSize
        }
    }
}

