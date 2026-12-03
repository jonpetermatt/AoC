
local left = {}
local right = {}
local diff = 0

for line in io.lines("./input") do
	i, j = string.find(line, "%s")
	a, b = string.find(line, "%d", j)
	table.insert(left, tonumber(string.sub(line, 1, j)))
	table.insert(right, tonumber(string.sub(line, a, -1)))
end
table.sort(left)
print(table.concat(left, " "))

table.sort(right)
print(table.concat(right, " "))

for i = 1, #left do
	print(left[i], " - ", right[i], " = ", math.abs(tonumber(left[i]) - tonumber(right[i])))
	diff = math.abs(tonumber(left[i]) - tonumber(right[i])) + diff
end

print(diff)
