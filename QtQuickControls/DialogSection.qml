import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: qsTr("Dialog Controls")
    Layout.fillWidth: true

    function reset() {
        dialogStatus.text = qsTr("No dialog action yet")
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Button {
                text: qsTr("Open Info Dialog")
                onClicked: infoDialog.open()
            }

            Button {
                text: qsTr("Open Confirm Dialog")
                onClicked: confirmDialog.open()
            }
        }

        Label {
            id: dialogStatus
            Layout.fillWidth: true
            text: qsTr("No dialog action yet")
        }
    }

    Dialog {
        id: infoDialog
        title: qsTr("Information")
        modal: true
        anchors.centerIn: Overlay.overlay
        standardButtons: Dialog.Ok
        onAccepted: dialogStatus.text = qsTr("Info dialog accepted")

        Label {
            text: qsTr("This is a common informational dialog.")
            padding: 12
        }
    }

    Dialog {
        id: confirmDialog
        title: qsTr("Confirmation")
        modal: true
        anchors.centerIn: Overlay.overlay
        standardButtons: Dialog.Ok | Dialog.Cancel
        onAccepted: dialogStatus.text = qsTr("Confirmed")
        onRejected: dialogStatus.text = qsTr("Cancelled")

        Label {
            text: qsTr("Do you want to continue?")
            padding: 12
        }
    }
}
