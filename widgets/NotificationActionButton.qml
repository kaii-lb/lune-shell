import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications

MouseArea {
    id: root

    required property string text
    required property var runAction

    height: 36
    Layout.fillWidth: true

    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton
    hoverEnabled: true

    Layout.rightMargin: 4

    onClicked: root.runAction()

    Rectangle {
        width: parent.width
        height: parent.height
        anchors.centerIn: parent
        color: root.containsMouse ? (root.pressed ? Appearance.colors.surfaceDark : Appearance.colors.surfacePressed) : Appearance.colors.surface
        radius: Appearance.radii.full
    }
    
    Text {
        text: root.text
        font.pointSize: 12
        color: Appearance.colors.text
        width: parent.width
        height: parent.height
        anchors.centerIn: parent
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
    }
}
