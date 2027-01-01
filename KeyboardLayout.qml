import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

IconTextButton {
    id: root

    readonly property var layouts: ({
        "English (US)": "EN",
        "Russian": "RU",
        "Ukrainian": "UA"
    })

    property string activeLayout: Object.keys(layouts)[0]

    function changeLayout(direction) {
        Quickshell.execDetached(["hyprctl", "switchxkblayout", "current", direction])
    }

    icon: "󰌌"
    text: layouts[activeLayout] ?? activeLayout

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            switch (event.name) {
                case "activelayout":
                    const [keyboard, layout] = event.parse(2)
                    activeLayout = layout
                    break
            }
        }
    }

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                root.changeLayout("next")
                break

            case Qt.RightButton:
                root.changeLayout("prev")
                break

            case Qt.ForwardButton:
                root.changeLayout("next")
                break

            case Qt.BackButton:
                root.changeLayout("prev")
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y === 0) {
            return
        }

        root.changeLayout(wheel.angleDelta.y > 0 ? "next" : "prev")
    }

    TextTooltip {
        target: root
        text: root.activeLayout
    }
}

