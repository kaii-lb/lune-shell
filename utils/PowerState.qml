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

    property bool active: true
    property string summary: "Balanced"

    Process {
        id: powerCheckProc
        command: ["/home/kaii/.config/hypr/scripts/minivantage.sh", "check", "power-mode"]

        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                var powerstate = this.text.replace("\n", "")

                if (powerstate == "max-power") {
                    root.summary = "Max Power"
                } else if (powerstate == "performance") {
                    root.summary = "Performance"
                } else if (powerstate == "balanced") {
                    root.summary = "Balanced"
                } else {
                    root.summary = "Power Saving"
                }

                root.active = root.summary != "Performance" && root.summary != "Max Power"
            }
        }
    }

    Process {
        id: powerToggleProc
        command: ["/home/kaii/.config/hypr/scripts/minivantage.sh", "toggle", "power-mode", "no-notification"]

        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                powerCheckProc.running = true
            }
        }
    }

    function toggle() {
        powerToggleProc.running = true;
    }

    function check() {
        powerCheckProc.running = true;
    }
}