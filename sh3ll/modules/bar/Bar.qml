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

        Row {
            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
                leftMargin: 10
            }
            spacing: 15
            Workspaces {
                id: workspaces
                anchors {
                    left: parent.left
                    verticalCenter: parent.verticalCenter
                    leftMargin: 10
                }
                // You can customize these properties if you want
                // workspaceSize: 16
                // activeColor: "#a6e3a1"
                // inactiveColor: "#45475a"
            }
            KeyboardLayout {
                id: keyboardLayout
            }
        }

        Row {
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
                rightMargin: 10
            }
            spacing: 15

            Battery {
                id: battery
            }

            Clock {
                id: clock
                // Customize if needed
                // fontSize: 14
                // textColor: "#cdd6f4"
            }
        }
    }
}
