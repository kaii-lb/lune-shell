import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Bluetooth
import "root:/config"
import "root:/utils"
import "root:/widgets"

Item {
    id: root

    required property var quicksettingsMenu
    required property var notificationShade

    clip: true
    implicitHeight: Appearance.sizes.height
    implicitWidth: quicksettingsRow.width * 1.2

    Behavior on implicitWidth {
        animation: Appearance.animations.elementMoveEnter.pureNumberAnimation
    }

    Rectangle {
        color: quicksettingsMouseArea.pressedButtons & Qt.LeftButton ? Appearance.colors.surfacePressed : Appearance.colors.surface
        radius: Appearance.radii.normal
        width: parent.width
        height: parent.height
    }

    RowLayout {
        id: quicksettingsRow
        spacing: 4
        anchors.centerIn: parent

        WrapperItem {
            leftMargin: 2

            IconImage {
                id: wifiIcon
                implicitSize: 25
                source: Qt.resolvedUrl(NetworkState.iconPath)
            }
        }

        IconImage {
            id: bluetoothIcon
            
            implicitSize: 25
            source: Qt.resolvedUrl(BluetoothState.iconPath)
            Layout.rightMargin: VolumeState.micMuted ? -6 : 0

            visible: scale > 0
            transformOrigin: Item.Center
            scale: BluetoothState.isPowered ? 1.0 : 0.0

            Behavior on scale {
                animation: Appearance.animations.elementMoveEnterFast.pureNumberAnimation
            }
        }

        IconImage {
            implicitSize: 25
            source: Qt.resolvedUrl("../assets/microphone.svg")

            visible: scale > 0
            transformOrigin: Item.Center
            scale: VolumeState.micMuted ? 0.0 : 1.0

            Layout.rightMargin: BluetoothState.isPowered ? 0 : -4

            Behavior on scale {
                animation: Appearance.animations.elementMoveEnterFast.pureNumberAnimation
            }
        }

        IconImage {
            implicitSize: 35
            source: Qt.resolvedUrl(VolumeState.iconPath)
        }

        IconImage {
            id: brightnessIcon
            implicitSize: 25
            source: Qt.resolvedUrl(BrightnessState.iconPath)
        }
    }

    MouseArea {
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton
        anchors.fill: parent
        id: quicksettingsMouseArea

        onClicked: function() {
            quicksettingsMenu.shouldShowQuicksettings = !quicksettingsMenu.shouldShowQuicksettings
            notificationShade.showNotificationShade = false
        }
    }
}
