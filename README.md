# Ascent UI

A modern, animated, and feature-rich UI library for Roblox scripts.

**Load the library:**

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/holdertompb/Universeal/refs/heads/main/source.luau"))()
```

---

## Table of Contents

- [Library Configuration](#library-configuration)
- [Window](#window)
- [Tabs](#tabs)
- [Sections](#sections)
- [Elements](#elements)
  - [Toggle](#toggle)
  - [Keybind](#keybind)
  - [Slider](#slider)
  - [Dropdown](#dropdown)
  - [List](#list)
  - [Color](#color)
  - [Curve](#curve)
  - [Textbox](#textbox)
  - [Buttons](#buttons)
  - [Button](#button)
  - [Label](#label)
  - [SubTabs](#subtabs)
  - [Settings (Nested)](#settings-nested)
- [Players Page](#players-page)
- [Settings Page](#settings-page)
- [Notifications](#notifications)
- [Popups](#popups)
- [Configs](#configs)
- [Theming](#theming)
- [Effects](#effects)
- [Utility Methods](#utility-methods)
- [Flags & Options](#flags--options)
- [Full Example](#full-example)

---

## Library Configuration

You can change these properties **before** calling `CreateWindow`:

```lua
Library.Name = "ascent"                  -- Default window name
Library.Folder = "ascent"                 -- Config folder name (used for saving/loading)
Library.Font = Enum.Font.Arimo
Library.TextSize = 13
Library.TitleSize = 12
Library.EasingStyle = "Quint"             -- Global animation style
Library.TweenTime = 0.22                  -- Global animation speed
Library.NotifySide = "Top Left"           -- Notification position
Library.OptimisedDragging = true
Library.CustomCursor = true
Library.DragSpeed = 18                    -- Lower = floatier dragging
```

### Default Theme

```lua
Library.Theme = {
    Accent      = Color3.fromRGB(186, 201, 220),
    Text        = Color3.fromRGB(204, 204, 208),
    Unselected  = Color3.fromRGB(140, 141, 150),
    Inactive    = Color3.fromRGB(88, 88, 96),
    Stroke      = Color3.fromRGB(0, 0, 0),
    Background  = Color3.fromRGB(19, 18, 23),
    Page        = Color3.fromRGB(17, 17, 19),
    Section     = Color3.fromRGB(18, 18, 21),
    Element     = Color3.fromRGB(28, 28, 33),
    Border      = Color3.fromRGB(34, 33, 40),
    Shine       = Color3.fromRGB(255, 255, 255),
}
```

### Theme Presets

```lua
Library.Presets = {
    ascent = { Accent = Color3.fromRGB(186, 201, 220), Shine = Color3.fromRGB(255, 255, 255) },
    rose   = { Accent = Color3.fromRGB(226, 170, 188), Shine = Color3.fromRGB(255, 225, 235) },
    mint   = { Accent = Color3.fromRGB(166, 218, 196), Shine = Color3.fromRGB(220, 255, 240) },
    amber  = { Accent = Color3.fromRGB(224, 192, 128), Shine = Color3.fromRGB(255, 240, 205) },
}
```

### Effects

```lua
Library.Effects = {
    Glimmer       = true,
    GlimmerSpeed  = 62,
    GlimmerSpacing = 240,
    TitleColor    = true,
    ColorSpeed    = 1.1,
    ColorA        = Color3.fromRGB(150, 205, 255),
    ColorB        = Color3.fromRGB(255, 255, 255),
    TitleWave     = true,
    WaveSpeed     = 4,
    WaveHeight    = 1,
}
```

---

## Window

Creates the main UI window.

```lua
local Window = Library:CreateWindow({
    Name     = "ascent",                    -- Window title
    Size     = Vector2.new(580, 540),       -- Default size
    MinSize  = Vector2.new(480, 446),       -- Minimum resizable size
    MaxSize  = Vector2.new(780, 680),       -- Maximum resizable size
    MenuKey  = "Insert",                    -- Key to toggle visibility
})
```

### Window Methods

| Method | Description |
|--------|-------------|
| `Window:Tab(name, opts?)` | Creates a new tab |
| `Window:AddPlayersPage(name, opts)` | Adds a dedicated players page |
| `Window:AddSettingsPage(name?)` | Adds the built-in settings page |
| `Window:SetVisible(bool)` | Shows or hides the window |
| `Window:SetSize(width, height)` | Sets the window size |
| `Window:GetSize()` | Returns `Vector2` of current size |
| `Window:Select(tab)` | Switches to a specific tab |
| `Window:Popup(opts)` | Opens a modal popup |
| `Window:Notify(opts)` | Shortcut for `Library:Notify` |

---

## Tabs

```lua
local Combat  = Window:Tab("Combat")
local Visuals = Window:Tab("Visuals")
local Misc    = Window:Tab("Misc")

