pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Mpris

Singleton {
    id: root

    property list<MprisPlayer> players: []
    readonly property MprisPlayer activePlayer: players[players.length - 1] ?? null

    function togglePlaying() {
        if (!activePlayer?.canTogglePlaying) {
            return
        }

        activePlayer.togglePlaying()
    }

    function next() {
        if (!activePlayer?.canGoNext) {
            return
        }

        activePlayer.next()
    }

    function previous() {
        if (!activePlayer?.canGoPrevious) {
            return
        }

        activePlayer.previous()
    }

    Instantiator {
        model: Mpris.players

        Connections {
            required property MprisPlayer modelData
            target: modelData

            Component.onCompleted: {
                root.players.push(modelData)
            }

            Component.onDestruction: {
                const index = root.players.indexOf(modelData)
                root.players.splice(index, 1)
            }

            function onIsPlayingChanged() {
                if (modelData === root.activePlayer) {
                    return
                }

                const index = root.players.indexOf(modelData)
                root.players.push(...root.players.splice(index, 1))
            }
        }
    }

    GlobalShortcut {
        name: "mediaTogglePlaying"
        description: "Play/pause"
        onPressed: root.togglePlaying()
    }

    GlobalShortcut {
        name: "mediaNext"
        description: "Next track"
        onPressed: root.next()
    }

    GlobalShortcut {
        name: "mediaPrevious"
        description: "Previous track"
        onPressed: root.previous()
    }
}

