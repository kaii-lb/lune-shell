import "root:/config"
import QtQuick
import Quickshell
import Quickshell.Io

Rectangle {
    radius: Appearance.radii.normal
    color: Appearance.colors.surface
    width: 172
    height: Appearance.sizes.height

    Text {
        id: clock
        color: Appearance.colors.text

        font.bold: true
        font.pixelSize: Appearance.sizes.barFontSize
        font.family: Appearance.fontFamily

        anchors.centerIn: parent
        anchors.fill: parent

        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        Process {
            id: dateProc
            command: ["date", "+%a %d - %I:%M %p"]

            running: true

            stdout: StdioCollector {
                onStreamFinished: clock.text = this.text
            }
        }

        Timer {
            interval: 5000
            running: true
            repeat: true
            onTriggered: dateProc.running = true
        }
    }
}