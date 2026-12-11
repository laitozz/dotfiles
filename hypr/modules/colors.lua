----------------
---- COLORS ----
----------------

G.colors = {}

local mg = require("matugen_gen_colors")

for name, color in pairs(mg) do
	G.colors[name] = color
end
