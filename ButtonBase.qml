import Quickshell.Widgets

WrapperMouseArea {
    property int padding: Theme.padding
    default property alias content: box.data

    id: root
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton | Qt.ForwardButton | Qt.BackButton

    WrapperRectangle {
        id: box

        leftMargin: root.padding
        rightMargin: root.padding

        color: root.containsMouse ? Theme.hoverBackground : "transparent"
        radius: Theme.borderRadius
        resizeChild: false
    }
}

