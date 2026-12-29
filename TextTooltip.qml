import QtQuick

Tooltip {
    id: root
    required property string text

    Text {
        text: root.text
        color: Theme.foreground

        font {
            family: Theme.fontFamilyPropo
            pixelSize: Theme.fontSize
        }
    }
}

