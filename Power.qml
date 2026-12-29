import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

WrapperMouseArea {
    readonly property PowerModuleData shutdown: PowerModuleData {
        icon: ""
        command: "shutdown now"
    }

    readonly property list<PowerModuleData> hiddenModules: [
        PowerModuleData {
            icon: "󰍁"
            command: "loginctl lock-session"
        },

        PowerModuleData {
            icon: ""
            command: "systemctl suspend"
        },

        PowerModuleData {
            icon: ""
            command: "reboot"
        }
    ]

    readonly property int modulePadding: 5

    id: root
    Layout.fillHeight: true
    hoverEnabled: true

    leftMargin: Theme.padding - modulePadding
    rightMargin: Theme.padding - modulePadding

    RowLayout {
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

                    PowerButton {
                        required property PowerModuleData modelData

                        data: modelData
                        padding: root.modulePadding
                        Layout.fillHeight: true
                    }
                }
            }
        }

        PowerButton {
            data: root.shutdown
            padding: root.modulePadding
            Layout.fillHeight: true
        }
    }
}

