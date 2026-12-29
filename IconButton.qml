import QtQuick

ButtonBase {
    required property string icon

    Text {
        text: icon
        color: Theme.accent
    
        font {
            family: Theme.fontFamily
            pixelSize: Theme.fontSize
        }
    }
}
