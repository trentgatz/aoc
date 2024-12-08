"""
DAY 3:
- completed while helping Andi with Day 1


- find a fcn: mul(x,y) = x*y, ignore everything else



part2:
new keywords
do - proceed with next mult
don't - ignore next mult

programs starts in 'DO' state


~20 min for part 1..... 1 hour total for part 2.

- did not know regex at all. made it tough..
wanted to do inline for loop for should_do(), didn't work so well



"""

import re

def day1(file):
    regex = re.compile(r'mul\(\d+,\d+\)')
    # assumes only 1 line?
    with open(file, 'r') as text:
        data = text.read().replace('\n','')        
    muls = regex.findall(data)

    total = 0
    for mul in muls:
        nums = re.findall(r'\d+', mul)
        total = total + (int(nums[0]) * int(nums[1]))
    return total

def day2(file):
    
    # Patterns to search for
    substrings = {
        'mul': re.compile(r'mul\(\d+,\d+\)'),
        'do': re.compile(r'do\(\)'),
        'donot': re.compile(r"don't\(\)")
    }

    idxs = {
        'mul': [],
        'do': [],
        'donot': []
    }
    # Read file as single string
    with open(file, 'r') as text:
        data = text.read().replace('\n', '')

    # Get all indexes
    for key, exp in substrings.items():
        temp = exp.finditer(data)
        for match in temp:
            idxs[key].append(match)


    # idxs[key][number].group() == text
    # idxs[key][number].start() == starting index of text
    
    total = 0
    for mul in idxs['mul']:
        print('mul pos: ' + str(mul.start()))
        if not should_do(mul.start(), idxs):
            continue

        nums = re.findall(r'\d+', mul.group())
        total = total + int(nums[0]) * int(nums[1])
    return total

def should_do(start, idxs):
    for i in reversed(range(start)):
        # for idx in idxs['do']:
        #     print(idx.start())
        # if [i == idx.start() for idx in idxs['do']]:
        
        for idx in idxs['do']:
            if i == idx.start():
                print('do found')
                print(i)
                print(idx.start())
                print('\n\n')
                return True
        # if [i == idx.start() for idx in idxs['donot']]:
        #     print("don't found")
        #     return False
        for idx in idxs['donot']:
            if i == idx.start():
                print('dont found')
                print(i)
                print(idx.start())
                return False
        
    print('not found...')
    return True # if not found ,assume true



if __name__ == "__main__":
    # file = '2024/day3_ex.txt'
    # file = '2024/day3_ex2.txt'
    file = '2024/day3.txt'

    print('answer: ' + str(day2(file)))
