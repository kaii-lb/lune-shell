import "root:/config"
import Quickshell.Services.SystemTray
import QtQuick

Item {
    id: root

    readonly property Repeater items: items

    clip: false
    visible: width > 0 && height > 0 // To avoid warnings about being visible with no size

    implicitWidth: layout.implicitWidth
    implicitHeight: parent.implicitHeight * 0.55

    Row {
        id: layout

        spacing: Appearance.spacing.large

        add: Appearance.animations.elementMoveEnter.numberAnimation

        move: Appearance.animations.elementMoveEnter.numberAnimation

        Repeater {
            id: items

            model: SystemTray.items

            TrayItem {}
        }
    }

    Behavior on implicitWidth {
        animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
    }

    Behavior on implicitHeight {
        animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
    }
}