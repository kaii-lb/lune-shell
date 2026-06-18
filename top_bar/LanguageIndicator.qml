import "root:/config"
import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Widgets
import Quickshell.Hyprland

Rectangle {
    implicitWidth: Appearance.sizes.height * 1.25
    implicitHeight: Appearance.sizes.height
    color: Appearance.colors.surface
    radius: Appearance.radii.normal

    function updateLanguage(event) {
        if (event.name != "activelayout") return;

        languageIndicatorText.text = event.data.split(",")[1].split(" ")[0].substring(0,3);
    }

    Text {
        id: languageIndicatorText
        color: Appearance.colors.text

        font.bold: true
        font.pixelSize: Appearance.sizes.barFontSize - 1
        font.family: Appearance.fontFamily

        anchors.centerIn: parent

        text: "Eng"

        Component.onCompleted: {
            Hyprland.rawEvent.connect(updateLanguage)
        }
    }
}