Config = {}

-- Helicopter models the camera works in -- the fleet in resources/[emercars]
Config.HeliModels = {
    joaat('polmav'), -- LSPD Maverick ([FIRE]/sppolmav)
    joaat('sheriffmav'), -- LSSD Maverick ([PD]/[john]/john_sapo)
    joaat('hwaymav'), -- SAHP Maverick ([PD]/[nacho]/nacho_sahp)
}

-- Text shown in the top corners of the screen while in the camera
Config.HUD = {
    -- Used only for a helicopter model that is not listed below
    DefaultDepartmentName = 'LOS SANTOS POLICE DEPARTMENT',

    -- Department name per helicopter model. `name` is shown whatever livery the helicopter
    -- turns out to be wearing, so the name follows the model even when the game reports a
    -- livery index nobody expected. Do not key a department off a livery index unless the
    -- model really does carry more than one department's markings: for one that does, add a
    -- `liveries` table of livery index -> name beside `name` and a matching index wins.
    DepartmentNames = {
        -- polmav.ytd holds two sign textures, polmav_sign_1 and polmav_sign_2, so the
        -- model has two liveries: 0 is the police skin and 1 the fire one. `name` covers
        -- a helicopter whose livery has not been set, where GetVehicleLivery reports -1.
        [joaat('polmav')] = {
            name = 'LOS SANTOS POLICE DEPARTMENT',
            liveries = {
                [0] = 'LOS SANTOS POLICE DEPARTMENT',
                [1] = 'SAN ANDREAS FIRE RESCUE',
            },
        },
        -- sheriffmav.ytd holds a single sign texture, so this one has nothing to switch
        -- between and the model name is the whole story.
        [joaat('sheriffmav')] = {
            name = "LOS SANTOS SHERIFF'S DEPARTMENT",
        },
        -- hwaymav.ytd holds hway_sign_1 and hway_sign_2, so this model has a second
        -- livery as well. Give it a `liveries` table like polmav's above if livery 1 is
        -- flown by anyone other than the Highway Patrol.
        [joaat('hwaymav')] = {
            name = 'SAN ANDREAS HIGHWAY PATROL',
        },
    },
}

-- Local client events triggered with false when the camera opens and true when it closes,
-- so other resources can hide their HUD. Leave empty if you don't need it.
Config.DisableEventsWhileHelicam = {
    'hud:toggle',
}

-- Default keys. Players who have already joined keep their own binding
-- (Settings > Key Bindings > FiveM).
Config.Keybinds = {
    ['toggle_helicam'] = {
        defaultKey = 'B',
        description = 'Toggle Helicam',
    },
    ['toggle_vision'] = {
        defaultMapper = 'MOUSE_BUTTON',
        defaultKey = 'MOUSE_RIGHT',
        description = 'Toggle Vision (Helicam)',
    },
    ['toggle_display'] = {
        defaultKey = 'Q',
        description = 'Toggle Vehicle Info Display',
    },
    ['toggle_spotlight'] = {
        defaultKey = 'U',
        description = 'Toggle Spotlight',
    },
    ['toggle_lock_on'] = {
        defaultKey = 'SPACE',
        description = 'Toggle Camera Lock On',
    },
    ['toggle_rappel'] = {
        defaultKey = 'X',
        description = 'Rappel from Helicopter',
    },
    ['spotlight_light_up'] = {
        defaultKey = 'UP',
        description = 'Increase Spotlight Brightness',
    },
    ['spotlight_light_down'] = {
        defaultKey = 'DOWN',
        description = 'Decrease Spotlight Brightness',
    },
    ['spotlight_radius_up'] = {
        defaultKey = 'RIGHT',
        description = 'Increase Spotlight Radius',
    },
    ['spotlight_radius_down'] = {
        defaultKey = 'LEFT',
        description = 'Decrease Spotlight Radius',
    },
}
