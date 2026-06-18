import "root:/config"
import "root:/utils"
import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Widgets

Rectangle {
    id: powerButton

    implicitWidth: cpuTempRow.width * 1.2
    implicitHeight: Appearance.sizes.height
    color: Appearance.colors.surface
    radius: Appearance.radii.normal

    Row {
        id: cpuTempRow
        anchors.centerIn: parent
        rightPadding: 8

        IconImage {
            implicitSize: Appearance.sizes.icon
            source: Qt.resolvedUrl("../assets/temp.svg")
        }

        Rectangle {
            width: 2
            height: Appearance.sizes.icon
            color: "transparent"
        }

        WrapperItem {
            implicitHeight: parent.height
            topMargin: 2

            Text {
                color: Appearance.colors.text

                font.bold: true
                font.pixelSize: Appearance.sizes.barFontSize
                font.family: Appearance.fontFamily

                text: CpuTempState.temperature

                height: cpuTempRow.height

                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }

        WrapperItem {
            implicitHeight: Appearance.sizes.icon
            topMargin: 3
        
            Text {
                text: "°C"
                color: Appearance.colors.text

                font.bold: true
                font.pixelSize: Appearance.sizes.barFontSize
                font.family: Appearance.fontFamily

                height: cpuTempRow.height
            }
        }
    }
}
