-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("wal -R -s &")
    hl.exec_cmd("awww-daemon &")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("emacs --daemon")
    hl.exec_cmd("hyprsunset")
    hl.exec_cmd("dsh web --no-open") --NOTE: this uses 300mb of ram
    hl.exec_cmd("FCC_OPEN_BROWSER=false fcc-server")
    hl.exec_cmd("wl-paste --type text  --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd(G.terminal, { workspace = "1 silent" })
    hl.exec_cmd(G.browser, { workspace = "2 silent" })
    hl.exec_cmd(G.emacs .. " -a 'emacs'", { workspace = "9 silent" })
    hl.exec_cmd("qutebrowser", { workspace = "10 silent" })
end)

