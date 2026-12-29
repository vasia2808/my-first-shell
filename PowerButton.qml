import Quickshell

IconButton {
    required property PowerModuleData data
    icon: data.icon

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                Quickshell.execDetached(["sh", "-c", data.command])
                break
        }
    }
}

