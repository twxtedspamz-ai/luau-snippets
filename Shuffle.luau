-- Returns a shuffled copy of a list. The original is not changed.
return function<T>(list: { T }, random: Random?): { T }
	local copy = table.clone(list)
	local generator = random or Random.new()
	generator:Shuffle(copy)
	return copy
end
