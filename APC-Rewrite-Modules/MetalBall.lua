---@type Action
local Action = getfenv().Action

---@module Game.Latency
local Latency = getfenv().Latency

-- How long to wait for the ball to spawn before giving up on the module.
local SPAWN_TIMEOUT = 2.0

---Find the spike ball under the entity. It spawns as 'SpikeBall' or 'SpikeBall2' depending on
---the variant, so match the prefix instead of a fixed name.
---@param entity Model?
---@return Instance?
local function findSpikeBall(entity)
	if not entity then
		return nil
	end

	for _, child in next, entity:GetChildren() do
		if child.Name:match("^SpikeBall") then
			return child
		end
	end

	return nil
end

---Module function.
---@param self AnimatorDefender
---@param timing AnimationTiming
return function(self, timing)
	task.wait(0.5 - Latency.rtt())

	timing.ieae = true
	timing.iae = true

	---@note: Polled against a deadline rather than WaitForChild. WaitForChild has no timeout here,
	---so it yielded forever whenever the ball spawned under the other name and stalled the module
	---before it could ever block - the 'or' fallback was unreachable for the same reason.
	local spikeBall = findSpikeBall(self.entity)
	local deadline = os.clock() + SPAWN_TIMEOUT

	while not spikeBall and os.clock() < deadline do
		task.wait()

		spikeBall = findSpikeBall(self.entity)
	end

	if not spikeBall then
		return
	end

	local isBlocking = false

	while task.wait() do
		if not spikeBall.Parent then
			local endAction = Action.new()
			endAction._when = 0
			endAction._type = "End Block"
			endAction.ihbc = true
			endAction.name = "Metal Ball End"
			return self:action(timing, endAction)
		end

		if isBlocking then
			continue
		end

		---@note: Nil whenever either root part is gone (entity despawn, our own death or respawn),
		---which used to throw on the comparison and kill the loop mid-block.
		local distance = self:distance(self.entity)

		if not distance or distance >= 30 then
			continue
		end

		local action = Action.new()
		action._when = 0
		action.ihbc = true
		action._type = "Start Block"
		action.name = "Metal Ball Block"
		self:action(timing, action)

		isBlocking = true
	end
end
