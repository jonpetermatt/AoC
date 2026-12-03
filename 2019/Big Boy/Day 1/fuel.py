
def root(value):
    total = 0
    while value > 6:
        value = (value//3)-2
        total += value

    return total


total = 0
f = open("bigboyinput", "r")
for i in f:
    line = int(f.readline())
    total += root(int(line))

print(total)
