	---@module Modules.Globals.ProjectileListener
local ProjectileListener = getfenv().ProjectileListener

---@type PartTiming
local PartTiming = getfenv().PartTiming

---@type Action
local Action = getfenv().Action

---@module Features.Combat.Defense
local Defense = getfenv().Defense

-- Create listener for Tornado Kick projectiles
local plistener = ProjectileListener.new("TornadoKick")

---@module Game.Latency
local Latency = getfenv().Latency

---Module function.
---@param self AnimatorDefender
---@param timing AnimationTiming
return function(self, timing)
	plistener:connect(function(child)
		if child.Name ~= "WindKickBrick" then
			return
		end

		task.wait(0.01 - Latency.rtt())

		if self:distance(self.entity) <= 20 then
			local action = Action.new()
			action._type = "Parry"
			action._when = 0
			action.name = "Tornado Kick Close Timing"
			action.hitbox = Vector3.new(18, 18, 25)
			action.fhb = true
			action.ihbc = false
			return self:action(timing, action)
		end

		local action = Action.new()
		action._when = 0
		action._type = "Parry"
		action.name = "Tornado Kick Part"

		local pt = PartTiming.new()
		pt.uhc = true
		pt.duih = true
		pt.fhb = true
		pt.ndfb = true
		pt.name = "WindKickBrickProjectile"
		pt.hitbox = Vector3.new(12, 8, 10)
		pt.actions:push(action)
		pt.cbm = true

		Defense.cdpo(child, pt)
	end)

	local distance = self:distance(self.entity)

	local action = Action.new()
	action._when = math.min(300 + distance * 5)
	action._type = "Parry"
	action.hitbox = Vector3.new(20, 20, 130)
	action.name = string.format("(%.2f) Tornado Kick Timing", distance)
	return self:action(timing, action)
end