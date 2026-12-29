import QtQuick
import Quickshell
import Quickshell.Services.Mpris

IconTextButton {
    readonly property var icons: ({
        [MprisPlaybackState.Playing]: "",
        [MprisPlaybackState.Paused]: "",
        [MprisPlaybackState.Stopped]: ""
    })

    readonly property int maxLength: 57

    property list<MprisPlayer> players: []

    readonly property MprisPlayer activePlayer: players[players.length - 1] ?? null
    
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
                if (modelData !== root.activePlayer) {
                    const index = root.players.indexOf(modelData)
                    root.players.push(...root.players.splice(index, 1))
                }
            }
        }
    }

    id: root

    icon: root.icons[root.activePlayer?.playbackState] ?? ""

    text: {
        let title = root.activePlayer?.trackTitle || "Unknown Title"

        if (title.length > maxLength) {
            title = `${title.slice(0, maxLength - 1)}…`
        }

        return title
    }

    visible: root.activePlayer !== null

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                if (root.activePlayer.canTogglePlaying) {
                    root.activePlayer.togglePlaying()
                }

                break

            case Qt.RightButton:
                Quickshell.execDetached(["sh", "-c", "pkill rmpc || alacritty -e rmpc"])
                break

            case Qt.ForwardButton:
                if (root.activePlayer.canGoNext) {
                    root.activePlayer.next()
                }

                break

            case Qt.BackButton:
                if (root.activePlayer.canGoPrevious) {
                    root.activePlayer.previous()
                }

                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y > 0 && root.activePlayer.canGoNext)
            root.activePlayer.next()
        else if (wheel.angleDelta.y < 0 && root.activePlayer.canGoPrevious)
            root.activePlayer.previous()
    }

    Tooltip {
        readonly property string text: {
            const artist = root.activePlayer?.trackArtist
            const album = root.activePlayer?.trackAlbum
            const separator = artist && album ? " - " : ""

            return artist + separator + album
        }

        function wrapText(text, maxWidth) {
            const regex = new RegExp(`(?![^\\n]{1,${maxWidth}}$)([^\\n]{1,${maxWidth}})\\s`, 'g');
            return text.replace(regex, '$1\n');
        }

        id: tooltip
        wantPopup: root.containsMouse && text

        Text {
            color: Theme.foreground
            text: tooltip.wrapText(tooltip.text, 70)
        }
    }
}

