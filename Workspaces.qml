import QtQuick
import Quickshell
import Quickshell.Hyprland

Rectangle {
  id:root
    anchors.centerIn: parent
    anchors.verticalCenter: parent.verticalCenter
    height: row.height + 13
    width: row.width + 35
    radius: 12
    color: Colors.background
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 10
        Repeater {
            model: Hyprland.workspaces
            Rectangle {
                id: root
                property int workspaces: index + 1
                property var ws: Hyprland.workspaces.values.find(w => w.id === workspaces)
                property bool hasWindow: ws !== undefined
                property bool active: Hyprland.focusedWorkspace?.id === workspaces
                width: active ? 40 : 15
                height: 15
                color: active ? Colors.color2Dark : hasWindow ? Colors.color2 : Colors.color8
                radius: 20
                Behavior on width {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.InOutBounce
                    }
                }
                Behavior on color {
                    ColorAnimation {
                        duration: 200
                    }
                }
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: {
                        root.color = active ? Colors.color2 : hasWindow ? Colors.color2Dark : Colors.color8Dark;
                    }
                    onExited: {
                        root.color = active ? Colors.color2Dark : hasWindow ? Colors.color2 : Colors.color8;
                    }
                    onClicked: {
                        Hyprland.dispatch('workspace ' + workspaces);
                    }
                  }
                
            }
        }
    }
}
