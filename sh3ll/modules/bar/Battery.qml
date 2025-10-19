import QtQuick
import Quickshell
import Quickshell.Services.UPower

Item {
    id: batteryRoot

    // Customizable properties
    property int fontSize: 12
    property string fontFamily: "JetBrains Mono Nerd Font"
    property color textColor: "#ffffff"
    property color lowBatteryColor: "#f38ba8"    // Red for low battery
    property color chargingColor: "#a6e3a1"      // Green when charging
    property int lowBatteryThreshold: 20         // Show warning below this %
    property bool showPercentage: true
    property bool showIcon: true
    property int spacing: 6

    // Auto-size to content
    implicitWidth: batteryRow.implicitWidth
    implicitHeight: batteryRow.implicitHeight

    // Try to get battery - use displayDevice which is the primary battery
    property var battery: UPower.displayDevice

    // Debug: Log battery info on startup
    Component.onCompleted: {
        console.log("Battery module loaded");
        console.log("UPower displayDevice:", battery);
        if (battery) {
            console.log("Battery percentage (raw):", battery.percentage);
            console.log("Battery percentage (as %):", battery.percentage * 100);
            console.log("Battery state:", battery.state, "(1=charging, 2=discharging)");
            console.log("Battery type:", battery.type);
        } else {
            console.log("No battery found via displayDevice");
        }
    }

    Row {
        id: batteryRow
        anchors.centerIn: parent
        spacing: batteryRoot.spacing

        // Battery icon
        Text {
            id: iconText
            visible: batteryRoot.showIcon
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: batteryRoot.fontSize
            font.family: batteryRoot.fontFamily

            // Choose icon based on battery state and level
            text: {
                if (!batteryRoot.battery)
                    return "󰂎";  // Unknown/no battery

                // Convert percentage from decimal (0.25) to whole number (25)
                var percent = batteryRoot.battery.percentage * 100;
                // Check charging state - use 'state' property instead
                var isCharging = batteryRoot.battery.state === 1; // 1 = charging, 2 = discharging

                if (isCharging) {
                    return "󰂄";  // Charging icon
                }

                // Battery level icons
                if (percent >= 90)
                    return "󰁹";
                if (percent >= 80)
                    return "󰂂";
                if (percent >= 70)
                    return "󰂁";
                if (percent >= 60)
                    return "󰂀";
                if (percent >= 50)
                    return "󰁿";
                if (percent >= 40)
                    return "󰁾";
                if (percent >= 30)
                    return "󰁽";
                if (percent >= 20)
                    return "󰁼";
                if (percent >= 10)
                    return "󰁻";
                return "󰁺";  // Very low
            }

            color: {
                if (!batteryRoot.battery)
                    return batteryRoot.textColor;

                var percent = batteryRoot.battery.percentage * 100;
                var isCharging = batteryRoot.battery.state === 1;

                if (isCharging) {
                    return batteryRoot.chargingColor;
                }

                if (percent <= batteryRoot.lowBatteryThreshold) {
                    return batteryRoot.lowBatteryColor;
                }

                return batteryRoot.textColor;
            }
        }

        // Battery percentage text
        Text {
            id: percentText
            visible: batteryRoot.showPercentage
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: batteryRoot.fontSize
            font.family: batteryRoot.fontFamily

            text: {
                if (!batteryRoot.battery) {
                    return "N/A";
                }

                // Convert from decimal to percentage
                var percent = batteryRoot.battery.percentage * 100;

                // Check if percentage is valid
                if (percent === undefined || percent === null || isNaN(percent)) {
                    return "?";
                }

                return Math.round(percent) + "%";
            }

            color: {
                if (!batteryRoot.battery)
                    return batteryRoot.textColor;

                var percent = batteryRoot.battery.percentage * 100;
                var isCharging = batteryRoot.battery.state === 1;

                if (isCharging) {
                    return batteryRoot.chargingColor;
                }

                if (percent <= batteryRoot.lowBatteryThreshold) {
                    return batteryRoot.lowBatteryColor;
                }

                return batteryRoot.textColor;
            }
        }
    }

    // Optional: Add a tooltip on hover showing more details
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true

        onEntered: {
            if (battery) {
                console.log("Battery hover - Percentage:", (battery.percentage * 100) + "%", "State:", battery.state);
            }
        }
    }
}
