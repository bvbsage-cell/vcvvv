---@class Action
local Action = getfenv().Action

---@type ProjectileTracker
---@diagnostic disable-next-line: unused-local
local ProjectileTracker = getfenv().ProjectileTracker

---@module Features.Combat.Defense
local Defense = getfenv().Defense

---@module Game.Timings.PartTiming
local PartTiming = getfenv().PartTiming

---@module Modules.Globals.Mantra
local Mantra = getfenv().Mantra

local Latency = getfenv().Latency

task.wait(math.max(0, 0.1 - Latency.rtt()))

---Module function.
---@param self AnimatorDefender
---@param timing AnimationTiming
return function(self, timing)
	local player = game:GetService("Players"):GetPlayerFromCharacter(self.entity)
	local backpack = player and player:FindFirstChild("Backpack")
	local players = game:GetService("Players")
	local humanoid = players.LocalPlayer
		and players.LocalPlayer.Character
		and players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

	if not humanoid then
		return
	end

	for _, track in next, humanoid:GetPlayingAnimationTracks() do
		if track.Animation.AnimationId == "rbxassetid://81499279197211" then
			return
		end
	end

	local tracker = ProjectileTracker.new(function(candidate)
		return candidate.Name == "HallowscleaveProjectile_" .. self.entity.Name
	end)

	timing.ffh = true

	local action = Action.new()
	action._when = 500
	action._type = "Parry"
	action.hitbox = Vector3.new(20, 20, 25)
	action.name = "Penis8 Timing"

	task.spawn(function()
		local partAction = Action.new()
		partAction._when = 0
		partAction._type = "Parry"
		partAction.name = "Penis8 Part"

		local pt = PartTiming.new()
		pt.uhc = true
		pt.duih = true
		pt.fhb = true
		pt.ndfb = true
		pt.name = "Penis8 Part"
		pt.hitbox = Vector3.new(20, 20, 25)
		pt.actions:push(partAction)
		pt.cbm = true

		Defense.cdpo(tracker:wait(), pt)
	end)

	return self:action(timing, action)
end
