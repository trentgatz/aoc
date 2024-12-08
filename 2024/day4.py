"""
day 4

word search
word: XMAS

horizontal, diagonal, backwards, overlapping(?)

bad assumption, 1 X can be multiple words

"""

WORD = 'XMAS'

def make_grid(file):
    data = []
    for line in open(file, 'r'):
        data.append(line.replace('\n','').upper())
    return(data)

def isword(pos, data):
    """ pos [0] = row, [1] = column
    - need to try all 8 possible directions
    """
    # Each Check does all letter, except first
    # return early if not not word
    # Up Left

    nwords = 0
    # check if First letter matches
    if data[pos[0]][pos[1]] != WORD[0]:
        return nwords
    
    # Stop Wrapping / Invalid indicies
    can_go_up = (pos[0]+1-len(WORD) >=0)
    can_go_down = (pos[0]-1+len(WORD) < len(data))
    can_go_left = (pos[1]+1-len(WORD) >= 0)
    can_go_right = (pos[1]-1+len(WORD) < len(data[0]))

    # 1. Up Left
    inc = True
    if can_go_up and can_go_left:
        for idx, (row, col) in enumerate(zip(range(pos[0]-1, pos[0]-len(WORD), -1), range(pos[1]-1, pos[1]-len(WORD), -1))):
            if data[row][col] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1

    # 2. Up
    inc = True
    if can_go_up:
        for idx, row in enumerate(range(pos[0]-1, pos[0]-len(WORD), -1)):
            if data[row][pos[1]] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1
                
    # 3. Up Right
    inc = True
    if can_go_up and can_go_right:
        for idx, (row, col) in enumerate(zip(range(pos[0]-1, pos[0]-len(WORD), -1), range(pos[1]+1, pos[1]+len(WORD)))):
            if data[row][col] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1

    # 4. Right
    inc = True
    if can_go_right:
        for idx, col in enumerate(range(pos[1]+1, pos[1]+len(WORD))):
            if data[pos[0]][col] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1
    
    # 5. Down Right
    inc = True
    if can_go_down and can_go_right:
        for idx, (row, col) in enumerate(zip(range(pos[0]+1, pos[0]+len(WORD)), range(pos[1]+1, pos[1]+len(WORD)))):
            if data[row][col] != WORD[idx+1]:
                inc = False
                break
        if inc: 
            nwords +=1
    
    # 6. Down
    inc  = True
    if can_go_down:
        for idx, row in enumerate(range(pos[0]+1, pos[0]+len(WORD))):
            if data[row][pos[1]] != WORD[idx+1]:
                inc = False
                break
        if inc: 
            nwords +=1
    
    # 7. Down Left
    inc = True
    if can_go_down and can_go_left:
        for idx, (row, col) in enumerate(zip(range(pos[0]+1, pos[0]+len(WORD)), range(pos[1]-1, pos[1]-len(WORD), -1))):
            if data[row][col] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1
    
    # 8. Left
    inc = True
    if can_go_left:
        for idx, col in enumerate(range(pos[1]-1, pos[1]-len(WORD), -1)):
            if data[pos[0]][col] != WORD[idx+1]:
                inc = False
                break
        if inc:
            nwords +=1    
    return nwords

def check_letter(row, col, letter, data):
    """
    gotta be a better way, not sure how to handle breaks.

    0 - False
    1 -  True
    -1 break"""
    if data[row][col] != letter:
        pass
    return True



def part1(file):
    data = make_grid(file)
    nrows = len(data)
    ncols = len(data[0])

    word_count = 0
    for row in range(nrows):
        for col in range(ncols):
            plus = isword([row, col], data)
            word_count = word_count + isword([row, col], data)
            
    return word_count


if __name__ == "__main__":
    # file = '2024/day4_ex.txt'
    file = '2024/day4.txt'
    # file = '2024/day4_cust_test.txt'
    print('part1: ' + str(part1(file)))

    """answer: 2456 --- too low"""

