import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray

WrapperItem {
    id: root

    readonly property list<string> order: ["TelegramDesktop", "qBittorrent"]

    readonly property int itemSize: 16
    readonly property int itemPadding: 5
    
    leftMargin: Theme.padding - itemPadding
    rightMargin: Theme.padding - itemPadding

    RowLayout {
        spacing: 0

        Repeater {
            model: ScriptModel {
                values: [...SystemTray.items.values].sort(
                    (a, b) => root.order.indexOf(a.id) - root.order.indexOf(b.id)
                )
            }

            WrapperMouseArea {
                id: mouseArea

                required property var modelData

                Layout.fillHeight: true

                acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
                hoverEnabled: true

                WrapperRectangle {
                    color: mouseArea.containsMouse ? Theme.hoverBackground : "transparent"
                    radius: Theme.borderRadius

                    leftMargin: itemPadding
                    rightMargin: itemPadding

                    Image {
                        source: modelData.icon

                        sourceSize {
                            width: itemSize
                            height: itemSize
                        }

                        fillMode: Image.PreserveAspectFit
                    }
                }

                onPressed: (mouse) => {
                    switch (mouse.button) {
                        case Qt.LeftButton:
                            if (modelData.onlyMenu && modelData.hasMenu) {
                                menu.open()            
                            } else {
                                modelData.activate()
                            }

                            break

                        case Qt.MiddleButton:
                            modelData.secondaryActivate()
                            break

                        case Qt.RightButton:
                            if (!modelData.hasMenu) {
                                return
                            }

                            menu.open()
                            break
                    }
                }

                onWheel: (wheel) => {
                    modelData.scroll(wheel.angleDelta.y, false)
                }

                TextTooltip {
                    target: mouseArea
                    text: modelData.tooltipTitle || modelData.title
                }

                QsMenuAnchor {
                    id: menu
                    menu: modelData.menu

                    anchor {
                        item: mouseArea
                        edges: Edges.Left | Edges.Bottom
                        gravity: Edges.Right | Edges.Bottom
                        margins.bottom: -3
                    }
                }
            }
        }
    }
}

