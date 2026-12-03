local function check_line(nums)
	local isup = (nums[1] < nums[2])
	for i = 1, (#nums-1) do
		if isup then
			if (nums[i] >= nums[i+1]) or (nums[i]+3 < nums[i+1]) then
				return false
			end
		else
			if (nums[i] <= nums[i+1]) or (nums[i]-3 > nums[i+1]) then
				return false
			end
		end
	end
	return true
end


local counter = 0
local line_counter = 0
local input = {}
for line in io.lines(arg[1]) do
	line_counter = line_counter + 1
	local nums = {}
	for n in string.gmatch(line, "%d+") do
		table.insert(nums, tonumber(n))
	end
	table.insert(input, nums)
end

for i = 1, (#input) do
	print(i)
	local nums = input[i]
	if check_line(nums) then
		counter = counter + 1
	else
		for j = 1, (#nums) do
			local nums_first = {}
			for k = 1, (#nums) do
				table.insert(nums_first, nums[k])
			end
			table.remove(nums_first, j)
			if check_line(nums_first) then
				counter = counter + 1
				break
			end
		end
	end
end

print("Count: ", counter)
