import QtQuick
import Quickshell.Hyprland

Item {
    id: workspacesRoot

    // Customizable properties
    property int workspaceSize: 14
    property int spacing: 8
    property color acriveColor: "green"
    property color inactiveColor: "red"
    property int borderRadius: 4
    property int fontSize: 12
    property string fontFamily: "JetBrains Mono Nerd Font"

    // Auto-size to content
    implicitWidth: workspacesRow.implicitWidth
    implicitHeight: workspacesRow.implicitHeight

    Row {
        id: workspacesRow
        anchors.centerIn: parent
        spacing: workspacesRoot.spacing

        Repeater {
            model: Hyprland.workspaces

            Rectangle {
                width: workspacesRoot.workspaceSize
                height: workspacesRoot.workspaceSize
                radius: workspacesRoot.borderRadius
                color: modelData.active ? workspacesRoot.acriveColor : workspacesRoot.inactiveColor

                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch("workspace " + modelData.id)
                }

                Text {
                    text: modelData.id
                    anchors.centerIn: parent
                    font.pixelSize: workspacesRoot.fontSize
                    font.family: workspacesRoot.fontFamily
                }
            }
        }

        // Fallback if no workspaces available
        Text {
            visible: Hyprland.workspaces.length === 0
            text: "No workspaces"
            font.pixelSize: 10
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
