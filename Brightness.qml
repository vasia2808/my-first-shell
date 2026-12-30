IconTextButton {
    id: root

    readonly property int step: 2

    icon: "󰃠"
    text: `${BrightnessService.percent}%`
    visible: BrightnessService.available

    onPressed: (mouse) => {
        switch (mouse.button) {
            case Qt.LeftButton:
                BrightnessService.setPercent(0)
                break

            case Qt.MiddleButton:
                BrightnessService.setPercent(50)
                break

            case Qt.RightButton:
                BrightnessService.setPercent(100)
                break

            case Qt.ForwardButton:
                BrightnessService.changeBy(1, 10)
                break

            case Qt.BackButton:
                BrightnessService.changeBy(-1, 10)
                break
        }
    }

    onWheel: (wheel) => {
        if (wheel.angleDelta.y !== 0) {
            BrightnessService.changeBy(wheel.angleDelta.y / 120, root.step);
        }
    }
}

