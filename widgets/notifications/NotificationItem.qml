import "root:/config"
import "root:/widgets"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications

Rectangle {
    id: root
    
    required property Notification notification
    
    width: parent?.width ?? 0
    height: Math.min(Math.max(120, layout.implicitHeight + 24), 400)
    color: Appearance.colors.background
    radius: 36
    
    border.color: notification?.urgency === NotificationUrgency.Critical ? Appearance.colors.primary : "transparent"
    border.width: notification?.urgency === NotificationUrgency.Critical ? 3 : 0
    
    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16
        
        ColorizedImage {
            color: "transparent"
            Layout.alignment: Qt.AlignCenter
            size: 42
            smooth: true

            source: {
                this.color = Appearance.colors.text

                if (!notification) {
                    return Qt.resolvedUrl("../../assets/notifications_filled.svg")
                }

                if (notification.image) {
                    if (notification.image.startsWith("image://icon//") || !notification.image.startsWith("image://icon/")) {
                        this.color = "transparent"
                    }

                    return Qt.resolvedUrl(notification.image)
                }

                if (notification.appIcon !== "") {
                    this.color = "transparent"
                    
                    return Quickshell.iconPath(notification.appIcon, "../../assets/notifications_filled.svg")
                }

                return Qt.resolvedUrl("../../assets/notifications_filled.svg")
            }
        }
        
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4
            
            Text {
                text: root.notification?.summary ?? ""
                font.bold: true
                font.pointSize: 13
                font.family: Appearance.fontFamily
                color: Appearance.colors.text
                Layout.fillWidth: true
                elide: Text.ElideRight
            }
            
            Text {
                text: root.notification?.body ?? ""
                textFormat: Text.RichText
                wrapMode: Text.Wrap

                color: "#bac2de"
                linkColor: Appearance.colors.primary

                font.pointSize: 12
                font.family: Appearance.fontFamily
                Layout.fillWidth: true
                visible: text !== ""

                onLinkActivated: (link) => {
                    Qt.openUrlExternally(link);
                }

                HoverHandler {
                    enabled: parent.hoveredLink !== "" 
                    cursorShape: Qt.PointingHandCursor
                }
            }

            InlineTextInput {
                visible: notification?.hasInlineReply ?? false
                Layout.topMargin: 8
                Layout.bottomMargin: 8

                placeholder: notification?.hints["x-kde-reply-placeholder-text"] ?? "Quick reply"
                sendReply: function(reply) {
                    notification?.sendInlineReply(reply)
                }
            }

            RowLayout {
                spacing: 4
                visible: root.notification?.actions.length ?? 0 > 0
                Layout.topMargin: 8
                Layout.bottomMargin: 8

                Repeater {
                    model: root.notification?.actions ?? []

                    delegate: NotificationActionButton {
                        required property NotificationAction modelData

                        text: modelData.text
                        runAction: function() {
                            modelData.invoke()
                        }
                    }
                }
            }
        }
    }

    MouseArea {
        id: clearMouseArea
        width: 32
        height: 32

        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton
        hoverEnabled: true

        anchors.right: parent.right
        anchors.top: parent.top
        anchors.rightMargin: 16
        anchors.topMargin: 16

        onClicked: notification?.dismiss()

        Rectangle {
            width: parent.width
            height: parent.height
            anchors.centerIn: parent
            color: clearMouseArea.containsMouse ? clearMouseArea.pressed ? Appearance.colors.surfaceDark : Appearance.colors.surfacePressed : "transparent"
            radius: Appearance.radii.full
        }
        
        IconImage {
            source: Qt.resolvedUrl("../../assets/close.svg")
            implicitSize: 24
            anchors.centerIn: parent
        }
    }
}