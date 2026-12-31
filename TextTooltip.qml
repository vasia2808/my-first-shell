import QtQuick

Tooltip {
    id: root

    required property string text
    property int maxLength: 70

    function wrap(text, maxLength) {
        const regex = new RegExp(`(?![^\\n]{1,${maxLength}}$)([^\\n]{1,${maxLength}})\\s`, 'g');
        return text.replace(regex, '$1\n');
    }

    wantPopup: target.containsMouse && text

    Text {
        text: wrap(root.text, maxLength)
        color: Theme.foreground

        font {
            family: Theme.fontFamilyPropo
            pixelSize: Theme.fontSize
        }
    }
}

