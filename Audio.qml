import Quickshell
import Quickshell.Services.Pipewire

IconTextButton {
    id: root

    readonly property int volumeStep: 2

    readonly property list<PwNode> sinks: Pipewire.nodes.values.filter((n) => n.isSink && !n.isStream)
    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property int volume: Math.round((sink?.audio.volume ?? 0) * 100)
    readonly property bool muted: sink?.audio.muted ?? false

    function changeSink(direction=1) {
        const current = root.sinks.indexOf(sink)
        const next = (current + direction + root.sinks.length) % root.sinks.length

        Pipewire.preferredDefaultAudioSink = root.sinks[next]
    }

    PwObjectTracker {
        objects: root.sinks
    }

    icon: muted ? "" : ""
    text: `${volume}%`

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["sh", "-c", "pkill -x pavucontrol || pavucontrol"])
                break

            case Qt.MiddleButton:
                sink.audio.muted = !muted
                break

            case Qt.RightButton:
                changeSink()
                break

            case Qt.ForwardButton:
                changeSink(1)
                break

            case Qt.BackButton:
                changeSink(-1)
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y === 0) {
            return
        }

        const current = root.sink.audio.volume
        const next = current + wheel.angleDelta.y / 120 * volumeStep / 100

        root.sink.audio.volume = Math.max(0, Math.min(Math.max(1, current), next))
    }

    TextTooltip {
        target: root
        text: root.sink?.nickname ?? ""
    }
}

