import "root:/config"
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

Item {
    id: root

    property alias sourceComponent: networkListLoader.sourceComponent

    property bool expanded: false

    Layout.preferredHeight: expanded ? networkListLoader.item.implicitHeight : 0
    Layout.fillWidth: true

    visible: networkListLoader.active > 0 || expanded
    clip: true 

    opacity: root.expanded ? 1.0 : 0.0

    Behavior on Layout.preferredHeight {
        animation: Appearance.animations.expressiveEnter
    }

    Behavior on opacity {
        NumberAnimation {
            duration: Appearance.animations.elementMoveEnter.duration
            easing.type: Easing.InOutQuad
        }
    }

    Timer {
        id: destructionTimer
        interval: 100
        running: false

        onTriggered: {
            if (!expanded) networkListLoader.active = false
        }
    }

    onExpandedChanged: {
        if (expanded) {
            destructionTimer.running = false
            networkListLoader.active = true
        } else {
            destructionTimer.running = true
        }
    }

    Loader {
        id: networkListLoader

        anchors.fill: parent
        width: parent.width
        
        active: false
        asynchronous: false
    }
}