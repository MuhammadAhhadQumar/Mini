import Quickshell
import QtQuick

Scope {
    Variants {
        model: Quickshell.screens
        PanelWindow {
            required property var modelData
            screen: modelData
            anchors {
                top: true
                //left: true
                //right: true

              }
              width:500
            height: 30
            margins {
                top: 7
                left: 12
                right: 12
            }   
            color: 'transparent'
            Rectangle {
                color: Colors.background
                anchors.fill: parent
                height: 40
                radius: 15
                Clock {}
                Workspaces{}
            }
        }
    }
}
