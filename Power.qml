import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

WrapperMouseArea {
    component Module: QtObject {
        property string icon
        property string command
    }

    readonly property Module shutdown: Module {
        icon: ""
        command: "shutdown now"
    }

    readonly property list<Module> hiddenModules: [
        Module {
            icon: "󰍁"
            command: "loginctl lock-session"
        },

        Module {
            icon: ""
            command: "systemctl suspend"
        },

        Module {
            icon: ""
            command: "reboot"
        }
    ]

    component ModuleButton: WrapperMouseArea {
        required property Module moduleData

        id: mouseArea
        Layout.fillHeight: true
        hoverEnabled: true

        onPressed: {
            Quickshell.execDetached(["bash", "-c", moduleData.command])
        }

        WrapperRectangle {
            id: button

            leftMargin: modulePadding
            rightMargin: modulePadding

            color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
            radius: Theme.borderRadius

            resizeChild: false

            Text {
                id: icon
                text: moduleData.icon
                color: Theme.accent

                font {
                    family: Theme.fontFamily
                    pixelSize: Theme.fontSize
                }
            }
        }
    }

    readonly property int modulePadding: 5

    id: root
    Layout.fillHeight: true
    hoverEnabled: true

    leftMargin: Theme.padding - modulePadding
    rightMargin: Theme.padding - modulePadding

    RowLayout {
        id: content
        spacing: 0

        Item {
            Layout.preferredWidth: root.containsMouse ? hidden.implicitWidth : 0
            Layout.fillHeight: true

            clip: true

            Behavior on Layout.preferredWidth {
                NumberAnimation {
                    duration: 350
                    easing.type: Easing.OutCubic
                }
            }

            RowLayout {
                id: hidden

                anchors {
                    left: parent.left
                    top: parent.top
                    bottom: parent.bottom
                }

                spacing: 0

                Repeater {
                    model: hiddenModules

                    ModuleButton {
                        required property Module modelData
                        moduleData: modelData
                    }
                }
            }
        }

        ModuleButton {
            moduleData: shutdown
        }
    }
}

