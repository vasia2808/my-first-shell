import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

WrapperMouseArea {
    id: root

    readonly property var persistentWorkspaces: [ 1, 2, 3, 4, 5, 6 ]
    readonly property int workspacePadding: 5
    readonly property int workspaceSize: 14

    leftMargin: Theme.padding - workspacePadding
    rightMargin: Theme.padding - workspacePadding

    resizeChild: false

    onWheel: wheel => {
        if (wheel.angleDelta.y === 0) {
            return
        }

        Hyprland.dispatch(`hl.dsp.focus({ workspace = "e+${wheel.angleDelta.y / 120}" })`)
    }

    RowLayout {
        anchors.centerIn: parent
        spacing: 0
    
        Repeater {
            model: ScriptModel {
                values: [...new Set([...root.persistentWorkspaces, ...Hyprland.workspaces.values.map((w) => w.id).filter((w) => w > 0)])]
            }
    
            WrapperMouseArea {
                id: mouseArea

                required property int modelData
    
                property var workspace: Hyprland.workspaces.values.find((w) => w.id === modelData)
                property bool empty: !workspace || workspace.toplevels.values.length === 0

                hoverEnabled: true
                resizeChild: false
    
                onPressed: {
                    Hyprland.dispatch(`hl.dsp.focus({ workspace = "${modelData}" })`)
                }

                WrapperRectangle {
                    margin: root.workspacePadding
                    color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
                    radius: width / 2
                    resizeChild: false
    
                    Rectangle {
                        anchors.centerIn: parent
                        implicitWidth: workspaceSize
                        implicitHeight: workspaceSize
                        
                        color: workspace?.active ? (empty ? Theme.emptyWorkspace : Theme.foreground) : "transparent"
                        radius: width / 2
    
                        border {
                            color: empty ? Theme.emptyWorkspace : Theme.foreground
                            width: 1.8
                            pixelAligned: false
                        }
                    }
                }
            }
        }
    }
}

