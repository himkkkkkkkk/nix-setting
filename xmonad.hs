import XMonad
import XMonad.Util.EZConfig (additionalKeysP)
import XMonad.Hooks.ManageDocks

main = xmonad $ def
    { terminal = "wezterm"
    , modMask = mod4Mask
    , layoutHook = avoidStruts $ layoutHook def
    , manageHook = manageDocks <+> manageHook def
    , startupHook = spawn "nitrogen --set-zoom-fill ~/Wallpaper/Haibara.jpg"
    } `additionalKeysP`
    [ ("M-t", spawn "wezterm")
    , ("M-f", spawn "firefox")
    , ("M-q", kill)
    , ("M-S-<Return>", spawn "wezterm")
    ]
