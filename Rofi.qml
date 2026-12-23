import QtQuick
import QtQuick.Layouts
import Quickshell.Io

Rectangle {
    implicitWidth: content.implicitWidth + Theme.padding * 2
    color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
    radius: Theme.borderRadius

    Text {
        id: content
        anchors.centerIn: parent
        text: ""
        color: Theme.accent

        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSize
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true

        onClicked: rofi.startDetached()
    }

    Process {
        id: rofi
        command: ["bash", "-c", "pkill rofi || rofi -show drun -config \"$XDG_CONFIG_HOME/rofi/waybar.rasi\""]
    }
}

