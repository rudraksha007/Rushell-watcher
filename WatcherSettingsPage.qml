import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.modules
import "."

ColumnLayout {
    id: page
    spacing: 14

    property string matchField: "title"

    Component.onCompleted: {
        ScreenTimeService.loadDashboard();
    }

    // Custom Split Rules Card
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: ruleCol.implicitHeight + 28
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.color: Theme.outlineVariant
        border.width: 1

        ColumnLayout {
            id: ruleCol
            anchors { fill: parent; margins: 14 }
            spacing: 10

            Text {
                text: "Window Split Rules"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeTitle
                font.weight: Font.DemiBold
                color: Theme.textPrimary
            }

            Text {
                text: "Group specific window titles or classes under custom labels in ScreenTime analytics (~/.local/share/rushell/screentime.db)."
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                TextField {
                    id: classInput
                    Layout.preferredWidth: 160
                    placeholderText: "Window class (e.g. zen)"
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    background: Rectangle {
                        radius: 8
                        color: Theme.surfaceContainerHigh
                        border.color: classInput.activeFocus ? Theme.accent : Theme.outlineVariant
                    }
                }

                Rectangle {
                    implicitWidth: fieldLabel.implicitWidth + 18
                    implicitHeight: 34
                    radius: 8
                    color: Theme.surfaceContainerHigh
                    border.color: Theme.outlineVariant

                    Text {
                        id: fieldLabel
                        anchors.centerIn: parent
                        text: "Field: " + page.matchField
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.textPrimary
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: page.matchField = (page.matchField === "title") ? "initial_title" : "title"
                    }
                }

                TextField {
                    id: patternInput
                    Layout.fillWidth: true
                    placeholderText: "Title pattern (e.g. YouTube)"
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    background: Rectangle {
                        radius: 8
                        color: Theme.surfaceContainerHigh
                        border.color: patternInput.activeFocus ? Theme.accent : Theme.outlineVariant
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                TextField {
                    id: labelInput
                    Layout.fillWidth: true
                    placeholderText: "Custom label (e.g. Research)"
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    background: Rectangle {
                        radius: 8
                        color: Theme.surfaceContainerHigh
                        border.color: labelInput.activeFocus ? Theme.accent : Theme.outlineVariant
                    }
                }

                Rectangle {
                    implicitWidth: addRuleText.implicitWidth + 24
                    implicitHeight: 34
                    radius: 8
                    color: addRuleMouse.containsMouse ? Qt.lighter(Theme.accent, 1.08) : Theme.accent

                    Text {
                        id: addRuleText
                        anchors.centerIn: parent
                        text: "Add Rule"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        font.weight: Font.Medium
                        color: Theme.onPrimary
                    }

                    MouseArea {
                        id: addRuleMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            if (classInput.text.trim() && patternInput.text.trim() && labelInput.text.trim()) {
                                ScreenTimeService.addRule(classInput.text.trim(), page.matchField, patternInput.text.trim(), labelInput.text.trim());
                                patternInput.text = "";
                                labelInput.text = "";
                            }
                        }
                    }
                }
            }

            Text {
                visible: ScreenTimeService.statusMessage.length > 0
                text: ScreenTimeService.statusMessage
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: ScreenTimeService.statusIsError ? Theme.red : Theme.green
            }
        }
    }

    // Active Rules List Card
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: activeCol.implicitHeight + 28
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.color: Theme.outlineVariant
        border.width: 1

        ColumnLayout {
            id: activeCol
            anchors { fill: parent; margins: 14 }
            spacing: 8

            Text {
                text: "Active Split Rules (" + ScreenTimeService.dashboardRules.length + ")"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeTitle
                font.weight: Font.DemiBold
                color: Theme.textPrimary
            }

            Text {
                visible: ScreenTimeService.dashboardRules.length === 0
                text: "No custom split rules configured."
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textMuted
            }

            Repeater {
                model: ScreenTimeService.dashboardRules

                delegate: RowLayout {
                    id: ruleRow
                    required property var modelData
                    Layout.fillWidth: true
                    spacing: 8

                    Text {
                        Layout.fillWidth: true
                        text: ruleRow.modelData.custom_label + "  (" + ruleRow.modelData.match_class + " · " + ruleRow.modelData.match_field + " ~ \"" + ruleRow.modelData.pattern + "\")"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.textPrimary
                        elide: Text.ElideRight
                    }

                    Rectangle {
                        implicitWidth: delLabel.implicitWidth + 16
                        implicitHeight: 26
                        radius: 6
                        color: Theme.surfaceContainerHigh
                        border.color: Theme.red
                        border.width: 1

                        Text {
                            id: delLabel
                            anchors.centerIn: parent
                            text: "Delete"
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSizeSmall
                            color: Theme.red
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: ScreenTimeService.deleteRule(ruleRow.modelData.id)
                        }
                    }
                }
            }
        }
    }
}
