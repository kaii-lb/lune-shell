import "root:/config"
import "root:/widgets"
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

ClippingRectangle {
    id: root

    required property string title
    required property var refreshFunction
    required property bool scanning
    
    property alias model: internalListView.model
    property alias delegate: internalListView.delegate
    
    Layout.fillWidth: true
    implicitHeight: columnLayoutWrapper.implicitHeight

    color: Appearance.colors.surface
    radius: Appearance.radii.large

    border.color: Appearance.colors.primary.darker(1.5)
    border.width: 3
    
    WrapperRectangle {
        id: columnLayoutWrapper
        
        color: Appearance.colors.surfaceDark
        width: root.width
        margin: 16
        
        implicitHeight: columnLayout.implicitHeight + (margin * 2)

        ColumnLayout {
            id: columnLayout

            spacing: 8
            
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: columnLayoutWrapper.margin

            RowLayout {
                Layout.fillWidth: true
                Layout.bottomMargin: 8

                WrapperRectangle {
                    color: Appearance.colors.surfaceLight.darker(1.35)

                    radius: Appearance.radii.full
                    
                    topMargin: 6
                    leftMargin: 8
                    bottomMargin: 6
                    rightMargin: 8

                    Text {
                        text: root.title
                        color: Appearance.colors.text

                        font.pointSize: 12
                        font.family: Appearance.fontFamily

                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignStart
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    color: "transparent"
                }
                
                RefreshButton {
                    refreshing: root.scanning
                    refreshFunction: root.refreshFunction
                }
            }

            Text {
                visible: internalListView.count === 0

                text: "Nothing Here"
                color: Appearance.colors.text
                font.pointSize: 12
                font.family: Appearance.fontFamily

                Layout.alignment: Qt.AlignCenter
                Layout.fillHeight: true
                Layout.fillWidth: true
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }

            ListView {
                id: internalListView
                spacing: 10
                clip: true
                Layout.fillWidth: true
                Layout.maximumHeight: 300
                Layout.preferredHeight: contentHeight
                Layout.alignment: Qt.AlignCenter
                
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