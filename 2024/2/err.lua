
local counter = 0
local line_counter = 0
for line in io.lines(arg[1]) do
	line_counter = line_counter + 1
	local nums = {}
	for n in string.gmatch(line, "%d+") do
		table.insert(nums, tonumber(n))
	end
	if nums[1] == nums[2] then
		
		
		
		table.remove(nums, 1)
		
		local isup = (nums[1] < nums[2])
		for i = 1, (#nums-1) do
			if isup then
				if (nums[i] >= nums[i+1]) or (nums[i]+3 < nums[i+1]) then
					
					counter = counter + 1
						print(table.concat(nums, " "))
					break
				end
			else
				if (nums[i] <= nums[i+1]) or (nums[i]-3 > nums[i+1]) then
					
					counter = counter + 1
						print(table.concat(nums, " "))
					break
				end
			end
		end
	else
		local isup = (nums[1] < nums[2])
		local bad = false
		local first_val = 0
		local sec_val = 0
		
		
		
		for i = 1, (#nums-1) do
			if isup then
				if (nums[i] >= nums[i+1]) or (nums[i]+3 < nums[i+1]) then
					
					bad = true
					first_val = i
					sec_val = i+1
					break
				end
			else
				if (nums[i] <= nums[i+1]) or (nums[i]-3 > nums[i+1]) then
					
					bad = true
					first_val = i
					sec_val = i+1
					break
				end
			end
		end
		if bad then
			bad = false
			local nums_first = {}
			
			for i = 1, (#nums) do
				table.insert(nums_first, nums[i])
			end
			table.remove(nums_first, first_val)

			
			for i = 1, (#nums_first-1) do
				if isup then
					if (nums_first[i] >= nums_first[i+1]) or (nums_first[i]+3 < nums_first[i+1]) then
						
						bad = true
						break
					end
				else
					if (nums_first[i] <= nums_first[i+1]) or (nums_first[i]-3 > nums_first[i+1]) then
						
						bad = true
						break
					end
				end
			end
		end
		if bad then
			
			local nums_sec = {}
			for i = 1, (#nums) do
				table.insert(nums_sec, nums[i])
			end
			table.remove(nums_sec, sec_val)

			for i = 1, (#nums_sec-1) do
				if isup then
					if (nums_sec[i] >= nums_sec[i+1]) or (nums_sec[i]+3 < nums_sec[i+1]) then
						counter = counter + 1
						print(table.concat(nums, " "))
						break
					end
				else
					if (nums_sec[i] <= nums_sec[i+1]) or (nums_sec[i]-3 > nums_sec[i+1]) then
						counter = counter + 1
						print(table.concat(nums, " "))
						break
					end
				end
			end
		end
	end
end

