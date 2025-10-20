import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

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

    Component.onCompleted: {
        console.log("KeyboardLayout loaded - using hyprctl method");
        layoutText.updateLayout();
    }

    // Process to run hyprctl and get keyboard info
    Process {
        id: hyprctlProcess
        command: ["hyprctl", "devices", "-j"]
        running: false

        onExited: {
            if (exitCode === 0) {
                try {
                    var data = JSON.parse(stdout);

                    // Find the main keyboard
                    if (data.keyboards && data.keyboards.length > 0) {
                        var mainKb = null;

                        // Look for the main keyboard
                        for (var i = 0; i < data.keyboards.length; i++) {
                            if (data.keyboards[i].main) {
                                mainKb = data.keyboards[i];
                                break;
                            }
                        }

                        // If no main keyboard, use first one
                        if (!mainKb) {
                            mainKb = data.keyboards[0];
                        }

                        if (mainKb && mainKb.active_keymap) {
                            var layout = mainKb.active_keymap;
                            console.log("Detected layout:", layout);

                            // Extract short code from layout name
                            // "English (US)" -> "US"
                            // "Russian" -> "RU"
                            var match = layout.match(/\(([^)]+)\)/);
                            if (match) {
                                layout = match[1];
                            } else {
                                // Try to get a meaningful short code
                                if (layout.toLowerCase().includes("english") || layout.toLowerCase().includes("us")) {
                                    layout = "US";
                                } else if (layout.toLowerCase().includes("russian") || layout.toLowerCase().includes("ru")) {
                                    layout = "RU";
                                } else {
                                    // Take first 2-3 chars
                                    layout = layout.substring(0, Math.min(3, layout.length));
                                }
                            }

                            layoutText.currentLayout = keyboardRoot.uppercase ? layout.toUpperCase() : layout;
                        }
                    }
                } catch (e) {
                    console.log("Error parsing hyprctl output:", e);
                }
            }
        }
    }

    Rectangle {
        id: layoutContainer
        anchors.fill: parent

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

                property string currentLayout: "..."

                text: currentLayout

                function updateLayout() {
                    // Trigger the process to run
                    hyprctlProcess.running = true;
                }

                // Update periodically to catch layout changes
                Timer {
                    interval: 1000
                    running: true
                    repeat: true
                    onTriggered: parent.updateLayout()
                }
            }
        }
    }

    // Click to switch to next layout
    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            // Use hyprctl to switch layout for the main keyboard
            // First, get the keyboard name
            switchProcess.running = true;
        }

        hoverEnabled: true
    }

    // Process to switch keyboard layout
    Process {
        id: switchProcess
        command: ["hyprctl", "switchxkblayout", "at-translated-set-2-keyboard", "next"]
        running: false

        onExited: {
            console.log("Layout switch attempted");
            // Update display after a short delay
            layoutText.updateLayout();
        }
    }
}
