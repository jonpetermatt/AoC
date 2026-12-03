import sys
import re

number = str(sys.argv[1])
file = open(sys.argv[1])
data = file.readlines()
file.close()

total = 0
for line in data:
    mul_list_text = re.findall("mul\(\d?\d?\d,\d\d?\d?\)", line)
    print(mul_list_text)
    for mul in mul_list_text:
        left_val = mul[mul.find('(')+1:mul.find(',')]
        right_val = mul[mul.find(',')+1:mul.find(')')]
        total = total + (int(left_val)*int(right_val))

print(total)
