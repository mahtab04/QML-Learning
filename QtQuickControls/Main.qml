import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Material

ApplicationWindow {
    id: mainWindow
    width: 940
    height: 800
    visible: true
    title: qsTr("Qt Quick Controls - Commonly Used")

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 12

            Label {
                text: qsTr("Qt Quick Controls Showcase")
                font.bold: true
                Layout.fillWidth: true
            }

            Button {
                text: qsTr("Reset")
                onClicked: {
                    sectionTabs.currentIndex = 0
                    textInputSection.reset()
                    selectionSection.reset()
                    valueSection.reset()
                    feedbackSection.reset()
                    dialogSection.reset()
                }
            }
        }
    }

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth

        Item {
            width: Math.min(parent.width, 860)
            anchors.horizontalCenter: parent.horizontalCenter
            implicitHeight: contentLayout.implicitHeight + 32

            ColumnLayout {
                id: contentLayout
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: 16
                spacing: 18

                TabBar {
                    id: sectionTabs
                    Layout.fillWidth: true

                    TabButton {
                        text: qsTr("Text Input")
                        width: sectionTabs.count > 0 ? sectionTabs.width / sectionTabs.count : implicitWidth
                    }
                    TabButton {
                        text: qsTr("Selection")
                        width: sectionTabs.count > 0 ? sectionTabs.width / sectionTabs.count : implicitWidth
                    }
                    TabButton {
                        text: qsTr("Values")
                        width: sectionTabs.count > 0 ? sectionTabs.width / sectionTabs.count : implicitWidth
                    }
                    TabButton {
                        text: qsTr("Feedback")
                        width: sectionTabs.count > 0 ? sectionTabs.width / sectionTabs.count : implicitWidth
                    }
                    TabButton {
                        text: qsTr("Dialogs")
                        width: sectionTabs.count > 0 ? sectionTabs.width / sectionTabs.count : implicitWidth
                    }
                }

                StackLayout {
                    Layout.fillWidth: true
                    currentIndex: sectionTabs.currentIndex

                    TextInputSection {
                        id: textInputSection
                        Layout.fillWidth: true
                    }

                    SelectionSection {
                        id: selectionSection
                        Layout.fillWidth: true
                    }

                    ValueSection {
                        id: valueSection
                        Layout.fillWidth: true
                    }

                    FeedbackSection {
                        id: feedbackSection
                        Layout.fillWidth: true
                    }

                    DialogSection {
                        id: dialogSection
                        Layout.fillWidth: true
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 8
                }
            }
        }
    }
}