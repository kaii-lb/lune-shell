import "root:/config"
import "root:/widgets/network"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Networking
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root

    readonly property bool wifiEnabled: Networking.wifiEnabled

    readonly property string connectionName: {
        let network = getActiveNetwork();
        if (network != null) {
            return network.name;
        } else {
            return "Network";
        }
    }

    readonly property string state: {
        if (!wifiEnabled) return "Powered Off";
        if (getActiveNetwork() != null) return "Connected";
        return "Disconnected";
    }

    readonly property string iconPath: {
        let network = getActiveNetwork();

        if (!wifiEnabled && !BluetoothState.isPowered) {
            return "../assets/flight.svg";
        }

        if (network == null && !wifiEnabled) {
            return "../assets/wifi_off.svg";
        }

        if (network == null) {
            return "../assets/wifi_not_connected.svg"
        }

        if (network.device.type == DeviceType.Wired) {
            return "../assets/ethernet.svg";
        }

        if (network.connected) {
            return "../assets/wifi_connected.svg";
        }

        return "../assets/wifi_off.svg"
    }
    
    readonly property WifiDevice wifiDevice: {
        for (var i = 0; i < Networking.devices.values.length ?? 0; i++) {
            var device = Networking.devices.values[i]

            if (device.type == DeviceType.Wifi) {
                return device as WifiDevice
            }
        }

        return null
    }

    function togglePower() {
        Networking.wifiEnabled = !Networking.wifiEnabled;
    }

    function getActiveNetwork() {
        let devices = Networking.devices.values;
        
        for (let i = 0; i < devices.length; i++) {
            let device = devices[i];

            if (!device.connected) continue

            let networks = device.networks.values;
            for (let j = 0; j < networks.length; j++) {
                let network = networks[j];

                if (network.connected) return network;
            }
        }

        return null;
    }

    Process {
        id: showNmtuiProc
        command: ["kitty", "nmtui"]
        running: false
    }

    function launchApp() {
        showNmtuiProc.running = true;
    }
}