-- Optional: force tab to the right side of the tab bar
local Settings = Window:Tab("Settings", { Right = true })
```

---

## Sections

Sections group elements inside a tab and support left/right columns.

```lua
local Aim = Combat:Section({
    Name   = "Aimbot",
    Side   = "Left",        -- "Left" or "Right"
    Height = 300            -- Optional fixed height
})

local Recoil = Combat:Section({
    Name   = "Recoil Control",
    Side   = "Right",
    Height = 300
})
```

---

## Elements

All elements accept a `Flag` (for config saving) and most accept a `Callback`.

### Toggle

```lua
local AimEnabled = Aim:Toggle({
    Name     = "Enabled",
    Default  = false,
    Flag     = "aim_enabled",
    Risk     = "warning",           -- Optional: "warning" or "danger"
    Locked   = false,               -- Optional: prevents interaction
    Callback = function(value)
        print("Aimbot:", value)
    end,
})
```

**Chaining supported:**

```lua
AimEnabled:Keybind({ ... })
AimEnabled:Color({ ... })
local settings = AimEnabled:Settings(200)   -- Nested settings panel
```

---

### Keybind

Can be standalone or chained after a Toggle.

**Modes:** `"Toggle"`, `"Hold"`, `"Always"`

```lua
-- Standalone
Utility:Keybind({
    Name     = "Panic Key",
    Default  = "End",
    Mode     = "Toggle",
    Flag     = "util_panic",
    ListName = "Panic",             -- Name shown in the keybind list
    Callback = function(active)
        if active then
            Window:SetVisible(false)
            Library:Notify({ Title = "Panic", Text = "Menu hidden" })
        end
    end,
})

-- Chained after Toggle
AimEnabled:Keybind({
    Name     = "Aim Key",
    Default  = "E",
    Mode     = "Hold",
    Flag     = "aim_key",
    ListName = "Aimbot",
})
```

**Right-click** a keybind to change its mode (`Toggle` / `Hold` / `Always`).  
Press **Escape** or **Backspace** while capturing to set the key to `"None"`.

---

### Slider

Supports single value and **range** (dual handle) modes.

```lua
-- Normal slider
Aim:Slider({
    Name    = "FOV",
    Min     = 10,
    Max     = 400,
    Step    = 1,
    Default = 90,
    Suffix  = "px",
    Flag    = "aim_fov",
    Locked  = false,
})

-- Range slider (two handles)
Aim:Slider({
    Name    = "Distance Range",
    Min     = 0,
    Max     = 1000,
    Step    = 5,
    Range   = true,                 -- Enables dual-handle mode
    Default = { 100, 600 },
    Suffix  = " studs",
    Flag    = "aim_range",
})
```

---

### Dropdown

```lua
Aim:Dropdown({
    Name    = "Target Part",
    Items   = { "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso" },
    Default = "Head",
    Flag    = "aim_part",
})
```

---

### List

Supports single or multi-select.

```lua
ESP:List({
    Name    = "Priority List",
    Items   = { "Head", "Torso", "Arms", "Legs", "Weapon" },
    Multi   = true,                         -- Allow multiple selections
    Default = { "Head", "Torso" },
    Height  = 90,                           -- Optional height
    Flag    = "esp_priority",
})

