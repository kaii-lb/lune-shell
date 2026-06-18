import "root:/config"
import "root:/utils"
import Quickshell
import Quickshell.Widgets
import Quickshell.Networking
import QtQuick
import QtQuick.Layouts

NetworkList {
    visible: NetworkState.wifiDevice !== null
    
    Layout.fillWidth: true

    title: "Nearby Networks"
    model: NetworkState.wifiDevice?.networks ?? null
    scanning: NetworkState.wifiDevice?.scannerEnabled ?? false

    Timer {
        id: refreshTimer
        interval: 30000
        running: true

        onTriggered: {
            if (NetworkState.wifiDevice) {
                NetworkState.wifiDevice.scannerEnabled = false
            }
        }
    }

    Component.onCompleted: {
        if (NetworkState.wifiDevice) {
            NetworkState.wifiDevice.scannerEnabled = true
        }
    }

    refreshFunction: function() {
        if (NetworkState.wifiDevice) {
            NetworkState.wifiDevice.scannerEnabled = true

            refreshTimer.running = true
        }
    }

    delegate: NetworkItem {
        id: networkItem

        required property var modelData

        device: NetworkItemInfo {
            title: modelData.name
            connected: modelData.connected
            changing: modelData.stateChanging
            itemId: modelData.name

            iconPath: {
                if (modelData.signalStrength <= 0.33) {
                    return "../../assets/wifi_signal_low.svg"
                } else if (modelData.signalStrength <= 0.66) {
                    return "../../assets/wifi_signal_medium.svg"
                } else {
                    return "../../assets/wifi_connected.svg"
                }
            }

            secured: modelData.security == WifiSecurityType.WpaPsk || modelData.security == WifiSecurityType.Wpa2Psk || modelData.security == WifiSecurityType.Sae
        }

        authenticate: function(password) {
            // modelData.connectWithPsk(password)
            // modelData.connect()
        }

        toggleConnectionState: function() {
            if (!modelData.known) {
                networkItem.shouldShowPasswordInput = true

                return
            }

            if (modelData.connected) {
                modelData.disconnect()
            } else {
                modelData.connect()
            }
        }

        Connections {
            target: modelData

            function onConnectionFailed(reason) {
                print("Connection failed: " + reason)
                
                if (reason == ConnectionFailReason.NoSecrets) {
                    networkItem.shouldShowPasswordInput = true
                }
            }

            function onConnectedChanged(connected) {
                if (connected) networkItem.shouldShowPasswordInput = false
            }
        }
    }
}