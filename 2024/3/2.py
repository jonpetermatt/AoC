import sys
import re

number = str(sys.argv[1])
file = open(sys.argv[1])
data = file.readlines()
file.close()

total = 0
line = ""
for l in data:
    line += l



loc = line.find("don't()")
while loc != -1:
    end = line.find("do()", loc+7)
    if end != -1:
        line = line[:loc] + line[end+4:]
        loc = line.find("don't()")
    else:
        break

mul_list_text = re.findall("mul\(\d?\d?\d,\d\d?\d?\)", line)
for mul in mul_list_text:
    left_val = mul[mul.find('(')+1:mul.find(',')]
    right_val = mul[mul.find(',')+1:mul.find(')')]
    total = total + (int(left_val)*int(right_val))

print(total)
