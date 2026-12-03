
local left = {}
local right = {}
local diff = 0

for line in io.lines("./input") do
	i, j = string.find(line, "%s")
	a, b = string.find(line, "%d", j)
	table.insert(left, tonumber(string.sub(line, 1, j)))
	table.insert(right, tonumber(string.sub(line, a, -1)))
end

for i = 1, #left do
	local counter = 0
	for j = 1, #right do
		if left[i] == right[j] then
			counter = counter + 1
		end
	end
	diff = diff + counter*left[i]
end
print(diff)
