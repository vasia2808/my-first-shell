import QtQuick
import Quickshell
import Quickshell.Widgets

PopupWindow {
    required property QsWindow window
    required property Item related
    required property string text
    required property bool wantPopup

    function wrapText(text, maxWidth) {
        const regex = new RegExp(`(?![^\\n]{1,${maxWidth}}$)([^\\n]{1,${maxWidth}})\\s`, 'g');
        return text.replace(regex, '$1\n');
    }

    id: root

    anchor.window: window
    anchor.rect.x: (related.x + related.width / 2) - implicitWidth / 2
    anchor.rect.y: related.height + 3
    
    implicitWidth: box.implicitWidth
    implicitHeight: box.implicitHeight

    color: "transparent"

    WrapperRectangle {
        id: box

        leftMargin: Theme.padding
        rightMargin: Theme.padding
        topMargin: 6
        bottomMargin: 6

        radius: Theme.borderRadius
        color: Theme.tooltipBackground

        Text {
            color: Theme.foreground
            text: wrapText(root.text, 70)
        }
    }

    onWantPopupChanged: {
        if (wantPopup) {
            openTimer.restart()
        } else {
            openTimer.stop()
            root.visible = false
        }
    }

    Timer {
        id: openTimer
        interval: 400

        onTriggered: {
            root.visible = true
        }
    }
}