-- Update items later
listOption:SetItems({ "New Item 1", "New Item 2" })
```

---

### Color

Full color picker with alpha, hex/RGBA input, and animations (Rainbow / Pulse).

```lua
Aim:Color({
    Name    = "FOV Color",
    Default = Color3.fromRGB(186, 201, 220),
    Alpha   = 0.35,                         -- Optional (0–1)
    Flag    = "aim_fov_color",
    Callback = function(color)
        -- color is a Color3 (or table with Color + Alpha depending on usage)
    end,
})

-- Chained after Toggle
EspToggle:Color({
    Name    = "Enemy Color",
    Default = Color3.fromRGB(216, 104, 104),
    Flag    = "esp_enemy",
})
```

The color picker has two tabs:
- **Color** – HSV picker + alpha + hex/RGBA fields
- **Animations** – `None`, `Rainbow`, `Pulse` + speed

---

### Curve

Interactive curve editor (perfect for recoil patterns).

```lua
Recoil:Curve({
    Name      = "Vertical Pattern",
    MaxX      = 30,
    MaxY      = 100,
    XName     = "Shots",
    YName     = "Pull",
    MinPoints = 2,
    MaxPoints = 12,
    Default   = {
        Vector2.new(0, 0),
        Vector2.new(8, 35),
        Vector2.new(18, 72),
        Vector2.new(28, 48),
    },
    Style     = "Smooth",                   -- See styles below
    Flag      = "rcs_curve",
})
```

**Available styles:**  
`Smooth`, `Linear`, `Cubic`, `Quad`, `Quart`, `Quint`, `Sine`, `Back`, `Bounce`

- Left-click to add a point  
- Right-click to remove a point  
- Drag points to edit  
- Built-in controls for Add / Remove / Reset + style selector

---

### Textbox

```lua
World:Textbox({
    Name        = "Custom Sky ID",
    Placeholder = "rbxassetid://...",
    Default     = "",
    Flag        = "world_sky_id",
})
```

---

### Buttons

Supports one or multiple buttons side-by-side. Supports confirmation.

```lua
World:Buttons({
    {
        Name     = "Apply Sky",
        Callback = function()
            Library:Notify({ Title = "World", Text = "Sky applied" })
        end,
    },
    {
        Name     = "Reset",
        Confirm  = true,                    -- Requires second click to confirm
        Locked   = false,
        Callback = function()
            Library:Notify({ Text = "World settings reset" })
        end,
    },
})
```

---

### Button

Shortcut for a single button.

```lua
Utility:Button({
    Name     = "Notify Test",
    Confirm  = false,
    Callback = function()
        Library:Notify({ Title = "Ascent", Text = "It works!", Duration = 3 })
    end,
})
```

---

### Label

Simple key-value label.

```lua
local status = Utility:Label("Status", "Ready")

-- Update later
status:SetText("New Label")
status:SetValue("Online")
status:SetValue("Instant", true)           -- Instant (no animation)
```

---

### SubTabs

Create nested tabs inside a section.

```lua
local SubA, SubB = Misc:Section({ Name = "SubTabs Demo", Side = "Left" }):SubTabs({ "General", "Advanced" })

SubA:Toggle({ Name = "Option A", Default = true, Flag = "sub_a" })
SubA:Slider({ Name = "Value A", Min = 0, Max = 10, Default = 5, Flag = "sub_a_val" })

SubB:Toggle({ Name = "Option B", Default = false, Flag = "sub_b" })
SubB:Textbox({ Name = "Note", Placeholder = "type here", Flag = "sub_b_note" })
```

You can create as many subtabs as you want:

```lua
local Tab1, Tab2, Tab3 = section:SubTabs({ "One", "Two", "Three" })
```

---

### Settings (Nested)

Opens a nested settings panel from a Toggle (great for detailed options).

```lua
local EspToggle = ESP:Toggle({
    Name    = "Enabled",
    Default = true,
    Flag    = "esp_enabled",
})

local EspSettings = EspToggle:Settings(200)  -- Optional width (default 180)

