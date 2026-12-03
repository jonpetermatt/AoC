import re

f = open("./input", 'r')
lines = f.readlines()

total = 0

dig = ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine"]
gid = []
for i in dig:
    gid.append(i[::-1])
digstring = "one|two|three|four|five|six|seven|eight|nine"
gidstring = "|".join(gid)
for line in lines:
    print(line)
    first = ""
    last = ""
    reg = re.search('[0-9]|'+digstring, line)
    if reg.group() in dig:
        first = str(dig.index(reg.group()) + 1)
    else:
        first = str(reg.group())
    
    print(first)
    reg = re.search('[0-9]|'+gidstring, line[::-1])
    if reg.group() in gid:
        last = str(gid.index(reg.group()) + 1)
    else:
        last = str(reg.group())
    
    print(last)

    total = total + int(first+last)

print(total)
