import "root:/config"
import "root:/utils"
import "root:/widgets/network"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

Scope {
	id: root

    required property var activePlayer
    property bool shouldShowQuicksettings: false

    PanelWindow {
        id: rootWindow
        visible: root.shouldShowQuicksettings

        exclusionMode: ExclusionMode.Ignore
        focusable: true

        Component.onCompleted: {
            if (this.WlrLayershell != null) {
                this.WlrLayershell.layer = WlrLayer.Overlay;
            }
        }

        anchors.top: true
        anchors.right: true
        margins.right: screen.width * 0.005
        margins.top: screen.height / 15

        implicitWidth: 490
        implicitHeight: screen.height - 100
        color: "transparent"
        mask: Region { item: internalContentLoader }

        Loader {
            id: internalContentLoader
            active: root.shouldShowQuicksettings

            sourceComponent: Component {
                WrapperRectangle {
                    id: columnLayoutWrapper
                    color: Appearance.colors.surface
                    radius: Appearance.radii.large * 1.5
                    margin: 16
                    clip: true

                    ColumnLayout {
                        id: columnLayout
                        spacing: 10

                        Behavior on implicitHeight {
                            animation: Appearance.animations.expressiveEnter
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
                                expanded: networkListLoader.expanded
                                secondCommand: function() {
                                    bluetoothListLoader.expanded = false
                                    networkListLoader.expanded = !networkListLoader.expanded
                                }
                            }

                            QsTile {
                                id: bluetoothTile
                                hasExtra: true
                                title: "Bluetooth"
                                active: BluetoothState.isPowered
                                iconPath: BluetoothState.iconPath
                                command: BluetoothState.togglePower
                                summary: BluetoothState.summary
                                expanded: bluetoothListLoader.expanded
                                secondCommand: function() {
                                    networkListLoader.expanded = false
                                    bluetoothListLoader.expanded = !bluetoothListLoader.expanded
                                }
                            }
                        }

                        LazyNetworkList {
                            id: networkListLoader

                            sourceComponent: WifiList {
                                opacity: networkListLoader.expanded ? 1.0 : 0.0
                            }
                        }

                        LazyNetworkList {
                            id: bluetoothListLoader

                            sourceComponent: BluetoothList {
                                opacity: bluetoothListLoader.expanded ? 1.0 : 0.0
                            }
                        }

                        RowLayout {
                            spacing: 10
                            Layout.fillWidth: true

                            visible: implicitHeight > 0
                            implicitHeight: (networkListLoader.expanded || bluetoothListLoader.expanded) ? 0.0 : caffieneTile.implicitHeight

                            Behavior on implicitHeight {
                                animation: Appearance.animations.expressiveEnter
                            }

                            QsTile {
                                id: caffieneTile
                                title: "Caffiene"
                                summary: CaffieneState.summary
                                iconPath: "../assets/caffiene.svg"
                                active: CaffieneState.enabled
                                command: CaffieneState.toggle
                                secondCommand: function() {}
                            }

                            QsTile {
                                id: powerTile
                                title: "Power Mode"
                                summary: PowerState.summary
                                active: PowerState.active
                                iconPath: "../assets/energy_saving.svg"
                                command: PowerState.toggle
                                secondCommand: function() {}

                                Component.onCompleted: {
                                    PowerState.check()
                                }
                            }
                        }

                        WrapperItem {
                            topMargin: 8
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
