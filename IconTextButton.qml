import QtQuick
import QtQuick.Layouts

ButtonBase {
    id: root

    required property string icon
    required property string text

    RowLayout {
        spacing: 0

        Text {
            text: `${root.icon} `
            color: Theme.accent

            font {
                family: Theme.fontFamilyPropo
                pixelSize: Theme.fontSize
            }
        }

        Text {
            text: root.text
            color: Theme.foreground

            font {
                family: Theme.fontFamilyPropo
                pixelSize: Theme.fontSize
            }
        }
    }
}

