import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import "root:/config"
import "root:/utils"

Scope {
	id: root

	required property var quicksettingsMenu
    property string icon: "/home/kaii/.config/quickshell/assets/volume_mid.svg"
    property bool shouldShowOsd: false
    property double percent: 0.0

	Timer {
		id: hideTimer
		interval: 3000
		onTriggered: root.shouldShowOsd = false
	}

	Connections {
        target: VolumeState

		function onVolumeChanged() {
            root.percent = VolumeState.volume / 100;
            root.icon = VolumeState.iconPath
            
            root.shouldShowOsd = true;
            hideTimer.restart();
        }
    }

	Connections {
        target: BrightnessState

		function onPercentChanged() {
            root.percent = BrightnessState.percent / 100;
            root.icon = BrightnessState.iconPath
            
            root.shouldShowOsd = true;
            hideTimer.restart();
        }
    }

	LazyLoader {
		active: root.shouldShowOsd && !quicksettingsMenu.shouldShowQuicksettings

		PanelWindow {
			exclusionMode: ExclusionMode.Ignore

			Component.onCompleted: {
				if (this.WlrLayershell != null) {
					this.WlrLayershell.layer = WlrLayer.Overlay;
				}
			}

			anchors.bottom: true
			margins.bottom: screen.height / 5

			implicitWidth: 400
			implicitHeight: 50
			color: "transparent"

			// An empty click mask prevents the window from blocking mouse events.
			mask: Region {}

			Rectangle {
				anchors.fill: parent
				radius: height / 2
				color: Appearance.colors.surface

				RowLayout {
					anchors {
						fill: parent
						leftMargin: 10
						rightMargin: 15
					}

					IconImage {
						implicitSize: 30
						source: Qt.resolvedUrl(root.icon)
					}

					Rectangle {
						// Stretches to fill all left-over space
						Layout.fillWidth: true

						implicitHeight: 10
						radius: 20
						color: Appearance.colors.surfacePressed

						Rectangle {
							anchors {
								left: parent.left
								top: parent.top
								bottom: parent.bottom
							}

							implicitWidth: parent.width * root.percent
							radius: parent.radius
						}
					}
				}
			}
		}
	}
}
