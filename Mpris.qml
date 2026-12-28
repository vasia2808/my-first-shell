import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Mpris


WrapperMouseArea {
    readonly property var icons: ({
        [MprisPlaybackState.Playing]: "",
        [MprisPlaybackState.Paused]: "",
        [MprisPlaybackState.Stopped]: ""
    })

    readonly property int maxLength: 57

    property list<MprisPlayer> players: []

    readonly property MprisPlayer activePlayer: players[players.length - 1] ?? null
        function wrapText(text, maxWidth) {
        const regex = new RegExp(`(?![^\\n]{1,${maxWidth}}$)([^\\n]{1,${maxWidth}})\\s`, 'g');
        return text.replace(regex, '$1\n');
    }

    readonly property string tooltipText: {
        const artist = activePlayer?.trackArtist
        const album = activePlayer?.trackAlbum
        const separator = artist && album ? " - " : ""

        return artist + separator + album
    }

    id: root
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.ForwardButton | Qt.BackButton

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                if (activePlayer.canTogglePlaying) {
                    activePlayer.togglePlaying()
                }

                break

            case Qt.RightButton:
                Quickshell.execDetached(["bash", "-c", "pkill rmpc || alacritty -e rmpc"])
                break

            case Qt.ForwardButton:
                if (activePlayer.canGoNext) {
                    activePlayer.next()
                }

                break

            case Qt.BackButton:
                if (activePlayer.canGoPrevious) {
                    activePlayer.previous()
                }

                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y > 0 && activePlayer.canGoNext)
            activePlayer.next()
        else if (wheel.angleDelta.y < 0 && activePlayer.canGoPrevious)
            activePlayer.previous()
    }

    WrapperRectangle {
        leftMargin: Theme.padding
        rightMargin: Theme.padding

        color: root.containsMouse ? Theme.hoverBackground : "transparent"
        radius: Theme.borderRadius
        visible: activePlayer !== null

        resizeChild: false

        Instantiator {
            model: Mpris.players

            Connections {
                required property MprisPlayer modelData
                target: modelData

                Component.onCompleted: {
                    players.push(modelData)
                }

                Component.onDestruction: {
                    const index = players.indexOf(modelData)
                    players.splice(index, 1)
                }

                function onIsPlayingChanged() {
                    if (modelData !== activePlayer) {
                        const index = players.indexOf(modelData)
                        players.push(...players.splice(index, 1))
                    }
                }
            }
        }

        RowLayout {
            spacing: 0

            Text {
                text: `${icons[activePlayer?.playbackState]} `
                color: Theme.accent

                font {
                    family: Theme.fontFamilyPropo
                    pixelSize: Theme.fontSize
                }
            }

            Text {
                text: {
                    let title = activePlayer?.trackTitle || "Unknown Title"

                    if (title.length > maxLength) {
                        title = `${title.slice(0, maxLength - 1)}…`
                    }

                    return title
                }

                color: Theme.foreground

                font {
                    family: Theme.fontFamilyPropo
                    pixelSize: Theme.fontSize
                }
            }
        }
    }

    Tooltip {
        related: root
        wantPopup: root.containsMouse && tooltipText

        Text {
            color: Theme.foreground
            text: wrapText(tooltipText, 70)
        }
    }
}

