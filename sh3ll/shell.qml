import Quickshell
import QtQuick
import "modules/osd" as Osd
import "modules/bar" as Bar

ShellRoot {
    id: root

    // Loading bar component
    Bar.Bar {
        id: panel
    }

    // Loading volume OSD component
    Osd.VolumeOsd {
        id: volumeOsd
    }
}
