import Quickshell
import QtQuick.Layouts

Variants {
    model: Quickshell.screens

    PanelWindow {
        required property var modelData
        screen: modelData

        anchors {
            top: true
            left: true
            right: true
        }

        margins.top: 5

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

        RowLayout {
            anchors {
                horizontalCenter: parent.horizontalCenter
                top: parent.top
                bottom: parent.bottom
            }

            spacing: 0
        }

        RowLayout {
            anchors {
                right: parent.right
                top: parent.top
                bottom: parent.bottom
            }

            spacing: 0
        }
    }
}

