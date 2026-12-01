import QtQuick
import Quickshell
import qs.Ui

BarWidget {
  id: root
  moduleName: "tomydng.translate-popup"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\u{F05CA}"
    tooltipText: "Translate Popup"
    onPressed: function(mouseButton) {
      if (mouseButton !== Qt.LeftButton) return
      const script = decodeURIComponent(Qt.resolvedUrl("launch").toString().replace(/^file:\/\//, ""))
      Quickshell.execDetached(["bash", script])
    }
  }
}
