-- See https://wiki.hypr.land/configuring/core/rules/
-- Example window rules that are useful
local ws = require("scripts/ws").ws

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Floating
--- system
hl.window_rule({match = {title = "^(Open File)(.*)$" },                      center = true                                            })
hl.window_rule({match = {title = "^(Open File)(.*)$" },                      float = true                                             })
hl.window_rule({match = {title = "^(Select a File)(.*)$" },                  center = true                                            })
hl.window_rule({match = {title = "^(Select a File)(.*)$" },                  float = true                                             })
hl.window_rule({match = {title = "^(Open Folder)(.*)$" },                    center = true                                            })
hl.window_rule({match = {title = "^(Open Folder)(.*)$" },                    float = true                                             })
hl.window_rule({match = {title = "^(Save As)(.*)$" },                        center = true                                            })
hl.window_rule({match = {title = "^(Save As)(.*)$" },                        float = true                                             })
hl.window_rule({match = {title = "^(Library)(.*)$" },                        center = true                                            })
hl.window_rule({match = {title = "^(Library)(.*)$" },                        float = true                                             })
hl.window_rule({match = {title = "^(File Upload)(.*)$" },                    center = true                                            })
hl.window_rule({match = {title = "^(File Upload)(.*)$" },                    float = true                                             })
hl.window_rule({match = {title = "^(.*)(wants to save)$" },                  center = true                                            })
hl.window_rule({match = {title = "^(.*)(wants to save)$" },                  float = true                                             })
hl.window_rule({match = {title = "^(.*)(wants to open)$" },                  center = true                                            })
hl.window_rule({match = {title = "^(.*)(wants to open)$" },                  float = true                                             })

--- files
hl.window_rule({match = {class = "xdg-desktop-portal-gtk"},                  float = true                                             })
hl.window_rule({match = {class = "xdg-desktop-portal-gtk"},                  center = true                                            })
hl.window_rule({match = {class = "xdg-desktop-portal-gtk" },                 size = {"(monitor_w*0.45)", "(monitor_h*0.50)"}          })

--- apps
hl.window_rule({match = {class = "^(com.saivert.pwvucontrol)$" },            float = true                                             })
hl.window_rule({match = {class = "^(com.saivert.pwvucontrol)$" },            size = {"(monitor_w*0.45)", "(monitor_h*0.31)"}          })
hl.window_rule({match = {class = "^(com.saivert.pwvucontrol)$" },            center = true                                            })

-- hl.window_rule({match = {title = "^(cava)$" },                      float = true})
-- hl.window_rule({match = {title = "^(cava)$" },                  center = true})

-- Picture-in-Picture
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, float = true                                    })
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, keep_aspect_ratio = true                        })
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, move = {"(monitor_w*0.73)", "(monitor_h*0.72)"} })
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, size = {"(monitor_w*0.25)", "(monitor_h*0.25)"} })
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, float = true                                    })

--- auto pin
hl.window_rule({match = {title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, pin = true                                      })

hl.window_rule({
    match = { class = "dev.zed.Zed" },
    workspace = ws(2, 2),
})

hl.window_rule({
    match = { class = "^(obsidian)$" },
    workspace = ws(2, 3) .. " silent",
})

hl.window_rule({
    match = { class = "^(org.telegram.desktop|discord)$" },
    workspace = ws(2, 4) .. " silent",
})

local moved = {}
hl.on("window.title", function(w)
  if moved[w.address] then return end
  local t = w.title or ""
  if t:find("YouTube — Mozilla Firefox$") or t:find("Tape Operator — Mozilla Firefox$") then
    hl.dispatch(hl.dsp.window.move({ window = w, workspace = "1", follow = false }))
    moved[w.address] = true
  end
end)

hl.on("window.close", function(w)
  moved[w.address] = nil
end)
