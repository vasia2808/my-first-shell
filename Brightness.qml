import QtQuick
import Quickshell
import Quickshell.Io

IconTextButton {
    id: root

    readonly property int step: 2

    readonly property string basePath: "/sys/class/backlight/"
    property list<string> devices: []
    readonly property string activeDevice: devices[0] ?? ""
    readonly property string devicePath: activeDevice ? basePath + activeDevice : ""

    readonly property int brightness: parseInt(brightnessFile.text()) || 0
    readonly property int maxBrightness: parseInt(maxFile.text()) || 0
    readonly property bool available: activeDevice !== "" && maxBrightness > 0
    readonly property int percent: available ? Math.round(brightness * 100 / maxBrightness) : 0

    function setBrightness(value) {
        if (!available) {
            return
        }

        const raw = Math.max(0, Math.min(maxBrightness, Math.round(value)))

        Quickshell.execDetached([
            "busctl", "call", "org.freedesktop.login1",
            "/org/freedesktop/login1/session/auto",
            "org.freedesktop.login1.Session", "SetBrightness",
            "ssu", "backlight", activeDevice, String(raw)
        ])
    }

    function setPercent(value) {
        setBrightness(maxBrightness * value / 100)
    }

    function changeBy(direction, step) {
        const delta = Math.max(1, Math.round(maxBrightness * step / 100))
        setBrightness(brightness + direction * delta)
    }

    icon: "󰃠"
    text: `${percent}%`
    visible: available

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                root.setPercent(0)
                break

            case Qt.MiddleButton:
                root.setPercent(50)
                break

            case Qt.RightButton:
                root.setPercent(100)
                break

            case Qt.ForwardButton:
                root.changeBy(1, 10)
                break

            case Qt.BackButton:
                root.changeBy(-1, 10)
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y !== 0) {
            root.changeBy(wheel.angleDelta.y > 0 ? 1 : -1, root.step);
        }
    }

    Process {
        running: true
        command: ["ls", "-1", root.basePath]

        stdout: StdioCollector {
            onStreamFinished: {
                root.devices = text.split("\n").filter((d) => d)
            }
        }
    }

    FileView {
        id: maxFile
        path: root.devicePath ? root.devicePath + "/max_brightness" : ""
    }

    FileView {
        id: brightnessFile
        path: root.devicePath ? root.devicePath + "/brightness" : ""
        watchChanges: true
        onFileChanged: reload()
    }

    Timer {
        interval: 60000
        running: root.available
        repeat: true
        onTriggered: brightnessFile.reload()
    }
}

