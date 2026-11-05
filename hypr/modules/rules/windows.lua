-- Should fix the update popup doing weird stuff
hl.window_rule({
	match = { title = "^([Ss]team.*|[Gg]amescope|Extracting package.*|Verifying installation.*)$" },
	workspace = "name:games silent"
})

hl.window_rule({
	match = { class = "^[Ss]team$" },
	workspace = "name:games silent"
})

hl.window_rule({
	match = { class = "^.*([fF]actorio|steam_app_\\d*).*$" },
	workspace = "name:games silent"
})

hl.window_rule({
    match = {
        class = ".*",
    },
    suppress_event = "maximize activate activateFocus",
})

