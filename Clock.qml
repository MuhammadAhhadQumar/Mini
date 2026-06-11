import Quickshell
import QtQuick

Rectangle {
    height: 28
    width: root.width + 35
    radius: 12
    //border.width: 1
    //border.color: Colors.color16
    color: Colors.background
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    Text {
        id: root
        text: Time.time
        color: Colors.color15Light
        anchors.centerIn: parent
        font.pixelSize: 15
        font.bold: true
        font.family: 'JetBrainsMono Nerd Fonts Propo'
    }
    MouseArea {
        cursorShape: Qt.PointingHandCursor
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            parent.opacity = 0.9;
        }
        onExited: {
            parent.opacity = 1;
        }
    }
}
