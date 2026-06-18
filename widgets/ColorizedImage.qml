import "root:/config"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Qt5Compat.GraphicalEffects

Item {
    id: root
    required property string source
    required property var color
    required property int size
    
    property real rotation: 0

    height: size
    width: size

    Behavior on rotation {
        NumberAnimation {
            duration: 250
            easing.type: Easing.OutBack
            easing.amplitude: 1.4
        }
    }

    IconImage {
        id: image
        source: root.source
        implicitSize: root.size
        smooth: true
        visible: false
        rotation: root.rotation
    }

    ColorOverlay {
        anchors.fill: image
        source: image
        color: root.color
        rotation: image.rotation 
    }
}