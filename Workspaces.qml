import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Hyprland

WrapperMouseArea {
    readonly property var persistentWorkspaces: [ 1, 2, 3, 4, 5, 6 ]
    readonly property int workspacePadding: 5

    leftMargin: Theme.padding - workspacePadding
    rightMargin: Theme.padding - workspacePadding

    resizeChild: false

    onWheel: wheel => {
        if (wheel.angleDelta.y > 0) {
            Hyprland.dispatch("hl.dsp.focus({ workspace = \"e+1\" })")
        } else if (wheel.angleDelta.y < 0 ) {
            Hyprland.dispatch("hl.dsp.focus({ workspace = \"e-1\" })")
        }
    }

    RowLayout {
        id: content
        anchors.centerIn: parent
        spacing: 0
    
        Repeater {
            model: [...new Set([...persistentWorkspaces, ...Hyprland.workspaces.values.map(w => w.id)])]
    
            WrapperMouseArea {
                required property int modelData
    
                property var workspace: Hyprland.workspaces.values.find(w => w.id === modelData)
                property bool empty: !workspace || workspace.toplevels.values.length === 0

                id: mouseArea
                hoverEnabled: true
                resizeChild: false
    
                onPressed: {
                    Hyprland.dispatch(`hl.dsp.focus({ workspace = "${modelData}" })`)
                }

                WrapperRectangle {
                    margin: workspacePadding
                    color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
                    radius: width / 2
                    resizeChild: false
    
                    Rectangle {
                        id: inner
                        anchors.centerIn: parent
                        implicitWidth: 14
                        implicitHeight: 14
                        
                        color: workspace?.active ? (empty ? Theme.emptyWorkspace : Theme.foreground) : "transparent"
                        radius: width / 2
    
                        border.color: empty ? Theme.emptyWorkspace : Theme.foreground
                        border.width: 2
                    }
                }
            }
        }
    }
}

