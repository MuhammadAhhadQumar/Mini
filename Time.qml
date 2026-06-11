pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property string time: ''
    property string date: ''
    Process {
        id: timeProc
        command: ['date', '+%a %b %d %I:%M %p']
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                var parts = this.text.trim().split(' ');
                root.time = parts[3] + " " + parts[4];
                root.date = parts[0] + " " + parts[2];
            }
        }
    }
    Timer {
        interval: 60000
        running: true
        repeat: true
        onTriggered: {
            timeProc.running = true;
        }
    }
}
