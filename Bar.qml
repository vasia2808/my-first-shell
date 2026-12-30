import Quickshell
import QtQuick.Layouts

Variants {
    model: Quickshell.screens

    PanelWindow {
        required property ShellScreen modelData
        screen: modelData

        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 30
        color: Theme.background

        RowLayout {
            anchors {
                left: parent.left
                top: parent.top
                bottom: parent.bottom
                leftMargin: Theme.padding
            }

            spacing: 0

            Rofi {
                Layout.fillHeight: true
            }

            Workspaces {
                Layout.fillHeight: true
            }
        }

        Player {
            anchors {
                horizontalCenter: parent.horizontalCenter
                top: parent.top
                bottom: parent.bottom
            }
        }

        RowLayout {
            anchors {
                right: parent.right
                top: parent.top
                bottom: parent.bottom
                rightMargin: Theme.padding
            }

            spacing: 0

            Tray {
                Layout.fillHeight: true
            }

            Warp {
                Layout.fillHeight: true
            }

            Audio {
                Layout.fillHeight: true
            }

            Brightness {
                Layout.fillHeight: true
            }

            KeyboardLayout {
                Layout.fillHeight: true
            }

            Clock {
                Layout.fillHeight: true
            }

            Power {
                Layout.fillHeight: true
            }
        }
    }
}

