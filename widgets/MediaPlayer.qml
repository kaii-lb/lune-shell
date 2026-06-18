import "root:/config"
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Mpris

WrapperRectangle {
    id: root
    required property var activePlayer
    property double length: activePlayer?.length ?? 0
    property double position: activePlayer?.position ?? 0
    property string playerName: activePlayer?.identity ?? "Unknown"

    implicitHeight: activePlayer != null ? 190 : -40
    visible: activePlayer != null
    Layout.fillWidth: true
    
    color: Appearance.colors.surfacePressed
    radius: Appearance.radii.large

    WrapperItem {
        margin: 12
        
        ColumnLayout {
            spacing: 12

            RowLayout {
                spacing: Appearance.spacing.xLarge
                Layout.alignment: Qt.AlignTop
                
                ClippingRectangle {
                    radius: Appearance.radii.large - 12
                    height: 96
                    width: 96

                    Image {
                        source: activePlayer.trackArtUrl
                        width: parent.width
                        height: parent.width
                        sourceSize.width: 256
                        sourceSize.height: 256
                        fillMode: Image.PreserveAspectCrop
                        cache: true
                        asynchronous: true
                    }
                }

                WrapperItem {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    
                    ColumnLayout {
                        spacing: 2

                        Text {
                            id: titleText
                            text: activePlayer.trackTitle.length > 16 ? activePlayer.trackTitle.substring(0, 16) + "..." : activePlayer.trackTitle
                            color: Appearance.colors.text

                            font.pointSize: 14
                            font.weight: Font.Bold
                            font.family: Appearance.fontFamily

                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }

                        Text {
                            text: activePlayer.trackArtist.length > 16 ? activePlayer.trackArtist.substring(0, 16) + "..." : activePlayer.trackArtist
                            color: Appearance.colors.textDim
                            
                            font.pointSize: 11
                            font.family: Appearance.fontFamily
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }
                    }
                }

                WrapperRectangle {
                    id: mediaPlayerTitle
                    Layout.alignment: Qt.AlignTop + Qt.AlignRight
                    color: Appearance.colors.primary
                    topMargin: 4
                    leftMargin: 8
                    bottomMargin: 4
                    rightMargin: 8
                    radius: Appearance.radii.full

                    Text {
                        text: playerName
                        color: Appearance.colors.primaryText
                        
                        font.pointSize: 10.5
                        font.weight: Font.Bold
                        font.family: Appearance.fontFamily
                        horizontalAlignment: Text.AlignRight

                        MouseArea {
                            cursorShape: activePlayer.canRaise ? Qt.PointingHandCursor : Qt.ArrowCursor
                            acceptedButtons: activePlayer.canRaise ? Qt.LeftButton : Qt.NoButton
                            
                            anchors.fill: parent

                            onClicked: activePlayer.raise()
                        }
                    }
                }
            }

            RowLayout {
                spacing: 4

                Timer {
                    running: activePlayer.playbackState == MprisPlaybackState.Playing
                    
                    interval: 1000
                    repeat: true
                    
                    onTriggered: {
                        root.position = activePlayer.position

                        var date = new Date(0);
                        date.setSeconds(activePlayer.position);
                        var formattedTime = date.toLocaleTimeString(Qt.locale(), "mm:ss")
                        currentPosition.text = formattedTime
                    }
                }

                Text {
                    id: currentPosition
                    text: {
                        var date = new Date(0);
                        date.setSeconds(activePlayer.position);
                        date.toLocaleTimeString(Qt.locale(), "mm:ss")
                    }
                    color: Appearance.colors.textDim
                    font.pointSize: 11
                    font.family: Appearance.fontFamily

                    Layout.minimumWidth: 50
                }

                Slider {
                    id: control
                    from: 0
                    to: root.length

                    value: root.position

                    Layout.fillWidth: true
                    implicitHeight: 16

                    onMoved: {
                        if (activePlayer.canSeek) {
                            var offset = value - root.position
                            activePlayer.seek(offset)
                        }
                    }

                    background: Rectangle {
                        x: control.leftPadding
                        y: control.topPadding + control.availableHeight / 2 - height / 2
                        implicitWidth: 200
                        implicitHeight: control.availableHeight


                        width: control.availableWidth
                        radius: Appearance.radii.full
                        color: Appearance.colors.surfaceDark

                        Rectangle {
                            width: control.visualPosition * parent.width
                            height: parent.height
                            color: Appearance.colors.primary
                            radius: Appearance.radii.full
                        }
                    }

                    handle: Rectangle {
                        implicitWidth: 0
                        implicitHeight: 0
                        color: "transparent"
                        border.color: "transparent"
                    }
                }

                Timer {
                    running: activePlayer.playbackState == MprisPlaybackState.Playing
                    
                    interval: 1000
                    repeat: true
                    
                    onTriggered: {
                        root.length = activePlayer.length

                        var date = new Date(0);
                        date.setSeconds(activePlayer.length);
                        var formattedTime = date.toLocaleTimeString(Qt.locale(), "mm:ss")
                        currentLength.text = formattedTime
                    }
                }

                Text {
                    id: currentLength
                    text: {
                        var date = new Date(0);
                        date.setSeconds(activePlayer.length);
                        date.toLocaleTimeString(Qt.locale(), "mm:ss")
                    }
                    color: Appearance.colors.textDim
                    horizontalAlignment: Text.AlignRight
                    font.pointSize: 11
                    font.family: Appearance.fontFamily

                    Layout.minimumWidth: 50
                }
            }

            WrapperItem {
                topMargin: 0
                Layout.alignment: Qt.AlignHCenter
                
                RowLayout {
                    spacing: 8

                    Button {
                        id: skipBackButton
                        icon.source: "../assets/skip_backwards.svg"
                        icon.color: Appearance.colors.primaryText
                        icon.width: 20
                        icon.height: 20

                        onClicked: activePlayer.previous()

                        background: Rectangle {
                            implicitWidth: 24
                            implicitHeight: 24
                            color: skipBackButton.down ? Appearance.colors.primaryPressed : Appearance.colors.primary
                            radius: Appearance.radii.large
                        }

                        HoverHandler {
                            cursorShape: Qt.PointingHandCursor // Set the cursor shape when hovering
                        }
                    }

                    Button {
                        id: playPauseButton
                        icon.source: activePlayer.isPlaying ? "../assets/pause.svg" : "../assets/play.svg"
                        icon.color: Appearance.colors.primaryText
                        icon.width: 20
                        icon.height: 20

                        onClicked: activePlayer.togglePlaying()

                        background: Rectangle {
                            implicitWidth: 24
                            implicitHeight: 24
                            color: playPauseButton.down ? Appearance.colors.primaryPressed : Appearance.colors.primary
                            radius: Appearance.radii.large
                        }

                        HoverHandler {
                            cursorShape: Qt.PointingHandCursor // Set the cursor shape when hovering
                        }
                    }

                    Button {
                        id: skipForwardButton
                        icon.source: "../assets/skip_forwards.svg"
                        icon.color: Appearance.colors.primaryText
                        icon.width: 20
                        icon.height: 20

                        onClicked: activePlayer.next()

                        background: Rectangle {
                            implicitWidth: 24
                            implicitHeight: 24
                            color: skipForwardButton.down ? Appearance.colors.primaryPressed : Appearance.colors.primary
                            radius: Appearance.radii.large
                        }

                        HoverHandler {
                            cursorShape: Qt.PointingHandCursor // Set the cursor shape when hovering
                        }
                    }
                }
            }
        }
    }
}