EspSettings:Toggle({ Name = "Boxes", Default = true, Flag = "esp_boxes" })
EspSettings:Toggle({ Name = "Names", Default = true, Flag = "esp_names" })
EspSettings:Toggle({ Name = "Health Bar", Default = true, Flag = "esp_health" })
EspSettings:Toggle({ Name = "Distance", Default = true, Flag = "esp_distance" })
EspSettings:Toggle({ Name = "Tracers", Default = false, Flag = "esp_tracers" })
EspSettings:Slider({
    Name    = "Max Distance",
    Min     = 50,
    Max     = 2000,
    Default = 800,
    Suffix  = " studs",
    Flag    = "esp_maxdist",
})
```

The gear icon only appears when the parent Toggle is enabled.

---

## Players Page

Built-in player list with spectate, teleport, status, and custom actions.

```lua
local PlayersTab, PlayerList = Window:AddPlayersPage("Players", {
    Spectate = true,                -- Enable spectate button
    Teleport = true,                -- Enable teleport button
    Actions  = {
        {
            Name     = "Mark Enemy",
            Callback = function(player)
                Library:SetPlayerStatus(player, "Enemy")
                Library:Notify({ Text = "Marked " .. player.DisplayName .. " as Enemy" })
            end,
        },
        {
            Name     = "Mark Friendly",
            Callback = function(player)
                Library:SetPlayerStatus(player, "Friendly")
                Library:Notify({ Text = "Marked " .. player.DisplayName .. " as Friendly" })
            end,
        },
    },
    Callback = function(player)
        if player then
            print("[Ascent] selected:", player.Name)
        end
    end,
})
```

### Player Status Helpers

```lua
Library:GetPlayerStatus(player)           -- Returns "Neutral" | "Friendly" | "Priority" | "Enemy" | "Whitelist"
Library:SetPlayerStatus(player, status)   -- Set status (pass "Neutral" to clear)
```

### PlayerList Methods

```lua
PlayerList:Teleport(player)
PlayerList:AddAction({ Name = "Custom", Callback = function(player) end })
```

---

## Settings Page

Adds the library’s built-in settings page (configs, theming, effects, menu options).

```lua
Window:AddSettingsPage("Settings")
```

The settings page includes:

- **Configs** – Create / Save / Load / Delete / Refresh / Reset + Auto Load
- **Effects** – Glimmer, Title Wave, Title Colour
- **Menu** – Menu keybind, Watermark, Keybind List, Notifications position, Easing style, Animation time, Drag speed, Unload
- **Theming** – Preset selector + individual color pickers for every theme key

---

## Notifications

```lua
Library:Notify({
    Title    = "ascent",                    -- Optional
    Text     = "UI loaded — Insert to toggle",
    Duration = 4,                           -- Optional (seconds)
})

