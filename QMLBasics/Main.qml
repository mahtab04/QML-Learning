import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: mainWindow
    width: 700
    height: 700
    visible: true
    title: qsTr("Basic QML")

    // Root-level bool for Step 3 toggle (avoids fragile string comparison)
    property bool step3Toggled: false

    // All positioning uses only x, y, anchors (Phase 1 topics only)

    // Page heading
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 16
        text: "Basic QML — All Steps"
        font.pixelSize: 28
        font.bold: true
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 52
        text: "Step 1 to Step 4 visible on one screen"
        color: "#444"
        font.pixelSize: 14
    }

    // Step 1 card: basic Rectangle + Text
    Rectangle {
        x: 24
        y: 90
        width: 310
        height: 260
        radius: 10
        color: "#f2f2f2"
        border.color: "#c8c8c8"
        border.width: 1

        Text {
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Step 1: Rectangle + Text"
            font.pixelSize: 16
        }

        Rectangle {
            width: 180
            height: 160
            radius: 8
            color: "steelblue"
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 18

            Text {
                anchors.centerIn: parent
                text: "Hello QML"
                color: "white"
                font.pixelSize: 22
            }
        }
    }

    // Step 2 card: property binding demo
    Rectangle {
        x: 354
        y: 90
        width: 310
        height: 260
        radius: 10
        color: "#f2f2f2"
        border.color: "#c8c8c8"
        border.width: 1

        Text {
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Step 2: Property Binding"
            font.pixelSize: 16
        }

        Rectangle {
            width: parent.width * 0.6
            height: 160
            radius: 8
            color: "steelblue"
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 18

            Text {
                anchors.centerIn: parent
                text: "width: parent.width * 0.6"
                color: "white"
                font.pixelSize: 16
            }
        }
    }

    // Step 3 card: MouseArea interaction
    Rectangle {
        x: 24
        y: 370
        width: 310
        height: 260
        radius: 10
        color: "#f2f2f2"
        border.color: "#c8c8c8"
        border.width: 1

        Text {
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Step 3: MouseArea"
            font.pixelSize: 16
        }

        Rectangle {
            width: 180
            height: 160
            radius: 8
            color: mainWindow.step3Toggled ? "tomato" : "steelblue"
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 18

            Text {
                anchors.centerIn: parent
                text: mainWindow.step3Toggled ? "Clicked" : "Click Me"
                color: "white"
                font.pixelSize: 22
            }

            MouseArea {
                anchors.fill: parent
                onClicked: mainWindow.step3Toggled = !mainWindow.step3Toggled
            }
        }
    }

    // Step 4 card: anchors.margins demo
    Rectangle {
        x: 354
        y: 370
        width: 310
        height: 260
        radius: 10
        color: "#f2f2f2"
        border.color: "#c8c8c8"
        border.width: 1

        Text {
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Step 4: anchors.margins"
            font.pixelSize: 16
        }

        // Outer box (light blue) — this is the parent
        Rectangle {
            id: outerBox
            width: 220
            height: 160
            radius: 8
            color: "#f5c542"
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 18

            // Label: shows what the outer box represents
            Text {
                anchors.top: parent.top
                anchors.topMargin: 4
                anchors.horizontalCenter: parent.horizontalCenter
                text: "parent"
                color: "#667"
                font.pixelSize: 11
            }

            // Inner box fills parent but with 20px margin on all sides
            Rectangle {
                anchors.fill: parent
                anchors.margins: 20
                radius: 8
                color: "steelblue"

                Text {
                    anchors.centerIn: parent
                    text: "child"
                    color: "white"
                    font.pixelSize: 16
                }
            }

            // Left margin arrow label
            Text {
                x: 2
                anchors.verticalCenter: parent.verticalCenter
                text: "20"
                color: "#336"
                font.pixelSize: 10
                font.bold: true
            }

            // Top margin arrow label
            Text {
                y: 16
                anchors.horizontalCenter: parent.horizontalCenter
                text: "↓ 20px gap on each side ↓"
                color: "#336"
                font.pixelSize: 10
            }
        }
    }
}
