import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: qsTr("Text Input")
    Layout.fillWidth: true

    function reset() {
        userNameField.text = ""
        passwordField.text = ""
        descriptionArea.text = ""
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        TextField {
            id: userNameField
            Layout.fillWidth: true
            placeholderText: qsTr("Username")
        }

        TextField {
            id: passwordField
            Layout.fillWidth: true
            echoMode: TextInput.Password
            placeholderText: qsTr("Password")
        }

        TextArea {
            id: descriptionArea
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            placeholderText: qsTr("Short bio / notes")
            wrapMode: Text.Wrap
        }
    }
}
