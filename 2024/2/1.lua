
local counter = 0
local line_counter = 0
for line in io.lines("./test_2") do
	line_counter = line_counter + 1
	local nums = {}
	for n in string.gmatch(line, "%d+") do
		table.insert(nums, tonumber(n))
	end
	local isup = (nums[1] < nums[2])
	for i = 1, (#nums-1) do
		if isup then
			if (nums[i] >= nums[i+1]) or (nums[i]+3 < nums[i+1]) then
				counter = counter + 1
				break
			end
		else
			if (nums[i] <= nums[i+1]) or (nums[i]-3 > nums[i+1]) then
				counter = counter + 1
				break
			end
		end
	end
end

print(line_counter - counter)

