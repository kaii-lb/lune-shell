import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Services.Pipewire
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property PwNode source: Pipewire.defaultAudioSource

    readonly property int volume: (sink.audio.volume * 100) ?? 0
    readonly property bool micMuted: source.audio?.muted ?? true

    readonly property string iconPath: {
        var icon = "/home/kaii/.config/quickshell/assets/volume_mute.svg"
        
        if (root.volume == 0) {
            icon = "/home/kaii/.config/quickshell/assets/volume_mute.svg"
        } else if (root.volume < 33) {
            icon = "/home/kaii/.config/quickshell/assets/volume_low.svg"
        } else if (root.volume < 67) {
            icon = "/home/kaii/.config/quickshell/assets/volume_mid.svg"
        } else {
            icon = "/home/kaii/.config/quickshell/assets/volume_high.svg"
        }

        return icon
    }

    PwObjectTracker {
        objects: [sink, source]
    }

    function setVolume(value) {
        if (sink) {
            sink.audio.volume = value / 100
        }
    }
}