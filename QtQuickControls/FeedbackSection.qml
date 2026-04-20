import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: qsTr("Feedback")
    Layout.fillWidth: true

    function reset() {
        loadingSwitch.checked = false
        statusLabel.text = qsTr("Ready")
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Switch {
                id: loadingSwitch
                text: qsTr("Loading")
            }

            BusyIndicator {
                running: loadingSwitch.checked
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Button {
                text: qsTr("Submit")
                onClicked: statusLabel.text = qsTr("Submitted at %1").arg(new Date().toLocaleTimeString())
            }

            Label {
                id: statusLabel
                Layout.fillWidth: true
                text: qsTr("Ready")
                horizontalAlignment: Text.AlignRight
            }
        }
    }
}
