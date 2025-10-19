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

    implicitHeight: 20

    margins {
        top: 0
        left: 0
        right: 0
    }

    Rectangle {
        id: bar
        anchors.fill: parent
        color: "#6c7086"
        //border.color: "ffffff"
        //border.width: 3
        Row {
            id: workspacesRow

            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
                leftMargin: 10
            }
            spacing: 8

            Repeater {
                model: Hyprland.workspaces

                Rectangle {
                    width: 14
                    height: 14
                    radius: 4
                    color: modelData.active ? "green" : "red"
                    //border.color: "#555555"
                    //border.width: 1

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Hyprland.dispatch("workspaces " + modelData.id)
                    }

                    Text {
                        text: modelData.id
                        anchors.centerIn: parent
                        font.pixelSize: 12
                        font.family: "JetBrains Mono Nerd Font"
                    }
                }
            }
            // Fallback if no workspaces available
            Text {
                visible: Hyprland.workspaces.length === 0
                text: "No workspaces"
                color: "#ffffff"
                font.pixelSize: 10
            }
        }
        Text {
            id: timeDisplay
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
                rightMargin: 4
            }

            property string currentTime: ""

            text: currentTime
            color: "#ffffff"
            font.pixelSize: 12
            font.family: "JetBrains Mono Nerd Font"

            // Update time every second
            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: {
                    var now = new Date();
                    timeDisplay.currentTime = Qt.formatDate(now, "MM dd") + "|" + Qt.formatTime(currentTime, "HH:mm");
                }
            }
        }
    }
}
