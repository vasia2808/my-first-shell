import QtQuick
import Quickshell
import Quickshell.Widgets

PopupWindow {
    required property Item related
    required property bool wantPopup

    id: root

    anchor {
        item: related
        edges: Edges.Bottom
        gravity: Edges.Bottom
        margins.bottom: -3
    }
    
    implicitWidth: box.implicitWidth
    implicitHeight: box.implicitHeight

    color: "transparent"

    default property alias content: box.data

    WrapperRectangle {
        id: box

        leftMargin: Theme.padding
        rightMargin: Theme.padding
        topMargin: 6
        bottomMargin: 6

        radius: Theme.borderRadius
        color: Theme.tooltipBackground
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

