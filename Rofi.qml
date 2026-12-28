import QtQuick
import Quickshell
import Quickshell.Widgets

WrapperMouseArea {
    id: root
    hoverEnabled: true

    onPressed: {
        Quickshell.execDetached(["bash", "-c", "pkill rofi || rofi -show drun -config \"$XDG_CONFIG_HOME/rofi/waybar.rasi\""])
    }

    WrapperRectangle {
        leftMargin: Theme.padding
        rightMargin: Theme.padding

        color: root.containsMouse ? Theme.hoverBackground : "transparent"
        radius: Theme.borderRadius
        resizeChild: false
    
        Text {
            id: content
            text: ""
            color: Theme.accent
    
            font {
                family: Theme.fontFamily
                pixelSize: Theme.fontSize
            }
        }
    }
}

