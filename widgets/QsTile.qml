import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets

WrapperMouseArea {
    id: root

    required property bool active
    required property string title
    required property string summary
    required property string iconPath
    required property var command
    required property var secondCommand

    property bool hasExtra: false
    property bool expanded: false

    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton

    onClicked: root.command()

    Layout.fillWidth: true
    Layout.fillHeight: true

    WrapperRectangle {
        anchors.fill: parent

        color: active ? Appearance.colors.primary : Appearance.colors.surfacePressed
        radius: Appearance.radii.full
        margin: 12

        Behavior on color {
            animation: Appearance.animations.elementMoveFast.colorAnimation.createObject(this)
        }

        RowLayout {
            id: rowLayout
            spacing: 10
            anchors.fill: parent
            anchors.margins: 12

            ColorizedImage {
                source: Qt.resolvedUrl(root.iconPath)
                color: Appearance.colors.primaryText
                size: 30
            }

            ColumnLayout {
                spacing: 0
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                
                Text {
                    id: titleText
                    text: title
                    color: Appearance.colors.primaryText
                    font.pointSize: 14
                    font.weight: Font.Bold
                    font.family: Appearance.fontFamily

                    Layout.fillWidth: true
                    Layout.preferredWidth: 0
                    elide: Text.ElideRight
                }

                Text {
                    text: summary
                    color: Appearance.colors.primaryText
                    font.pointSize: 11
                    font.family: Appearance.fontFamily
                    Layout.fillWidth: true
                    Layout.preferredWidth: 0
                    elide: Text.ElideRight
                }
            }

            ColorizedImage {
                visible: root.hasExtra
                source: Qt.resolvedUrl("../assets/arrow_right.svg")
                color: Appearance.colors.primaryText
                size: 32
                rotation: root.expanded ? 90 : 0
                
                Layout.alignment: Qt.AlignVCenter

                MouseArea {
                    visible: root.hasExtra
                    cursorShape: active ? Qt.PointingHandCursor : Qt.ArrowCursor
                    acceptedButtons: active ? Qt.LeftButton : Qt.NoButton
                    anchors.fill: parent

                    onClicked: {
                        root.secondCommand()
                    }
                }
            }
        }
    }
}