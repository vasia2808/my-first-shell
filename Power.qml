import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

WrapperMouseArea {
    id: root

    readonly property int modulePadding: 5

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

                PowerButton {
                    icon: "󰍁"
                    command: "loginctl lock-session"

                    padding: root.modulePadding
                    Layout.fillHeight: true
                }

                PowerButton {
                    icon: ""
                    command: "systemctl suspend"

                    padding: root.modulePadding
                    Layout.fillHeight: true
                }

                PowerButton {
                    icon: ""
                    command: "reboot"

                    padding: root.modulePadding
                    Layout.fillHeight: true
                }
            }
        }

        PowerButton {
            icon: ""
            command: "shutdown now"

            padding: root.modulePadding
            Layout.fillHeight: true
        }
    }
}

