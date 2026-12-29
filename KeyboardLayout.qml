import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

IconTextButton {
    readonly property var layouts: ({
        "English (US)": "EN",
        "Russian": "RU",
        "Ukrainian": "UA"
    })

    property string mainKeyboard: ""
    property string activeLayout: ""

    function changeLayout(direction) {
        Quickshell.execDetached(["hyprctl", "switchxkblayout", root.mainKeyboard, direction])
    }

    id: root

    icon: "󰌌"
    text: layouts[activeLayout] ?? ""

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            switch (event.name) {
                case "activelayout":
                    const [keyboard, layout] = event.parse(2)

                    if (keyboard === mainKeyboard) {
                        activeLayout = layout
                    }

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
        if (wheel.angleDelta.y > 0) {
            root.changeLayout("next")
        } else if (wheel.angleDelta.y < 0) {
            root.changeLayout("prev")
        }
    }

    TextTooltip {
        target: root
        text: root.activeLayout
    }

    Process {
        command: ["hyprctl", "-j", "devices"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                const parsed = JSON.parse(text)
                const keyboards = parsed.keyboards ?? []
                const mainKeyboard = keyboards.find((k) => k.main)

                if (mainKeyboard) {
                    root.mainKeyboard = mainKeyboard.name
                    root.activeLayout = mainKeyboard.active_keymap
                }
            }
        }
    }
}

