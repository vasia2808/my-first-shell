import QtQuick
import Quickshell
import Quickshell.Widgets

PopupWindow {
    required property Item target
    property bool wantPopup: target.containsMouse

    default property alias content: box.data

    id: root

    anchor {
        item: target
        edges: Edges.Bottom
        gravity: Edges.Bottom
        margins.bottom: -3
    }
    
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

