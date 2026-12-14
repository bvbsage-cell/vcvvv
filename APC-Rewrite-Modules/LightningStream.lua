---@type PartTiming
local PartTiming = getfenv().PartTiming

---@type Action
local Action = getfenv().Action

---@module Modules.Globals.Mantra
local Mantra = getfenv().Mantra

---@type ProjectileTracker
---@diagnostic disable-next-line: unused-local
local ProjectileTracker = getfenv().ProjectileTracker

---@module Features.Combat.Defense
local Defense = getfenv().Defense

---@module Game.Latency
local Latency = getfenv().Latency

---Module function.
---@param self AnimatorDefender
---@param timing AnimationTiming
return function(self, timing)
	local data = Mantra.data(self.entity, "Mantra:StreamLightning{{Lightning Stream}}")
	local range = data.perfect * 26 + data.crystal * 24

	task.wait(0.05 - Latency.rtt())

    if self:distance(self.entity) <= 8 then
        local action = Action.new()
        action._type = "Parry"
        action._when = 700
        action.name = "Lightning Stream Close Timing"
        action.ihbc = true
        return self:action(timing, action)
    end

	if self:distance(self.entity) <= 16 then
        local action = Action.new()
        action._type = "Parry"
        action._when = 900
        action.name = "Lightning Stream Close Timing"
        action.ihbc = true
        return self:action(timing, action)
    end

	local thrown = workspace:FindFirstChild("Thrown")
	if not thrown then
		return
	end

	local tracker = ProjectileTracker.new(function(candidate)
		return candidate.Name == "STREAMPART"
	end)

	local action = Action.new()
	action._when = 500
	action._type = "Parry"
	action.name = "Lightning Stream Part"

	local pt = PartTiming.new()
	pt.uhc = true
	pt.duih = true
	pt.fhb = false
	pt.name = "LightningStreamProjectile"
	pt.hitbox = Vector3.new(55 + range, 55 + range, 55 + range)
	pt.actions:push(action)
	pt.cbm = true

	Defense.cdpo(tracker:wait(), pt)
end
