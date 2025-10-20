import QtQuick
import Quickshell
import Quickshell.Hyprland

PanelWindow {
    id: panel

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: 22

    margins {
        top: 0
        left: 0
        right: 0
    }

    Rectangle {
        id: bar
        anchors.fill: parent
        color: "#1e1e2e"

        // Left row
        Row {
            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
                leftMargin: 10
            }
            spacing: 15

            Workspaces {
                id: workspaces
                anchors.verticalCenter: parent.verticalCenter
            }

            KeyboardLayout {
                id: keyboardLayout
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        // Right row
        Row {
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
                rightMargin: 10
            }
            spacing: 15

            Battery {
                id: battery
                anchors.verticalCenter: parent.verticalCenter
            }

            Clock {
                id: clock
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }
}
