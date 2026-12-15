-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in           = 5,
        gaps_out          = 8,
        gaps_workspaces   = 10,
        border_size       = 4,

        col               = {
            active_border = {
                colors = {
                    "rgba(b4befeee)",
                    "rgba(F8BBD0EE)",
                    -- "rgba(b4befeee)",
                },
                angle = 45
            },
            inactive_border = {
                colors = {
                    "rgba(b4befe44)",
                    "rgba(F8BBD044)",
                    -- "rgba(b4befe44)",
                },
                angle = 45
            },
        },

        snap              = {
            enabled = true,
            window_gap = 8,
            monitor_gap = 10,
            respect_gaps = true
        },

        no_focus_fallback = false,
        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border  = false,
        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing     = true,

        layout            = "dwindle",
    },

    decoration = {
        rounding         = 15,
        rounding_power   = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1,
        inactive_opacity = 1,

        shadow           = {
            enabled      = true,
            range        = 5,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur             = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})



hl.config({
    -- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
    dwindle = {
        preserve_split = true, -- You probably want this
        smart_split = false,
    },
    -- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
    master = {
        new_status = "master",
    },
    -- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
    scrolling = {
        fullscreen_on_one_column = true,
    },
})
