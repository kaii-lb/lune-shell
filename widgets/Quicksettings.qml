import "root:/config"
import "root:/utils"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Bluetooth

Scope {
	id: root

    required property var activePlayer
    property bool shouldShowQuicksettings: false

    LazyLoader {
        active: root.shouldShowQuicksettings

        PanelWindow {
            id: rootWindow
            exclusionMode: ExclusionMode.Ignore

            Component.onCompleted: {
				if (this.WlrLayershell != null) {
					this.WlrLayershell.layer = WlrLayer.Overlay;
				}
			}

            anchors.top: true
            anchors.right: true
            margins.right: screen.width * 0.005
            margins.top: screen.height / 15

            implicitWidth: 500
            implicitHeight: columnLayout.height + 32
            color: "transparent"

            Rectangle {
                anchors.fill: parent
                color: Appearance.colors.surface
                radius: Appearance.radii.large * 1.5
                
                WrapperItem {
                    margin: 16 
                
                    ColumnLayout {
                        id: columnLayout
                        spacing: 10

                        Behavior on implicitHeight {
                            animation: Appearance.animations.elementMoveEnter.numberAnimation.createObject(this)
                        }

                        QuicksettingsHeaderBar {
                            Layout.minimumWidth: rootWindow.width - 16*2

                            closeFunction: function() {
                                root.shouldShowQuicksettings = false
                            }
                        }

                        RowLayout {
                            spacing: 10
                            Layout.fillWidth: true

                            QsTile {
                                id: networkTile
                                hasExtra: true
                                title: NetworkState.connectionName
                                summary: NetworkState.state
                                active: NetworkState.wifiEnabled
                                iconPath: NetworkState.iconPath
                                command: NetworkState.togglePower
                                secondCommand: NetworkState.launchApp
                            }

                            QsTile {
                                id: bluetoothTile
                                hasExtra: true
                                title: "Bluetooth"
                                active: BluetoothState.isPowered
                                iconPath: BluetoothState.iconPath
                                command: BluetoothState.togglePower

                                summary: BluetoothState.summary

                                secondCommand: BluetoothState.launchApp
                            }
                        }

                        RowLayout {
                            spacing: 10
                            Layout.fillWidth: true

                            QsTile {
                                id: caffieneTile
                                title: "Caffiene"
                                summary: CaffieneState.summary
                                iconPath: "/home/kaii/.config/quickshell/assets/caffiene.svg"
                                active: CaffieneState.enabled
                                command: CaffieneState.toggle
                                secondCommand: function() {}
                            }

                            QsTile {
                                id: powerTile
                                title: "Power Mode"
                                summary: PowerState.summary
                                active: PowerState.active
                                iconPath: "/home/kaii/.config/quickshell/assets/energy_saving.svg"
                                command: PowerState.toggle
                                secondCommand: function() {}

                                Component.onCompleted: {
                                    PowerState.check()
                                }
                            }
                        }

                        WrapperItem {
                            topMargin: 16
                            Layout.fillWidth: true
                            Layout.horizontalStretchFactor: 1

                            ColumnLayout {
                                spacing: 16

                                MaterialSlider {
                                    icon: VolumeState.iconPath
                                    value: VolumeState.volume

                                    iconSize: 34
                                    paddingLeft: 0.5
                                    paddingTop: 1

                                    onSlide: VolumeState.setVolume
                                }

                                MaterialSlider {
                                    icon: BrightnessState.iconPath
                                    value: BrightnessState.percent

                                    iconSize: 24
                                    paddingLeft: 5.5
                                    paddingTop: 9.5

                                    onSlide: BrightnessState.setBrightness
                                }
                            }
                        }

                        WrapperItem {
                            topMargin: 16
                            Layout.fillWidth: true
                            visible: root.activePlayer !== undefined && activePlayer !== null

                            Loader {
                                active: root.activePlayer !== undefined && activePlayer !== null
                                
                                sourceComponent: MediaPlayer {
                                    activePlayer: root.activePlayer
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
