import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Hyprland
 import Quickshell.Wayland
pragma Singleton
pragma ComponentBehavior: Bound

Singleton {
    id: root

    property alias enabled: props.enabled
    property string summary: props.summary

    onEnabledChanged: {
        props.summary = enabled ? "Active" : "Inactive"
    }

    PersistentProperties {
        id: props

        property bool enabled
        property string summary: "Inactive"

        reloadableId: "idleInhibitor"
    }

    IdleInhibitor {
        enabled: props.enabled
        window: PanelWindow {
            implicitWidth: 0
            implicitHeight: 0
            color: "transparent"
            mask: Region {}
        }
    }

    function toggle() {
        props.enabled = !props.enabled;
    }
}
