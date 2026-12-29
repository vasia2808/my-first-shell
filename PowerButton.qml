import Quickshell

IconButton {
    required property string command
    id: root

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["sh", "-c", root.command])
                break
        }
    }
}

