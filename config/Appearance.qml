pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    readonly property Radii radii: Radii {}
    readonly property Colors colors: Colors {}
    readonly property Sizes sizes: Sizes {}
    readonly property Spacing spacing: Spacing {}
    readonly property Animations animations: Animations {}

    readonly property string fontFamily: "Google Sans Flex Rounded"

    component Colors: QtObject {
        readonly property color primary: "#ACC7FF"
        readonly property color primaryPressed: "#ccddff"
        readonly property color primaryText: "#0F1417"
        readonly property color background: "#800F1417"
        readonly property color secondary: '#dad0ce'
        readonly property color tertiary: "#ABFFAC"
        readonly property color surface: "#A01E333C"
        readonly property color surfaceLight: '#A046626e'
        readonly property color surfaceDark: "#A016262c"
        readonly property color surfacePressed: "#A030515f"
        readonly property color text: "#ffffff"
        readonly property color textDim: "#cccccc"
    }

    component Radii: QtObject {
        readonly property int small: 10
        readonly property int normal: 16
        readonly property int large: 32
        readonly property int full: 100
    }

    component Sizes: QtObject {
        readonly property int icon: 25
        readonly property int height: 40

        readonly property int workspaceIndicatorSizeUnfocused: 22
        readonly property int workspaceIndicatorSizeFocused: 42

        readonly property int barHeight: 60

        readonly property int barFontSize: 16
    }

    component Spacing: QtObject {
        readonly property int normal: 5
        readonly property int large: 10
        readonly property int xLarge: 16
    }

    component Animations: QtObject {
        readonly property int durationNormal: 400

        readonly property list<real> expressive: [.38,.51,.34,1.45, 1, 1]
        readonly property list<real> expressiveEffects: [0.34, 0.80, 0.34, 1.00, 1, 1]

        readonly property var expressiveEnter: NumberAnimation {
            duration: 250
            easing.type: Easing.BezierSpline
            easing.bezierCurve: [.38,.51,.34,1.45, 1, 1]
        }

        property QtObject elementMoveEnter: QtObject {
            property int duration: 400
            property int type: Easing.BezierSpline
            property list<real> bezierCurve: root.animations.expressive
            property int velocity: 650

            property NumberAnimation pureNumberAnimation: NumberAnimation {
                duration: root.animations.elementMoveEnter.duration
                easing.type: root.animations.elementMoveEnter.type
                easing.bezierCurve: root.animations.elementMoveEnter.bezierCurve
            }
            
            property Transition numberAnimation: Transition {
                NumberAnimation {
                    properties: "x,y"
                    duration: root.animations.elementMoveEnter.duration
                    easing.type: root.animations.elementMoveEnter.type
                    easing.bezierCurve: root.animations.elementMoveEnter.bezierCurve
                }
            }
        }

        property QtObject elementMoveFast: QtObject {
            property int duration: 400
            property int type: Easing.BezierSpline
            property list<real> bezierCurve: root.animations.expressiveEffects
            property int velocity: 850
            property Component colorAnimation: Component { ColorAnimation {
                duration: root.animations.elementMoveFast.duration
                easing.type: root.animations.elementMoveFast.type
                easing.bezierCurve: root.animations.elementMoveFast.bezierCurve
            }}
            property Component numberAnimation: Component { NumberAnimation {
                    duration: root.animations.elementMoveFast.duration
                    easing.type: root.animations.elementMoveFast.type
                    easing.bezierCurve: root.animations.elementMoveFast.bezierCurve
            }}
        }

        property QtObject elementMoveEnterFast: QtObject {
            property int duration: 180
            property int type: Easing.BezierSpline
            property list<real> bezierCurve: root.animations.expressive
            property int velocity: 850

            property NumberAnimation pureNumberAnimation: NumberAnimation {
                duration: root.animations.elementMoveEnterFast.duration
                easing.type: root.animations.elementMoveEnterFast.type
                easing.bezierCurve: root.animations.elementMoveEnterFast.bezierCurve
            }
            
            property Component numberAnimation: Component {
                NumberAnimation {
                    duration: root.animations.elementMoveEnterFast.duration
                    easing.type: root.animations.elementMoveEnterFast.type
                    easing.bezierCurve: root.animations.elementMoveEnterFast.bezierCurve
                }
            }
        }
    }
}

