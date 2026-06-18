import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets

WrapperRectangle {
    id: root

    required property string title
    required property string alternateActionIcon

    required property var closeFunction
    required property var alternateFunction

    implicitHeight: shadeHeaderBar.implicitHeight
    color: "transparent"
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter + Qt.AlignTop
    Layout.topMargin: 16
    Layout.leftMargin: 20
    Layout.rightMargin: 20

    RowLayout {
        id: shadeHeaderBar
        spacing: 16
        Layout.fillWidth: true

        Text {
            text: title
            color: Appearance.colors.text
            font.pointSize: Appearance.sizes.barFontSize
            font.weight: Font.Bold
            font.family: Appearance.fontFamily
            Layout.alignment: Qt.AlignLeft
            Layout.fillWidth: true
        }

        MouseArea {
            id: alternateMouseArea
            width: 36
            height: 36

            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton
            hoverEnabled: true

            onClicked: root.alternateFunction()

            Rectangle {
                width: parent.width
                height: parent.height
                anchors.centerIn: parent
                color: alternateMouseArea.containsMouse ? alternateMouseArea.pressed ? Appearance.colors.surfaceDark : Appearance.colors.surfacePressed : "transparent"
                radius: Appearance.radii.full
            }
            
            IconImage {
                source: Qt.resolvedUrl(alternateActionIcon)
                implicitSize: 28
                anchors.centerIn: parent
            }
        }

        MouseArea {
            id: notificationShadeHeaderBarExitMouseArea
            width: 36
            height: 36

            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton

            onClicked: root.closeFunction()

            Rectangle {
                width: parent.width
                height: parent.height
                anchors.centerIn: parent
                color: notificationShadeHeaderBarExitMouseArea.pressed ? Appearance.colors.surfacePressed : Appearance.colors.surfaceDark
                radius: Appearance.radii.full
            }
            
            IconImage {
                source: Qt.resolvedUrl("../assets/close.svg")
                implicitSize: 24
                anchors.centerIn: parent
            }
        }
    }
}