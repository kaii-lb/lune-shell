import "root:/config"
import "root:/widgets"
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

MouseArea {
    id: root

    required property bool refreshing
    required property var refreshFunction

    height: 32
    width: 32

    acceptedButtons: refreshing ? Qt.NoButton : Qt.LeftButton
    cursorShape: refreshing ? Qt.ArrowCursor : Qt.PointingHandCursor
    hoverEnabled: true

    onPressed: refreshFunction()

    Rectangle {
        visible: scale > 0
        scale: refreshing ? 0.0 : 1.0

        anchors.fill: parent
        radius: Appearance.radii.full
        color: {
            if (root.pressed) {
                return Appearance.colors.surfaceLight.lighter(1.25)
            }

            if (root.containsMouse) {
                return Appearance.colors.surfaceLight.lighter(1.05)
            }

            return Appearance.colors.surfaceLight.darker(1.35)
        }

        Behavior on scale {
            animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
        }
    }

    ColorizedImage {
        visible: scale > 0
        scale: refreshing ? 0.0 : 1.0

        source: Qt.resolvedUrl("../assets/refresh.svg")
        size: 24
        color: Appearance.colors.text
        anchors.centerIn: parent

        Behavior on scale {
            animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
        }
    }

    LoadingIndicator {
        scale: refreshing ? 1.0 : 0.0
        visible: scale > 0

        implicitHeight: 32
        implicitWidth: 32

        Behavior on scale {
            animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
        }
    }
}