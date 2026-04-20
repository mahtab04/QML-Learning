import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: qsTr("Value Controls")
    Layout.fillWidth: true

    function reset() {
        volumeSlider.value = 55
        speedDial.value = 45
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        RowLayout {
            Layout.fillWidth: true

            Label {
                text: qsTr("Volume")
                Layout.preferredWidth: 70
            }

            Slider {
                id: volumeSlider
                Layout.fillWidth: true
                from: 0
                to: 100
                value: 55
            }

            Label {
                text: Math.round(volumeSlider.value) + "%"
                Layout.preferredWidth: 52
            }
        }

        ProgressBar {
            Layout.fillWidth: true
            from: 0
            to: 1
            value: volumeSlider.value / 100
        }

        RowLayout {
            Layout.fillWidth: true

            Label {
                text: qsTr("Speed")
                Layout.preferredWidth: 70
            }

            Dial {
                id: speedDial
                from: 0
                to: 100
                value: 45
            }

            Label {
                text: qsTr("Value: %1").arg(Math.round(speedDial.value))
            }
        }
    }
}
