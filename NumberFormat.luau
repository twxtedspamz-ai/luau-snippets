local NumberFormat = {}

-- 1234567 becomes "1,234,567". Decimals are dropped.
function NumberFormat.commas(value: number): string
	local digits = string.format("%.0f", math.floor(math.abs(value)))
	local grouped = digits:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return if value <= -1 then "-" .. grouped else grouped
end

-- 125 becomes "2:05".
function NumberFormat.clock(seconds: number): string
	local whole = math.max(0, math.floor(seconds))
	return string.format("%d:%02d", whole // 60, whole % 60)
end

return NumberFormat
