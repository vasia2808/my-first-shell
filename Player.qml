import Quickshell
import Quickshell.Services.Mpris

IconTextButton {
    id: root

    readonly property var icons: ({
        [MprisPlaybackState.Playing]: "",
        [MprisPlaybackState.Paused]: "",
        [MprisPlaybackState.Stopped]: ""
    })

    readonly property int maxLength: 57

    icon: root.icons[MprisService.activePlayer?.playbackState] ?? ""

    text: {
        let title = MprisService.activePlayer?.trackTitle || "Unknown Title"

        if (title.length > maxLength) {
            return `${title.slice(0, maxLength - 1)}…`
        }

        return title
    }

    visible: MprisService.activePlayer !== null

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                MprisService.togglePlaying()
                break

            case Qt.RightButton:
                Quickshell.execDetached(["sh", "-c", "pkill rmpc || alacritty -e rmpc"])
                break

            case Qt.ForwardButton:
                MprisService.next()
                break

            case Qt.BackButton:
                MprisService.previous()
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y > 0) {
            MprisService.next()
        } else if (wheel.angleDelta.y < 0) {
            MprisService.previous()
        }
    }

    TextTooltip {
        id: tooltip

        function wrapText(text, maxWidth) {
            const regex = new RegExp(`(?![^\\n]{1,${maxWidth}}$)([^\\n]{1,${maxWidth}})\\s`, 'g');
            return text.replace(regex, '$1\n');
        }

        target: root
        
        text: {
            const artist = MprisService.activePlayer?.trackArtist
            const album = MprisService.activePlayer?.trackAlbum
            const separator = artist && album ? " - " : ""

            return wrapText(artist + separator + album, 70)
        }
    }
}

