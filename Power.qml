import QtQuick
import QtQuick.Layouts
import Quickshell

Item {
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

    readonly property int modulePadding: 5

    implicitWidth: content.implicitWidth + (Theme.padding - modulePadding) * 2

    RowLayout {
        id: content
        
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            bottom: parent.bottom
        }

        spacing: 0

        Item {
            Layout.preferredWidth: hoverHandler.hovered ? hidden.implicitWidth : 0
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

                    Rectangle {
                        required property Module modelData

                        Layout.preferredWidth: icon.implicitWidth + modulePadding * 2
                        Layout.fillHeight: true

                        color: mouseAreaHidden.containsMouse ? Theme.hoverBackground : "transparent"
                        radius: Theme.borderRadius

                        Text {
                            id: icon
                            anchors.centerIn: parent
                            text: modelData.icon
                            color: Theme.accent

                            font {
                                family: Theme.fontFamily
                                pixelSize: Theme.fontSize
                            }
                        }

                        MouseArea {
                            id: mouseAreaHidden
                            anchors.fill: parent
                            hoverEnabled: true

                            onPressed: {
                                Quickshell.execDetached(["bash", "-c", modelData.command])
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: icon.implicitWidth + modulePadding * 2
            Layout.fillHeight: true

            color: mouseAreaShutdown.containsMouse ? Theme.hoverBackground : "transparent"
            radius: Theme.borderRadius

            Text {
                id: icon
                anchors.centerIn: parent
                text: shutdown.icon
                color: Theme.accent

                font {
                    family: Theme.fontFamily
                    pixelSize: Theme.fontSize
                }
            }

            MouseArea {
                id: mouseAreaShutdown
                anchors.fill: parent
                hoverEnabled: true

                onPressed: {
                    Quickshell.execDetached(["bash", "-c", shutdown.command])
                }
            }
        }
    }

    HoverHandler {
        id: hoverHandler
    }
}

