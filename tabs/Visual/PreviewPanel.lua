--[[
	PreviewPanel.lua
	Preview panel for Visual tab - shows ESP preview and master toggle
]]

local PreviewPanel = {}

function PreviewPanel.Create(Window, Library, previewSettings)
	local Panel = Window:CreatePanel({
		Title = "👁️ Preview",
		ShowHeader = true,
		HeaderHeight = 40,
		BackgroundColor = Color3.fromRGB(50, 35, 45),
		Padding = 15,
		ScrollingEnabled = true
	})
	
	-- Preview description
	Panel:AddLabel({
		Text = "Player ESP Preview",
		Size = 16
	})
	
	Panel:AddLabel({
		Text = "This shows how the ESP will look on players",
		Size = 11
	})
	
	-- Player ESP Master Toggle
	Panel:AddLabel({
		Text = " ",
		Size = 8
	})
	
	Panel:AddToggle({
		Text = "🎯 Player ESP",
		Default = false,
		Callback = function(enabled)
			previewSettings.playerESP = enabled
			print("Player ESP:", enabled and "ON" or "OFF")
			
			Library:Notify({
				Title = "Player ESP",
				Description = enabled and "ESP Enabled" or "ESP Disabled",
				Type = enabled and "success" or "info",
				Duration = 2
			})
		end
	})
	
	Panel:AddLabel({
		Text = "Draws the picture above on every player.",
		Size = 10
	})
	
	-- Preview visual placeholder
	Panel:AddLabel({
		Text = " ",
		Size = 8
	})
	
	Panel:AddLabel({
		Text = "━━━━━━━━━━━━━━━━━━━━━",
		Size = 12
	})
	
	Panel:AddLabel({
		Text = "🎨 Visual Preview",
		Size = 14
	})
	
	Panel:AddLabel({
		Text = "┌─────────┐",
		Size = 11
	})
	
	Panel:AddLabel({
		Text = "│ Player  │",
		Size = 11
	})
	
	Panel:AddLabel({
		Text = "│Character│",
		Size = 11
	})
	
	Panel:AddLabel({
		Text = "└─────────┘",
		Size = 11
	})
	
	Panel:AddLabel({
		Text = "128 studs",
		Size = 10
	})
	
	Panel:AddLabel({
		Text = "━━━━━━━━━━━━━━━━━━━━━",
		Size = 12
	})
	
	-- Who and how far section
	Panel:AddLabel({
		Text = " ",
		Size = 10
	})
	
	Panel:AddLabel({
		Text = "🔍 Who and how far",
		Size = 14
	})
	
	Panel:AddSlider({
		Text = "Max Distance (studs)",
		Min = 100,
		Max = 5000,
		Default = 1000,
		Increment = 100,
		Callback = function(value)
			previewSettings.maxDistance = value
			print("Max distance:", value)
		end
	})
	
	Panel:AddToggle({
		Text = "Show Team",
		Default = true,
		Callback = function(enabled)
			previewSettings.showTeam = enabled
			print("Show team:", enabled)
		end
	})
	
	Panel:AddToggle({
		Text = "Show Friends",
		Default = true,
		Callback = function(enabled)
			previewSettings.showFriends = enabled
			print("Show friends:", enabled)
		end
	})
	
	Panel:AddToggle({
		Text = "Show Enemies Only",
		Default = false,
		Callback = function(enabled)
			previewSettings.showEnemiesOnly = enabled
			print("Show enemies only:", enabled)
		end
	})
	
	return Panel
end

return PreviewPanel
