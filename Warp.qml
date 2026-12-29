import QtQuick
import Quickshell
import Quickshell.Io

IconTextButton {
    id: root

    property bool connected: false

    icon: "󰌆"
    text: connected ? "On" : "Off"

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["warp-cli", connected ? "disconnect" : "connect"])
                break
        }
    }

    TextTooltip {
        target: root
        text: `Cloudflare WARP ${connected ? "Connected" : "Disconnected"}`
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: statusProcess.running = true
    }

    Process {
        id: statusProcess
        command: ["warp-cli", "status"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                root.connected = /Status update:\s*Connected\b/.test(text)
            }
        }
    }
}

