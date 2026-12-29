import Quickshell

IconButton {
    id: root
    required property string command

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["sh", "-c", root.command])
                break
        }
    }
}

