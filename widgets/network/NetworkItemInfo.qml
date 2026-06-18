import "root:/config"
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

QtObject {
    required property string title
    required property bool connected
    required property string iconPath
    required property string itemId
    required property bool changing
    required property bool secured
}