import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: qsTr("Selection & Toggles")
    Layout.fillWidth: true

    function reset() {
        roleCombo.currentIndex = 0
        rememberCheck.checked = false
        darkSwitch.checked = false
        notificationsSwitch.checked = true
        maleRadio.checked = true
        ageSpin.value = 25
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Label { text: qsTr("Role:") }

            ComboBox {
                id: roleCombo
                Layout.fillWidth: true
                model: ["Developer", "Tester", "Designer", "Manager"]
            }

            Label { text: qsTr("Age:") }

            SpinBox {
                id: ageSpin
                from: 18
                to: 65
                value: 25
            }
        }

        RowLayout {
            Layout.fillWidth: true

            CheckBox {
                id: rememberCheck
                text: qsTr("Remember me")
            }

            Switch {
                id: darkSwitch
                text: qsTr("Dark mode")
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Switch {
                id: notificationsSwitch
                text: qsTr("Notifications")
                checked: true
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 18

            Label {
                text: qsTr("Gender:")
            }

            RadioButton {
                id: maleRadio
                text: qsTr("Male")
                checked: true
                ButtonGroup.group: genderGroup
            }

            RadioButton {
                text: qsTr("Female")
                ButtonGroup.group: genderGroup
            }

            RadioButton {
                text: qsTr("Other")
                ButtonGroup.group: genderGroup
            }
        }
    }

    ButtonGroup {
        id: genderGroup
    }
}
