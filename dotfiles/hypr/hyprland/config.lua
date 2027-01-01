-- https://wiki.hypr.land/configuring/core/config-options/

local colors = require("hyprland.theme")
local utils = require("hyprland.utils")

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,

        col = {
            inactive_border = colors.smol,
            active_border = colors.meh,
        },

        resize_on_border = true,
        extend_border_grab_area = 4,

        layout = "scrolling",

        snap = {
            enabled = true,
            respect_gaps = true,
        }
    },

    decoration = {
        rounding = 8,
        rounding_power = 3,

        shadow = {
            enabled = true,
            range = 1,
            render_power = 1,
            color = "#00000030",
            offset = {12, 12},
        },

        blur = {
            enabled = false,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        smart_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = false,
        follow_min_visible = 0.2
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        focus_on_activate = true,
        background_color = colors.void,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },

    input = {
        kb_layout  = "us",
        numlock_by_default = true,
        repeat_delay = 200,
        repeat_rate = 36,

        accel_profile = utils.accel_profile(0.9),

        focus_on_close = 2,
    },

    cursor = {
        no_hardware_cursors = 1,
        inactive_timeout = 1,
    },

    ecosystem = {
        no_donation_nag = true,
    },
})
