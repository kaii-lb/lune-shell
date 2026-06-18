import "root:/config"
import "root:/osds"
import "root:/widgets"
import "root:/utils"
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

Scope {
	id: root

    property bool showNotificationShade: false

    ListModel {
        id: historyModel
    }

    ListModel {
        id: popupModel
    }

    onShowNotificationShadeChanged: {
        if (showNotificationShade) {
            popupModel.clear();
        }
    }

    NotificationServer {
        id: notifServer
        
        imageSupported: true
        bodySupported: true
        actionsSupported: true
        actionIconsSupported: false
        bodyMarkupSupported: true
        persistenceSupported: true
        inlineReplySupported: true
        keepOnReload: true
        
        onNotification: (notification) => {
            notification.tracked = true
            historyModel.insert(0, { "notifObject": notification });

            notification.closed.connect(() => {
                for (var i = 0; i < historyModel.count; i++) {
                    if (historyModel.get(i).notifObject === notification) {
                        historyModel.remove(i);
                        break;
                    }
                }
                
                for (var i = 0; i < popupModel.count; i++) {
                    if (popupModel.get(i).notifObject === notification) {
                        popupModel.remove(i);
                        break;
                    }
                }
            });

            if (!notification.lastGeneration) {
                
                if (!showNotificationShade) {
                    if (popupModel.count >= 5) {
                        popupModel.remove(popupModel.count - 1);
                    }
                    popupModel.insert(0, { "notifObject": notification });
                }

                var timeoutMs = 5000
                if (notification.hasInlineReply) {
                    timeoutMs = 10000
                } else if (notification.actions.length > 0) {
                    timeoutMs = 5000
                } else {
                    timeoutMs = notification.expireTimeout > 0 ? (notification.expireTimeout * 1000) : 5000
                }

                var timer = Qt.createQmlObject('import QtQuick 2.0; Timer {}', root);
                timer.interval = timeoutMs;
                timer.repeat = false;
                timer.triggered.connect(() => {
                    for (var i = 0; i < popupModel.count; i++) {
                        if (popupModel.get(i).notifObject === notification) {
                            popupModel.remove(i);
                            break;
                        }
                    }
                    timer.destroy();
                });
                timer.start();
            }
        }
    }

    PanelWindow {
        id: popupContainerWindow
        
        focusable: true
        visible: !root.showNotificationShade && popupModel.count > 0
        exclusionMode: ExclusionMode.Ignore

        Component.onCompleted: {
            if (this.WlrLayershell != null) {
                this.WlrLayershell.layer = WlrLayer.Overlay;
            }
        }

        anchors.top: true
        anchors.right: true
        margins.right: screen.width * 0.005
        margins.top: screen.height / 15

        implicitWidth: 450
        implicitHeight: popupListView.contentHeight
        color: "transparent"

        ListView {
            id: popupListView
            width: parent.width - 50
            height: parent.height
            anchors.right: parent.right
            spacing: 10
            interactive: false

            model: popupModel

            delegate: NotificationItem {
                required property var notifObject
                notification: notifObject
                color: "#AF0F1417"
                border.color: "#A0ACC7FF"
                border.width: 2
            }

            add: Transition {
                NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Appearance.animations.durationNormal / 2 }
                NumberAnimation {
                    property: "x"; from: 100; to: 0; 
                    duration: Appearance.animations.durationNormal; 
                    easing.type: Easing.BezierSpline; 
                    easing.bezierCurve: Appearance.animations.expressive 
                }
            }

            remove: Transition {
                NumberAnimation { property: "opacity"; to: 0; duration: Appearance.animations.durationNormal }
                NumberAnimation {
                    property: "scale"; to: 0; 
                    duration: Appearance.animations.durationNormal; 
                    easing.type: Easing.BezierSpline; 
                    easing.bezierCurve: Appearance.animations.expressive 
                }
            }

            displaced: Transition {
                NumberAnimation { properties: "x,y"; duration: 250; easing.type: Easing.OutQuad }
            }
        }
    }

    LazyLoader {
        active: root.showNotificationShade

        PanelWindow {
            id: rootWindow
            exclusionMode: ExclusionMode.Ignore
            focusable: true

            Component.onCompleted: {
				if (this.WlrLayershell != null) {
					this.WlrLayershell.layer = WlrLayer.Overlay;
				}
			}

            anchors.top: true
            anchors.right: true
            margins.right: screen.width * 0.005
            margins.top: screen.height / 15

            implicitWidth: 500
            implicitHeight: 600
            color: "transparent"

            ClippingRectangle {
                anchors.fill: parent
                color: Appearance.colors.surface
                radius: Appearance.radii.large * 1.5
                
                WrapperItem {
                    margin: 16
                    anchors.fill: parent

                    ColumnLayout {
                        spacing: 8
                        anchors.fill: parent

                        ShadeHeader {
                            id: notificationShadeHeader

                            Layout.fillWidth: true

                            title: "Notifications"
                            alternateActionIcon: "../assets/clear_notifications.svg"

                            closeFunction: function() {
                                root.showNotificationShade = false
                            }

                            alternateFunction: function() {
                                popupModel.clear()

                                while (historyModel.count > 0) {
                                    historyModel.remove(0);
                                }
                            }
                        }

                        Text {
                            text: "Nothing Here"
                            color: Appearance.colors.text
                            font.pointSize: 14
                            font.family: Appearance.fontFamily
                            visible: historyModel.count == 0

                            verticalAlignment: Text.AlignVCenter
                            Layout.alignment: Qt.AlignCenter
                            Layout.fillHeight: true
                            Layout.bottomMargin: notificationShadeHeader.height
                        }

                        ClippingRectangle {
                            visible: historyModel.count > 0
                            color: "transparent"
                            radius: Appearance.radii.large
                            
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            Layout.topMargin: 16
                            Layout.leftMargin: 16
                            Layout.bottomMargin: 16
                            Layout.rightMargin: 16

                            ListView {
                                id: notificationListView
                                spacing: 10
                                clip: true
                                anchors.fill: parent
                                
                                model: historyModel
                                delegate: NotificationItem {
                                    required property var notifObject
                                    notification: notifObject
                                }
                                
                                add: Transition {
                                    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 250 }
                                    NumberAnimation { property: "x"; from: 100; to: 0; duration: 250; easing.type: Easing.OutCubic }
                                }

                                remove: Transition {
                                    NumberAnimation { property: "opacity"; to: 0; duration: 200 }
                                    NumberAnimation { property: "height"; to: 0; duration: 200 }
                                }

                                displaced: Transition {
                                    NumberAnimation { properties: "x,y"; duration: 250; easing.type: Easing.OutQuad }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
