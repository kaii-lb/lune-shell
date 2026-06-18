import "root:/config"
import "root:/utils"
import Quickshell
import Quickshell.Widgets
import Quickshell.Bluetooth
import QtQuick
import QtQuick.Layouts

NetworkList {
    visible: BluetoothState.defaultAdapter !== null
    
    Layout.fillWidth: true

    title: "Nearby Devices for " + BluetoothState.defaultAdapter?.name
    model: BluetoothState.defaultAdapter ? BluetoothState.defaultAdapter.devices : null
    scanning: BluetoothState.defaultAdapter?.discovering ?? false

    Timer {
        id: refreshTimer
        interval: 30000
        running: true

        onTriggered: {
            if (BluetoothState.defaultAdapter) {
                BluetoothState.defaultAdapter.discovering = false
            }
        }
    }

    Component.onCompleted: {
        if (BluetoothState.defaultAdapter) {
            BluetoothState.defaultAdapter.discovering = true
        }
    }

    refreshFunction: function() {
        if (BluetoothState.defaultAdapter) {
            BluetoothState.defaultAdapter.discovering = true

            refreshTimer.running = true
        }
    }

    delegate: NetworkItem {
        required property var modelData

        authenticate: function() {}

        device: NetworkItemInfo {
            title: modelData.name
            connected: modelData.connected
            itemId: modelData.name
            iconPath: modelData.icon
            changing: modelData.state == BluetoothDeviceState.Connecting || modelData.state == BluetoothDeviceState.Disconnecting
            secured: false
        }

        toggleConnectionState: function() {
            if (modelData.connected) {
                modelData.disconnect()
            } else {
                if (modelData.paired) {
                    modelData.connect()
                } else {
                    modelData.pair()
                }
            }
        }
    }
}