-- Short form
Library:Notify("Simple message")
```

Notification side is controlled by `Library.NotifySide`:

- `"Top Left"` (default)
- `"Top Right"`
- `"Bottom Left"`
- `"Bottom Right"`

---

## Popups

Modal confirmation dialogs.

```lua
Window:Popup({
    Title   = "Confirm Action",
    Text    = "This is a modal popup with an optional toggle.",
    Toggle  = "Remember choice",            -- Optional checkbox label
    Default = false,                        -- Default state of the toggle
    Confirm = function(checked)
        Library:Notify({ Text = "Confirmed" .. (checked and " (remembered)" or "") })
    end,
    Cancel  = function()
        Library:Notify({ Text = "Cancelled" })
    end,
})
```

---

## Configs

Configs are saved as JSON files inside the folder defined by `Library.Folder`.

```lua
Library:SaveConfig("MyConfig")            -- Returns true on success
Library:LoadConfig("MyConfig")            -- Returns true on success
Library:ListConfigs()                     -- Returns array of config names
```

Configs automatically save every flagged element that does **not** have `NoSave = true`.

You can also use the built-in Settings page for a full config manager UI.

---

## Theming

Change individual theme colors at runtime:

```lua
Library.Theme.Accent = Color3.fromRGB(255, 100, 100)
Library:Repaint()                         -- Apply changes to all themed elements
```

Or use the built-in Settings → Theming section which provides:

- Preset dropdown (`ascent`, `rose`, `mint`, `amber`)
- Color pickers for every theme key

---

## Effects

Control visual effects via `Library.Effects` or the Settings page:

| Effect       | Description                          |
|--------------|--------------------------------------|
| Glimmer      | Moving shine/glint effect            |
| Title Wave   | Animated wave on the window title    |
| Title Colour | Animated gradient on the title       |

---

## Utility Methods

```lua
Library:Repaint()                         -- Force re-apply theme to all elements
Library:Unload()                          -- Completely destroy the UI and clean up
Library:Notify(...)                       -- Show a notification
Library:GetPlayerStatus(player)
Library:SetPlayerStatus(player, status)
```

---

## Flags & Options

Every interactive element that stores a value accepts a `Flag` string.

```lua
Flag = "aim_enabled"
Flag = "esp_boxes"
Flag = "move_flyspeed"
```

Flags are stored in:

- `Library.Flags`   – Current values
- `Library.Options` – The option objects themselves

You can also mark an element so it is **not** saved:

```lua
NoSave = true
```

### Common Option Methods

Most elements return an option object with:

```lua
option:Get()          -- Get current value
option:Set(value)     -- Set value (fires callback)
```

---

## Risk Levels

Toggles support a visual risk indicator:

```lua
Risk = "warning"      -- Yellow/warning style
Risk = "danger"       -- Red/danger style
```

Example:

```lua
Movement:Toggle({
    Name    = "Fly",
    Default = false,
    Risk    = "warning",
    Flag    = "move_fly",
})

