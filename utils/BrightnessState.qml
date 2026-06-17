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
    property string iconPath: "/home/kaii/.config/quickshell/assets/brightness_1.svg"
    property int percent: 50

    FileView {
        id: brightnessFile
        path: "/tmp/current_brightness"
        
        watchChanges: true 
        onFileChanged: this.reload()

        onTextChanged: {
            root.percent = brightnessFile.text().trim();
            root.iconPath = getBrightnessIcon(root.percent);
        }
        
        onLoaded: {
            root.percent = brightnessFile.text().trim();
            root.iconPath = getBrightnessIcon(root.percent);
        }
    }

    function getBrightnessIcon(brightness) {
        if (brightness < 20) {
            return "/home/kaii/.config/quickshell/assets/brightness_1.svg"
        }

        if (brightness < 40) {
            return "/home/kaii/.config/quickshell/assets/brightness_2.svg"
        }

        if (brightness < 60) {
            return "/home/kaii/.config/quickshell/assets/brightness_3.svg"
        }

        if (brightness < 80) {
            return "/home/kaii/.config/quickshell/assets/brightness_4.svg"
        }

        return "/home/kaii/.config/quickshell/assets/brightness_5.svg"
    }

    Process {
        id: refreshBrightnessProc
        command: ["/home/kaii/.config/quickshell/scripts/get_brightness_icon.sh"]
        running: false

        stdout: SplitParser {
            onRead: data => {
                root.percent = data;
                root.iconPath = getBrightnessIcon(root.percent);
            }
        }
    }

    Timer {
        interval: 1000
        repeat: false
        running: true
        
        onTriggered: {
            refreshBrightnessProc.running = true;
        }
    }
    
    Process {
        id: brightnessSetProc
        running: false
    }

    function setBrightness(value: int) {
        root.percent = Math.max(1, value)
        
        if (brightnessSetProc.running) {
            brightnessSetProc.running = false 
        }
        
        brightnessSetProc.command = [
            "/home/kaii/.config/quickshell/scripts/get_brightness_icon.sh", 
            "set", 
            root.percent.toString() + "%"
        ]

        brightnessSetProc.running = true
    }
}
