import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Widgets
import "root:/config"
import "root:/utils"

Rectangle {
    implicitWidth: batteryRow.width
    implicitHeight: Appearance.sizes.height
    color: Appearance.colors.surface
    radius: Appearance.radii.normal

    Row {
        id: batteryRow
        anchors.centerIn: parent
        spacing: -2

        leftPadding: 8
        rightPadding: 8

        IconImage {
            id: batteryIcon
            implicitSize: Appearance.sizes.icon
            source: Qt.resolvedUrl(BatteryState.iconPath)
            rotation: -90
        }

        IconImage {
            visible: BatteryState.isCharging
            implicitSize: Appearance.sizes.icon - 5
            source: Qt.resolvedUrl("../assets/bolt.svg")
            anchors.top: parent.top
            anchors.bottom: parent.bottom
        }

        Revealer {
            id: batteryLevelRevealer
            reveal: false

            Row {
                spacing: 0

                Text {
                    text: BatteryState.dispalyTimeLeft ? BatteryState.percentage + " " + BatteryState.timeLeft : BatteryState.percentage
                    color: Appearance.colors.text

                    font.bold: true
                    font.pixelSize: Appearance.sizes.barFontSize
                    font.family: Appearance.fontFamily

                    leftPadding: 4
                    rightPadding: 4
                    topPadding: 2
                }
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton

        hoverEnabled: true
        onEntered: {
            batteryLevelRevealer.reveal = true
        }
        onExited: {
            batteryLevelRevealer.reveal = false
        }
    }
}
