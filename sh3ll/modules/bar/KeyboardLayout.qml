import QtQuick
import Quickshell
import Quickshell.Hyprland

Item {
    id: keyboardRoot

    // Customizable properties
    property int fontSize: 12
    property string fontFamily: "JetBrains Mono Nerd Font"
    property color textColor: "#ffffff"
    property color backgroundColor: "transparent"
    property int paddingHorizontal: 8
    property int paddingVertical: 2
    property int borderRadius: 4
    property bool showIcon: true
    property string icon: "󰌌 "  // Keyboard icon from Nerd Fonts
    property bool uppercase: true  // Show layout in uppercase (US vs us)

    // Auto-size to content
    implicitWidth: layoutContainer.implicitWidth
    implicitHeight: layoutContainer.implicitHeight

    Rectangle {
        id: layoutContainer
        anchors.centerIn: parent

        implicitWidth: layoutRow.implicitWidth + (keyboardRoot.paddingHorizontal * 2)
        implicitHeight: layoutRow.implicitHeight + (keyboardRoot.paddingVertical * 2)

        color: keyboardRoot.backgroundColor
        radius: keyboardRoot.borderRadius

        Row {
            id: layoutRow
            anchors.centerIn: parent
            spacing: 4

            // Keyboard icon
            Text {
                id: iconText
                visible: keyboardRoot.showIcon
                anchors.verticalCenter: parent.verticalCenter
                text: keyboardRoot.icon
                color: keyboardRoot.textColor
                font.pixelSize: keyboardRoot.fontSize
                font.family: keyboardRoot.fontFamily
            }

            // Layout name
            Text {
                id: layoutText
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: keyboardRoot.fontSize
                font.family: keyboardRoot.fontFamily
                color: keyboardRoot.textColor

                text: {
                    // Get the active keyboard layout from Hyprland
                    var kb = Hyprland.focusedMonitor?.activeKeyboard;
                    if (!kb || !kb.layout)
                        return "N/A";

                    var layout = kb.layout;

                    // Extract just the layout code (e.g., "English (US)" -> "US")
                    // Common formats: "English (US)", "Russian", "us", etc.
                    var match = layout.match(/\(([^)]+)\)/);  // Extract text in parentheses
                    if (match) {
                        layout = match[1];
                    }

                    // If uppercase is enabled, convert to uppercase
                    return keyboardRoot.uppercase ? layout.toUpperCase() : layout;
                }
            }
        }
    }

    // Optional: Click to switch to next layout
    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            // Switch to next keyboard layout
            Hyprland.dispatch("switchxkblayout", "next");
        }

        // Tooltip behavior could be added here
        hoverEnabled: true
    }
}
