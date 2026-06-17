import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Bluetooth
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root
    readonly property bool isPowered: Bluetooth.defaultAdapter?.enabled ?? false
    
    readonly property var connectedDevice: {    
        if (Bluetooth.devices.values.length === 0) return null;
        
        for (let device of Bluetooth.devices.values) {
            if (device.connected) {
                return device;
            }
        }

        return null;
    }

    readonly property string iconPath: {
        if (!isPowered) {
            return "/home/kaii/.config/quickshell/assets/bluetooth_off.svg";
        }
        if (connectedDevice !== null) {
            return "/home/kaii/.config/quickshell/assets/bluetooth_connected.svg";
        }
        return "/home/kaii/.config/quickshell/assets/bluetooth_on.svg";
    }

    readonly property string summary: {
        if (!BluetoothState.isPowered) {
            return "Powered Off";
        }
        
        let device = BluetoothState.connectedDevice;
        if (device) {
            let name = (device.name.length > 9 && device.batteryAvailable) ? (device.name.substring(0, 9) + "...") : device.name;
            let battery = device.batteryAvailable ? ` ${Math.round(device.battery * 100)}%` : "";
            return name + battery;
        }
        
        return "Disconnected";
    }

    function togglePower() {
        if (Bluetooth.defaultAdapter) {
            Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled
        }
    }

    function launchApp() {
        let entry = DesktopEntries.byId("io.github.kaii_lb.Overskride");
        if (entry) {
            entry.execute();
        }
    }
}