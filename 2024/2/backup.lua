
local counter = 0
local line_counter = 0
for line in io.lines("./test") do
	line_counter = line_counter + 1
	local nums = {}
	for n in string.gmatch(line, "%d+") do
		table.insert(nums, tonumber(n))
	end
	local isup = (nums[1] < nums[2])
	local single = false
	print("Line ", line_counter)
	for i = 1, (#nums-1) do
		print(table.concat(nums, " "), " ", #nums, "\n", i, nums[i])
		if isup then
			if (nums[i] >= nums[i+1]) or (nums[i]+3 < nums[i+1]) then
				if single then
					counter = counter + 1
					break
				end
				if i+1 == #nums then
					break
				--[[elseif (nums[i] >= nums[i+2]) or (nums[i]+3 < nums[i+2]) then
					counter = counter + 1
					break
				]]--
				else
					table.remove(nums, i+1)
					print(table.concat(nums, " "))
					i = i - 1
					single = true
				end
			end
		else
			if (nums[i] >= nums[i+1]) or (nums[i]-3 < nums[i+1]) then
				if single then
					counter = counter + 1
					break
				end
				if i+1 == #nums then
					table.remove(nums)
					i = i - 1
					single = true
				elseif (nums[i] >= nums[i+2]) or (nums[i]-3 < nums[i+2]) then
					counter = counter + 1
					break
				else
					table.remove(nums, i+1)
					i = i - 1
					single = true
				end
			end
		end
	end
end

print(line_counter - counter)

