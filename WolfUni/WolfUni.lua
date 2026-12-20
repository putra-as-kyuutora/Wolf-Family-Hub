--[[
	WolfUni.lua
	Main file for WolfUni ESP system
	Loads CartoonUI library and modular tabs from GitHub
	
	Usage in Delta Executor:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Family-Hub/main/WolfUni/WolfUni.lua"))()
]]

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("🐺 WolfUni ESP System")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

-- Load CartoonUI library from Wolf-Lib
print("📦 Loading CartoonUI library...")
local CartoonUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Lib/refs/heads/main/LoaderDelta.lua"))()
print("✅ CartoonUI loaded")

-- Create library instance
local Library = CartoonUI.new()

-- Create main window
local Window = Library:CreateWindow({
	Title = "WolfUni ESP",
	Subtitle = "Visual Panel",
	Icon = "👁️"
	-- Size will auto-detect mobile/PC
})

-- Load Visual tab from GitHub
print("📦 Loading Visual tab...")
local baseUrl = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Family-Hub/main/WolfUni/tabs/"
local VisualTab = loadstring(game:HttpGet(baseUrl .. "VisualTab.lua"))()
print("✅ Visual tab module loaded")

-- Create Visual tab
local Visual = VisualTab.Create(Window, Library)

-- Welcome notification
Library:Notify({
	Title = "WolfUni ESP",
	Description = "Loaded successfully!",
	Type = "success",
	Duration = 3
})

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("✅ WolfUni ESP ready!")
print("🎨 Adjust ESP settings in the Visual tab")
print("📱 Panels are resizable - drag the dividers!")
print("👁️ Enable 'Player ESP' to activate")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

-- Return for scripting access
return {
	Library = Library,
	Window = Window,
	Visual = Visual
}
