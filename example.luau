
local Library = loadstring(game:HttpGet("https://noctro.cc/noch/ascent/AscentUI.lua"))()

local Window = Library:CreateWindow({
	Name = "ascent",
	Size = Vector2.new(580, 540),
	MinSize = Vector2.new(480, 446),
	MaxSize = Vector2.new(780, 680),
	MenuKey = "Insert",
})

local Combat = Window:Tab("Combat")

local Aim = Combat:Section({ Name = "Aimbot", Side = "Left", Height = 300 })
local AimEnabled = Aim:Toggle({
	Name = "Enabled",
	Default = false,
	Flag = "aim_enabled",
	Callback = function(v)
		Library:Notify({ Text = "Aimbot " .. (v and "on" or "off") })
	end,
})
AimEnabled:Keybind({
	Name = "Aim Key",
	Default = "E",
	Mode = "Hold",
	Flag = "aim_key",
	ListName = "Aimbot",
})
Aim:Dropdown({
	Name = "Target Part",
	Items = { "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso" },
	Default = "Head",
	Flag = "aim_part",
})
Aim:Slider({
	Name = "FOV",
	Min = 10,
	Max = 400,
	Step = 1,
	Default = 90,
	Suffix = "px",
	Flag = "aim_fov",
})
Aim:Slider({
	Name = "Smoothness",
	Min = 1,
	Max = 30,
	Step = 0.5,
	Default = 8,
	Flag = "aim_smooth",
})
Aim:Toggle({
	Name = "Visible Check",
	Default = true,
	Flag = "aim_visible",
})
Aim:Toggle({
	Name = "Team Check",
	Default = true,
	Flag = "aim_team",
})
Aim:Color({
	Name = "FOV Color",
	Default = Color3.fromRGB(186, 201, 220),
	Alpha = 0.35,
	Flag = "aim_fov_color",
})

local Recoil = Combat:Section({ Name = "Recoil Control", Side = "Right", Height = 300 })
Recoil:Toggle({
	Name = "Enabled",
	Default = false,
	Flag = "rcs_enabled",
}):Keybind({ Default = "None", Mode = "Toggle", Flag = "rcs_key", ListName = "RCS" })
Recoil:Curve({
	Name = "Vertical Pattern",
	MaxX = 30,
	MaxY = 100,
	XName = "Shots",
	YName = "Pull",
	Default = {
		Vector2.new(0, 0),
		Vector2.new(8, 35),
		Vector2.new(18, 72),
		Vector2.new(28, 48),
	},
	Style = "Smooth",
	Flag = "rcs_curve",
})
Recoil:Slider({
	Name = "Strength",
	Min = 0,
	Max = 100,
	Default = 65,
	Suffix = "%",
	Flag = "rcs_strength",
})
Recoil:Dropdown({
	Name = "Weapon Preset",
	Items = { "Default", "AR", "SMG", "Sniper", "Pistol" },
	Default = "Default",
	Flag = "rcs_preset",
})

local Visuals = Window:Tab("Visuals")

local ESP = Visuals:Section({ Name = "ESP", Side = "Left" })
local EspToggle = ESP:Toggle({
	Name = "Enabled",
	Default = true,
	Flag = "esp_enabled",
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
	Name = "Chams",
	Default = false,
	Flag = "esp_chams",
}):Color({ Name = "Fill", Default = Color3.fromRGB(186, 201, 220), Alpha = 0.4, Flag = "esp_chams_fill" })

ESP:List({
	Name = "Priority List",
	Items = { "Head", "Torso", "Arms", "Legs", "Weapon" },
	Multi = true,
	Default = { "Head", "Torso" },
	Height = 90,
	Flag = "esp_priority",
})

local World = Visuals:Section({ Name = "World", Side = "Right" })
World:Toggle({ Name = "Fullbright", Default = false, Flag = "world_fullbright" })
World:Toggle({ Name = "No Fog", Default = false, Flag = "world_nofog" })
World:Slider({
	Name = "FOV Override",
	Min = 60,
	Max = 120,
	Default = 70,
	Flag = "world_fov",
})
World:Color({
	Name = "Ambient",
	Default = Color3.fromRGB(128, 128, 128),
	Flag = "world_ambient",
})
World:Dropdown({
	Name = "Skybox",
	Items = { "Default", "Night", "Nebula", "Void", "Custom" },
	Default = "Default",
	Flag = "world_sky",
})
World:Textbox({
	Name = "Custom Sky ID",
	Placeholder = "rbxassetid://...",
	Default = "",
	Flag = "world_sky_id",
})
World:Buttons({
	{
		Name = "Apply Sky",
		Callback = function()
			Library:Notify({ Title = "World", Text = "Sky applied" })
		end,
	},
	{
		Name = "Reset",
		Confirm = true,
		Callback = function()
			Library:Notify({ Text = "World settings reset" })
		end,
	},
})

local Misc = Window:Tab("Misc")

local Movement = Misc:Section({ Name = "Movement", Side = "Left", Height = 220 })
Movement:Toggle({
	Name = "Speed",
	Default = false,
	Flag = "move_speed",
}):Keybind({ Default = "V", Mode = "Toggle", Flag = "move_speed_key", ListName = "Speed" })
Movement:Slider({
	Name = "Walk Speed",
	Min = 16,
	Max = 200,
	Default = 28,
	Flag = "move_walkspeed",
})
Movement:Toggle({
	Name = "Jump Power",
	Default = false,
	Flag = "move_jump",
})
Movement:Slider({
	Name = "Jump Height",
	Min = 50,
	Max = 300,
	Default = 50,
	Flag = "move_jumpheight",
})
Movement:Toggle({
	Name = "Fly",
	Default = false,
	Risk = "warning",
	Flag = "move_fly",
}):Keybind({ Default = "F", Mode = "Toggle", Flag = "move_fly_key", ListName = "Fly" })
Movement:Slider({
	Name = "Fly Speed",
	Min = 10,
	Max = 150,
	Default = 50,
	Flag = "move_flyspeed",
})

local Utility = Misc:Section({ Name = "Utility", Side = "Right", Height = 220 })
Utility:Toggle({
	Name = "Infinite Jump",
	Default = false,
	Flag = "util_infjump",
})
Utility:Toggle({
	Name = "No Clip",
	Default = false,
	Risk = "danger",
	Flag = "util_noclip",
}):Keybind({ Default = "N", Mode = "Hold", Flag = "util_noclip_key", ListName = "NoClip" })
Utility:Keybind({
	Name = "Panic Key",
	Default = "End",
	Mode = "Toggle",
	Flag = "util_panic",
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
		Name = "Notify Test",
		Callback = function()
			Library:Notify({ Title = "Ascent", Text = "Notification stack works.", Duration = 3 })
		end,
	},
	{
		Name = "Popup Test",
		Callback = function()
			Window:Popup({
				Title = "Confirm Action",
				Text = "This is a modal popup with an optional toggle.",
				Toggle = "Remember choice",
				Default = false,
				Confirm = function(checked)
					Library:Notify({ Text = "Confirmed" .. (checked and " (remembered)" or "") })
				end,
				Cancel = function()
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
	Actions = {
		{
			Name = "Mark Enemy",
			Callback = function(player)
				Library:SetPlayerStatus(player, "Enemy")
				Library:Notify({ Text = "Marked " .. player.DisplayName .. " as Enemy" })
			end,
		},
		{
			Name = "Mark Friendly",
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

Library:Notify({ Title = "ascent", Text = "UI loaded — Insert to toggle", Duration = 4 })
