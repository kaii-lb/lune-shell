import "root:/config"
import QtQuick
import QtQuick.Controls
import QtQuick.Shapes

BusyIndicator {
    id: control

    property color indicatorColor: Appearance.colors.primary
    property real strokeWidth: 4

    implicitHeight: 28
    implicitWidth: 28

    contentItem: Item {
        id: container
        implicitWidth: control.implicitWidth
        implicitHeight: control.implicitHeight
        
        visible: control.running

        RotationAnimator {
            target: container
            from: 0
            to: 360
            duration: 2000
            loops: Animation.Infinite
            running: control.running
        }

        Canvas {
            id: canvas
            anchors.fill: parent
            antialiasing: true
            smooth: true

            // Re-draw whenever the angles change from the animation
            property real startAngle: arcAnimProperty.startAngle
            property real sweepAngle: arcAnimProperty.sweepAngle

            onStartAngleChanged: requestPaint()
            onSweepAngleChanged: requestPaint()

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                
                // Clear previous frame
                ctx.clearRect(0, 0, width, height);
                
                // Setup high-quality stroke
                ctx.strokeStyle = control.indicatorColor;
                ctx.lineWidth = control.strokeWidth;
                ctx.lineCap = "round";

                var x = width / 2;
                var y = height / 2;
                var radius = (width - control.strokeWidth) / 2;
                
                // Convert QML degrees to Canvas radians
                var startRad = (startAngle - 90) * Math.PI / 180;
                var endRad = (startAngle + sweepAngle - 90) * Math.PI / 180;

                ctx.beginPath();
                ctx.arc(x, y, radius, startRad, endRad, false);
                ctx.stroke();
            }
        }

        // Dummy object to hold the animated properties for the canvas
        QtObject {
            id: arcAnimProperty
            property real startAngle: 0
            property real sweepAngle: 10
        }

        ParallelAnimation {
            running: control.running
            loops: Animation.Infinite

            SequentialAnimation {
                NumberAnimation {
                    target: arcAnimProperty
                    property: "sweepAngle"
                    from: 10
                    to: 270
                    duration: 1000
                    easing.type: Easing.InOutQuad
                }
                NumberAnimation {
                    target: arcAnimProperty
                    property: "sweepAngle"
                    from: 270
                    to: 10
                    duration: 1000
                    easing.type: Easing.InOutQuad
                }
            }

            SequentialAnimation {
                NumberAnimation {
                    target: arcAnimProperty
                    property: "startAngle"
                    from: 0
                    to: 180
                    duration: 1000
                    easing.type: Easing.InOutQuad
                }
                NumberAnimation {
                    target: arcAnimProperty
                    property: "startAngle"
                    from: 180
                    to: 360
                    duration: 1000
                    easing.type: Easing.InOutQuad
                }
            }
        }
    }
}