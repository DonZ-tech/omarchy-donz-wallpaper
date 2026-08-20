// Estado del selector de estilo del living wallpaper.
// Consume `<command> status`, que devuelve JSON tipo waybar {text,class,tooltip}.

// Glifos monocromos legibles en la barra (no emoji, para que no desalineen).
var GLYPH = {
  topo: "☰", // ☰ capas / curvas de nivel
  flow: "≋", // ≋ flujo
  zen:  "◯"  // ◯ ensō
};
var NAME = { topo: "Topografía", flow: "Flow field", zen: "Jardín zen" };

// El status del CLI es JSON tipo waybar; nos quedamos con `class`.
function parseStyle(text) {
  try {
    var d = JSON.parse(text || "{}");
    var c = String(d["class"] || "").trim();
    if (c === "topo" || c === "flow" || c === "zen") return c;
  } catch (e) {}
  return "topo";
}

function glyphFor(s) { return GLYPH[s] || GLYPH.topo; }
function nameFor(s) { return NAME[s] || s; }
function nextOf(s) { return s === "topo" ? "flow" : (s === "flow" ? "zen" : "topo"); }
function tooltipFor(s) { return "Fondo: " + nameFor(s) + "\nClick: cambiar a " + nameFor(nextOf(s)); }

if (typeof module !== "undefined") {
  module.exports = { parseStyle: parseStyle, glyphFor: glyphFor, nameFor: nameFor, nextOf: nextOf, tooltipFor: tooltipFor, GLYPH: GLYPH };
}
