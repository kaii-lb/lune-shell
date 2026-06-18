import "root:/config"
import "root:/widgets"
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    required property NetworkItemInfo device
    required property var toggleConnectionState
    required property var authenticate

    implicitWidth: parent ? parent.width : 450
    implicitHeight: columnLayout.implicitHeight

    property bool shouldShowPasswordInput: false

    Rectangle {
        anchors.fill: parent

        color: device.connected ? Appearance.colors.primary : Appearance.colors.surfaceLight
        radius: device.connected ? Appearance.radii.small : Appearance.radii.large

        Behavior on radius {
            animation: Appearance.animations.expressiveEnter
        }

        ColumnLayout {
            id: columnLayout

            spacing: Appearance.spacing.large
            width: parent.width

            RowLayout {
                spacing: Appearance.spacing.large
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.margins: 8

                Rectangle {
                    color: device.connected ? Appearance.colors.tertiary : Appearance.colors.secondary
                    implicitWidth: 28
                    implicitHeight: 28
                    radius: Appearance.radii.full

                    Layout.alignment: Qt.AlignCenter
                
                    ColorizedImage {
                        source: {
                            if (device.iconPath.startsWith("../")) {
                                return Qt.resolvedUrl(device.iconPath)
                            }

                            return Quickshell.iconPath(device.iconPath)
                        }
                        color: Appearance.colors.primaryText
                        size: 16
                        anchors.centerIn: parent
                    }
                }
                
                Text {
                    text: device.title
                    color: device.connected ? Appearance.colors.primaryText : Appearance.colors.text

                    font.pixelSize: 14
                    font.family: Appearance.fontFamily

                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignStart

                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }

                LoadingIndicator {
                    id: indicator
                    running: device.changing
                    indicatorColor: Appearance.colors.secondary
                }

                MouseArea {
                    id: connectMouseArea
                    cursorShape: Qt.PointingHandCursor
                    acceptedButtons: Qt.LeftButton
                    hoverEnabled: true

                    onClicked: function() {
                        if (!input.visible) {
                            root.toggleConnectionState()
                        } else {
                            root.authenticate(input.text)
                        }
                    }

                    implicitHeight: 28
                    implicitWidth: connectText.width + 32

                    Rectangle {
                        width: parent.width
                        height: parent.height
                        anchors.centerIn: parent
                        radius: Appearance.radii.full
                        color: {
                            var color = Appearance.colors.surfaceDark

                            if (device.connected) {
                                color = Appearance.colors.tertiary

                                if (connectMouseArea.pressed) {
                                    color = color.lighter(1.2)
                                } else if (connectMouseArea.containsMouse) {
                                    color = color.lighter(1.1)
                                }
                            } else {
                                if (connectMouseArea.pressed) {
                                    color = Appearance.colors.secondary
                                } else if (connectMouseArea.containsMouse) {
                                    color = Appearance.colors.surface
                                }
                            }

                            return color   
                        }
                    }
                    
                    Text {
                        id: connectText

                        text: device.connected ? "Disconnect" : "Connect"
                        color: {
                            var color = Appearance.colors.text

                            if (device.connected) {
                                color = Appearance.colors.primaryText
                            } else if (connectMouseArea.pressed) {
                                color = Appearance.colors.primaryText
                            }

                            return color   
                        }

                        font.pixelSize: 14
                        font.family: Appearance.fontFamily

                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignStart

                        anchors.centerIn: parent
                    }
                }
            }

            InlineTextInput {
                id: input
                visible: !device.connected && device.secured && shouldShowPasswordInput

                placeholder: "Enter password"
                sendReply: password => root.authenticate(password)

                Layout.margins: 8
                Layout.topMargin: 0
            }
        }
    }
}