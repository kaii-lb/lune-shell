import "root:/config"
import Quickshell
import Quickshell.Services.UPower
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root
    property var device: UPower.displayDevice

    readonly property bool isCharging: device.state == UPowerDeviceState.Charging
    readonly property string percentage: Math.round(device.percentage * 1000) / 10 + "%"
    readonly property bool dispalyTimeLeft: device.state != UPowerDeviceState.Charging && device.state != UPowerDeviceState.PendingCharge
    readonly property string timeLeft: {
        Math.round(device.timeToEmpty * 10 / (60 * 60)) / 10 + " hours"
    }

    readonly property string iconPath: {
        var percentage = Math.max(1, Math.round((device.percentage * 100 + 5) / 12.5));

        return "../assets/battery-" + percentage + ".svg";
    }
}