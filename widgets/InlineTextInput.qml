import "root:/config"
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Widgets

Rectangle {
    id: root
    
    required property string placeholder
    required property var sendReply

    property string text

    implicitHeight: 40
    Layout.fillWidth: true
    radius: Appearance.radii.large

    color: Appearance.colors.surface
    border.color: replyInput.activeFocus ? Appearance.colors.primary : Appearance.colors.surfaceLight

    TextInput {
        id: replyInput
        
        color: Appearance.colors.text
        font.pointSize: 11
        font.family: Appearance.fontFamily
        verticalAlignment: Text.AlignVCenter
        
        clip: true
        
        anchors.fill: parent
        anchors.margins: 8
        
        onAccepted: sendReply(this.text)

        Keys.onEscapePressed: (event) => {
            focus = false
            event.accepted = true
        }

        Text {
            text: root.placeholder
            color: "#888888"
            font: replyInput.font

            anchors.fill: parent

            verticalAlignment: Text.AlignVCenter
            
            visible: replyInput.text.length === 0

            onTextChanged: function(newText) {
                root.text = newText
            }
        }
    }
}
