pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property color background: Qt.alpha("#191319", 0.92)
    readonly property color hoverBackground: Qt.alpha("#352e34", 0.8)
    readonly property color tooltipBackground: Qt.alpha("#251e24", 0.92)
    readonly property color foreground: "#c9c3c9"
    readonly property color accent: "#d1524d"
    readonly property color emptyWorkspace: Qt.alpha(foreground, 0.55)

    readonly property string fontFamily: "JetBrainsMono Nerd Font"
    readonly property string fontFamilyPropo: "JetBrainsMono Nerd Font Propo"
    readonly property int fontSize: 15

    readonly property int padding: 9
    readonly property int borderRadius: 3
}
