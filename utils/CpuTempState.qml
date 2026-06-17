import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Hyprland
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root

    property int temperature: 0

    FileView {
        id: temperatureFile
        path: "/sys/class/thermal/thermal_zone10/temp"

        onTextChanged: {
            root.temperature = temperatureFile.text().trim() / 1000;
        }
        
        onLoaded: {
            root.temperature = temperatureFile.text().trim() / 1000;
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: temperatureFile.reload()
    }
}