Utility:Toggle({
    Name    = "No Clip",
    Default = false,
    Risk    = "danger",
    Flag    = "util_noclip",
})
```

---

## Full Example

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/holdertompb/Universeal/refs/heads/main/source.luau"))()

local Window = Library:CreateWindow({
    Name    = "ascent",
    Size    = Vector2.new(580, 540),
    MinSize = Vector2.new(480, 446),
    MaxSize = Vector2.new(780, 680),
    MenuKey = "Insert",
})

local Combat = Window:Tab("Combat")

local Aim = Combat:Section({ Name = "Aimbot", Side = "Left", Height = 300 })

local AimEnabled = Aim:Toggle({
    Name     = "Enabled",
    Default  = false,
    Flag     = "aim_enabled",
    Callback = function(v)
        Library:Notify({ Text = "Aimbot " .. (v and "on" or "off") })
    end,
})

AimEnabled:Keybind({
    Name     = "Aim Key",
    Default  = "E",
    Mode     = "Hold",
    Flag     = "aim_key",
    ListName = "Aimbot",
})

Aim:Dropdown({
    Name    = "Target Part",
    Items   = { "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso" },
    Default = "Head",
    Flag    = "aim_part",
})

Aim:Slider({
    Name    = "FOV",
    Min     = 10,
    Max     = 400,
    Step    = 1,
    Default = 90,
    Suffix  = "px",
    Flag    = "aim_fov",
})

Aim:Slider({
    Name    = "Smoothness",
    Min     = 1,
    Max     = 30,
    Step    = 0.5,
    Default = 8,
    Flag    = "aim_smooth",
})

Aim:Toggle({ Name = "Visible Check", Default = true, Flag = "aim_visible" })
Aim:Toggle({ Name = "Team Check", Default = true, Flag = "aim_team" })

Aim:Color({
    Name    = "FOV Color",
    Default = Color3.fromRGB(186, 201, 220),
    Alpha   = 0.35,
    Flag    = "aim_fov_color",
})

local Recoil = Combat:Section({ Name = "Recoil Control", Side = "Right", Height = 300 })

Recoil:Toggle({
    Name    = "Enabled",
    Default = false,
    Flag    = "rcs_enabled",
}):Keybind({ Default = "None", Mode = "Toggle", Flag = "rcs_key", ListName = "RCS" })

Recoil:Curve({
    Name    = "Vertical Pattern",
    MaxX    = 30,
    MaxY    = 100,
    XName   = "Shots",
    YName   = "Pull",
    Default = {
        Vector2.new(0, 0),
        Vector2.new(8, 35),
        Vector2.new(18, 72),
        Vector2.new(28, 48),
    },
    Style   = "Smooth",
    Flag    = "rcs_curve",
})

Recoil:Slider({
    Name    = "Strength",
    Min     = 0,
    Max     = 100,
    Default = 65,
    Suffix  = "%",
    Flag    = "rcs_strength",
})

Recoil:Dropdown({
    Name    = "Weapon Preset",
    Items   = { "Default", "AR", "SMG", "Sniper", "Pistol" },
    Default = "Default",
    Flag    = "rcs_preset",
})

local Visuals = Window:Tab("Visuals")
local ESP = Visuals:Section({ Name = "ESP", Side = "Left" })

local EspToggle = ESP:Toggle({
    Name    = "Enabled",
    Default = true,
    Flag    = "esp_enabled",
})

EspToggle:Color({ Name = "Enemy Color", Default = Color3.fromRGB(216, 104, 104), Flag = "esp_enemy" })
EspToggle:Color({ Name = "Friendly Color", Default = Color3.fromRGB(120, 200, 140), Flag = "esp_friendly" })

local EspSettings = EspToggle:Settings(200)
EspSettings:Toggle({ Name = "Boxes", Default = true, Flag = "esp_boxes" })
EspSettings:Toggle({ Name = "Names", Default = true, Flag = "esp_names" })
EspSettings:Toggle({ Name = "Health Bar", Default = true, Flag = "esp_health" })
EspSettings:Toggle({ Name = "Distance", Default = true, Flag = "esp_distance" })
EspSettings:Toggle({ Name = "Tracers", Default = false, Flag = "esp_tracers" })
EspSettings:Slider({ Name = "Max Distance", Min = 50, Max = 2000, Default = 800, Suffix = " studs", Flag = "esp_maxdist" })

ESP:Toggle({
    Name    = "Chams",
    Default = false,
    Flag    = "esp_chams",
}):Color({ Name = "Fill", Default = Color3.fromRGB(186, 201, 220), Alpha = 0.4, Flag = "esp_chams_fill" })

ESP:List({
    Name    = "Priority List",
    Items   = { "Head", "Torso", "Arms", "Legs", "Weapon" },
    Multi   = true,
    Default = { "Head", "Torso" },
    Height  = 90,
    Flag    = "esp_priority",
})

local World = Visuals:Section({ Name = "World", Side = "Right" })
World:Toggle({ Name = "Fullbright", Default = false, Flag = "world_fullbright" })
World:Toggle({ Name = "No Fog", Default = false, Flag = "world_nofog" })
World:Slider({ Name = "FOV Override", Min = 60, Max = 120, Default = 70, Flag = "world_fov" })
World:Color({ Name = "Ambient", Default = Color3.fromRGB(128, 128, 128), Flag = "world_ambient" })
World:Dropdown({
    Name    = "Skybox",
    Items   = { "Default", "Night", "Nebula", "Void", "Custom" },
    Default = "Default",
    Flag    = "world_sky",
})
World:Textbox({
    Name        = "Custom Sky ID",
    Placeholder = "rbxassetid://...",
    Default     = "",
    Flag        = "world_sky_id",
})
World:Buttons({
    {
        Name     = "Apply Sky",
        Callback = function()
            Library:Notify({ Title = "World", Text = "Sky applied" })
        end,
    },
    {
        Name     = "Reset",
        Confirm  = true,
        Callback = function()
            Library:Notify({ Text = "World settings reset" })
        end,
    },
})

local Misc = Window:Tab("Misc")
local Movement = Misc:Section({ Name = "Movement", Side = "Left", Height = 220 })

Movement:Toggle({
    Name    = "Speed",
    Default = false,
    Flag    = "move_speed",
}):Keybind({ Default = "V", Mode = "Toggle", Flag = "move_speed_key", ListName = "Speed" })

Movement:Slider({ Name = "Walk Speed", Min = 16, Max = 200, Default = 28, Flag = "move_walkspeed" })
Movement:Toggle({ Name = "Jump Power", Default = false, Flag = "move_jump" })
Movement:Slider({ Name = "Jump Height", Min = 50, Max = 300, Default = 50, Flag = "move_jumpheight" })

Movement:Toggle({
    Name    = "Fly",
    Default = false,
    Risk    = "warning",
    Flag    = "move_fly",
}):Keybind({ Default = "F", Mode = "Toggle", Flag = "move_fly_key", ListName = "Fly" })

Movement:Slider({ Name = "Fly Speed", Min = 10, Max = 150, Default = 50, Flag = "move_flyspeed" })

local Utility = Misc:Section({ Name = "Utility", Side = "Right", Height = 220 })

Utility:Toggle({ Name = "Infinite Jump", Default = false, Flag = "util_infjump" })

Utility:Toggle({
    Name    = "No Clip",
    Default = false,
    Risk    = "danger",
    Flag    = "util_noclip",
}):Keybind({ Default = "N", Mode = "Hold", Flag = "util_noclip_key", ListName = "NoClip" })

Utility:Keybind({
    Name     = "Panic Key",
    Default  = "End",
    Mode     = "Toggle",
    Flag     = "util_panic",
    ListName = "Panic",
    Callback = function(active)
        if active then
            Window:SetVisible(false)
            Library:Notify({ Title = "Panic", Text = "Menu hidden" })
        end
    end,
})

Utility:Label("Status", "Ready")

Utility:Buttons({
    {
        Name     = "Notify Test",
        Callback = function()
            Library:Notify({ Title = "Ascent", Text = "Notification stack works.", Duration = 3 })
        end,
    },
    {
        Name     = "Popup Test",
        Callback = function()
            Window:Popup({
                Title   = "Confirm Action",
                Text    = "This is a modal popup with an optional toggle.",
                Toggle  = "Remember choice",
                Default = false,
                Confirm = function(checked)
                    Library:Notify({ Text = "Confirmed" .. (checked and " (remembered)" or "") })
                end,
                Cancel  = function()
                    Library:Notify({ Text = "Cancelled" })
                end,
            })
        end,
    },
})

local SubA, SubB = Misc:Section({ Name = "SubTabs Demo", Side = "Left" }):SubTabs({ "General", "Advanced" })
SubA:Toggle({ Name = "Option A", Default = true, Flag = "sub_a" })
SubA:Slider({ Name = "Value A", Min = 0, Max = 10, Default = 5, Flag = "sub_a_val" })
SubB:Toggle({ Name = "Option B", Default = false, Flag = "sub_b" })
SubB:Textbox({ Name = "Note", Placeholder = "type here", Flag = "sub_b_note" })

local PlayersTab, PlayerList = Window:AddPlayersPage("Players", {
    Spectate = true,
    Teleport = true,
    Actions  = {
        {
            Name     = "Mark Enemy",
            Callback = function(player)
                Library:SetPlayerStatus(player, "Enemy")
                Library:Notify({ Text = "Marked " .. player.DisplayName .. " as Enemy" })
            end,
        },
        {
            Name     = "Mark Friendly",
            Callback = function(player)
                Library:SetPlayerStatus(player, "Friendly")
                Library:Notify({ Text = "Marked " .. player.DisplayName .. " as Friendly" })
            end,
        },
    },
    Callback = function(player)
        if player then
            print("[Ascent] selected:", player.Name)
        end
    end,
})

Window:AddSettingsPage("Settings")

Library:Notify({
    Title    = "ascent",
    Text     = "UI loaded — Insert to toggle",
    Duration = 4,
})
```

---

## Notes

- All elements that store values support `Flag` for config saving.
- Most interactive elements support `Callback`.
- Toggles can be chained with `:Keybind()`, `:Color()`, and `:Settings()`.
- Use `Side = "Left"` / `"Right"` to create two-column layouts.
- `Risk = "warning"` / `"danger"` adds visual indicators.
- Set `NoSave = true` on any element to exclude it from configs.
- Use `Library:Unload()` to fully destroy the UI.

---

**Ascent UI**  
Source: [Universeal](https://github.com/holdertompb/Universeal)
```
