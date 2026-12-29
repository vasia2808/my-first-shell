import Quickshell

IconButton {
    icon: ""

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["sh", "-c", "pkill rofi || rofi -show drun -config \"$XDG_CONFIG_HOME/rofi/waybar.rasi\""])
                break
        }
    }
}

