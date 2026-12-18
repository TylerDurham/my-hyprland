-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Outputs are defined in variables.lua. Positions are in logical pixels
-- (mode / scale), laid out left to right:
--
--   laptop (1600x1000)  |  Dell (1920x1080)  |  BenQ (1920x1280)
--   x = 0                  x = 1600             x = 3520

-- Laptop panel: 2560x1600 / 1.6 = 1600x1000
hl.monitor({
    output   = MONITOR1,
    mode     = "2560x1600@165",
    position = "0x0",
    scale    = 1.6,
})

-- Dell S2725QS: 2560x1440 / 1.333333 = 1920x1080
hl.monitor({
    output   = MONITOR2,
    mode     = "2560x1440@120",
    position = "1600x0",
    scale    = 1.333333,
})

-- BenQ RD280UG: 3840x2560 / 2 = 1920x1280
-- Needs a straight DP (or USB-C) cable: a DP->HDMI adapter can't carry
-- 4K@60 and the screen goes black. Native mode tops out at 60Hz.
hl.monitor({
    output   = MONITOR3,
    mode     = "3840x2560@59.98",
    position = "3520x0",
    scale    = 2,
})

-- Fallback for anything else (projectors, other displays)
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})
