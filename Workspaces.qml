import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
    readonly property var persistentWorkspaces: [ 1, 2, 3, 4, 5, 6 ]
    readonly property int workspacePadding: 5

    implicitWidth: content.implicitWidth + (Theme.padding - workspacePadding) * 2

    RowLayout {
        id: content
        anchors.centerIn: parent
        spacing: 0

        Repeater {
            model: [...new Set([...persistentWorkspaces, ...Hyprland.workspaces.values.map(w => w.id)])]

            Rectangle {
                required property int modelData

                property var workspace: Hyprland.workspaces.values.find(w => w.id === modelData)
                property bool empty: !workspace || workspace.toplevels.values.length === 0

                Layout.preferredWidth: inner.implicitWidth + workspacePadding * 2
                Layout.preferredHeight: inner.implicitHeight + workspacePadding * 2

                color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
                radius: implicitWidth / 2

                Rectangle {
                    id: inner
                    anchors.centerIn: parent
                    implicitWidth: 14
                    implicitHeight: 14
                    
                    color: workspace?.active ? (empty ? Theme.emptyWorkspace : Theme.foreground) : "transparent"
                    radius: implicitWidth / 2

                    border.color: empty ? Theme.emptyWorkspace : Theme.foreground
                    border.width: 2
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true

                    onPressed: {
                        Hyprland.dispatch(`hl.dsp.focus({ workspace = "${modelData}" })`)
                    }
                }
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton

        onWheel: wheel => {
            if (wheel.angleDelta.y > 0) {
                Hyprland.dispatch("hl.dsp.focus({ workspace = \"e+1\" })")
            } else if (wheel.angleDelta.y < 0 ) {
                Hyprland.dispatch("hl.dsp.focus({ workspace = \"e-1\" })")
            }
        }
    }
}

