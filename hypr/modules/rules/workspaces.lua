hl.workspace_rule({
    workspace = "1",
	default = true,
})

for _,i in pairs(G.scrolling_workspaces) do
	hl.workspace_rule({
		workspace = tostring(i),
		layout = "scrolling",
	})
end

hl.workspace_rule({
    workspace = "name:games",
    layout = "scrolling",
})

-- So that we can have rounding on scratchpads
for i = 1, 10 do
	hl.workspace_rule({
		workspace = "" .. i,
		no_rounding = true,
		no_shadow = true,
	})
end

-- Smart gaps
hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[false]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[false]" }, rounding = 0 })
-- No gaps and borders for scrolling
for _,i in pairs(G.scrolling_workspaces) do
	hl.workspace_rule({
		workspace = tostring(i),
		no_border = true,
		gaps_out = 0,
		gaps_in = 3,
	})
end
