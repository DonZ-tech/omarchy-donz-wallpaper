import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui
import "Model.js" as Model

// Icono en la barra de Omarchy que cicla el estilo de un living wallpaper
// (topo → flow → zen). Lee el estilo actual con `<command> status` y, al
// pulsar, ejecuta `<command> cycle`. El comando es configurable (setting
// `command`) y se invoca vía bash -lc para heredar el PATH completo.
BarWidget {
  id: root
  moduleName: "donz.wallpaper"

  readonly property string command: String(setting("command", "mwm-wallpaper-style"))
  readonly property int pollSeconds: Math.max(5, Number(setting("pollSeconds", 15)))

  // Estilo activo; se actualiza tras cada lectura de status.
  property string style: "topo"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  function refresh() {
    if (query.running) return
    query.running = true
  }

  function doCycle() {
    // Feedback inmediato del glifo y ciclo real del estilo.
    root.style = Model.nextOf(root.style)
    Quickshell.execDetached(["bash", "-lc", root.command + " cycle"])
    settle.restart()
  }

  // Lee el estilo activo (JSON tipo waybar del CLI).
  Process {
    id: query
    command: ["bash", "-lc", root.command + " status"]
    running: false
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.style = Model.parseStyle(text)
    }
  }

  Timer {
    interval: root.pollSeconds * 1000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }

  // Tras ciclar, relee el estilo ya persistido.
  Timer {
    id: settle
    interval: 700
    repeat: false
    onTriggered: root.refresh()
  }

  Connections {
    target: root
    ignoreUnknownSignals: true
    function onBroadcast(name) { if (name === "refresh") root.refresh() }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: Model.glyphFor(root.style)
    tooltipText: Model.tooltipFor(root.style)
    onPressed: function(b) { root.doCycle() }
  }
}
