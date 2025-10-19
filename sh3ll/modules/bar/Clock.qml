import QtQuick

Item {
    id: clockRoot

    // Expose the clock as a configurable component
    property int fontSize: 12
    property string fontFamily: "JetBrains Mono Nerd Font"
    property color textColor: "#ffffff"
    property string dateFormat: "dd.MM"
    property string timeFormat: "HH:mm"
    property string separator: "|"

    // Auto-size to content
    implicitHeight: timeDisplay.implicitHeight
    implicitWidth: timeDisplay.implicitWidth

    Text {
        id: timeDisplay
        anchors.centerIn: parent

        property string currentTime: ""

        text: currentTime
        color: clockRoot.textColor
        font.pixelSize: clockRoot.fontSize
        font.family: clockRoot.fontFamily

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                var now = new Date();
                timeDisplay.currentTime = Qt.formatDate(now, clockRoot.dateFormat) + clockRoot.separator + Qt.formatTime(now, clockRoot.timeFormat);
            }
            Component.onCompleted: {
                var now = new Date();
                timeDisplay.currentTime = Qt.formatDate(now, clockRoot.dateFormat) + clockRoot.separator + Qt.formatTime(now, clockRoot.timeFormat);
            }
        }
    }
}
