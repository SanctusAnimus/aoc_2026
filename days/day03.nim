import ../benchmark
import std/[os, strutils]
import std/tables
import std/algorithm


proc part1(input: seq[string]): int =
    var line_len = input[0].len  
    var input_len = input.len

    var squares: int = 0

    # search for # in line, then do diagonal check for forward squares, and validate two other edges
    for line_idx, line in input[0..^2]:
        # echo "iterating ", line 
        for c_idx, c in line[0..^2]:
            if c == '.':
                continue  

            # echo "found # at ", line_idx, " ", c_idx

            for i in 1 ..< (line_len - c_idx):
                var line_offset = line_idx + i
                var char_offset = c_idx + i
                if line_offset >= input_len:
                    break
                # echo "> nested check ", i, " ", line_offset, " ", char_offset

                if input[line_offset][char_offset] == '.':
                    continue
                
                if input[line_idx][char_offset] == '.' or input[line_offset][c_idx] == '.':
                    continue

                squares += 1
                # echo "found a square!"

    return squares

proc part2(input: seq[string]): int =
    var line_len = input[0].len  
    var input_len = input.len

    var squares: int = 0

    # search for # in line, then search for second # in sub-square from it, rotate direction 45 deg and 90 deg and check if they have #
    for line_idx, line in input[0..^2]:
        # echo "iterating ", line 
        for c_idx, c in line[0..^2]:
            if c == '.':
                continue

            # echo "got first # at ", line_idx, " ", c_idx, " searching until ", (line_len - c_idx), " ", (input_len - line_idx - 1)

            for j in line_idx ..< input_len:
                for i in (c_idx + 1) ..< line_len:
                    if j == line_idx and i == c_idx:
                        continue

                    var cc = input[j][i]
                    if cc == '.':
                        continue

                    # echo "> got second # at ", j, " ", i

                    # we got #, now rotate offset to it by 90deg and 45 deg

                    var offset_x = i - c_idx
                    var offset_y = j - line_idx

                    # echo "> direction is ", offset_x, " ", offset_y
                    # echo "> first check will be at ", line_idx + offset_x , " ", c_idx - offset_y
                    # echo "> second check will be at ", line_idx + offset_x + offset_y, " ", c_idx + offset_x - offset_y
                    # (offset_x, offset_y)
                    # rotated 90deg is -offset_y, offset_x
                    var sq_y = line_idx + offset_x
                    var sq_x = c_idx - offset_y
                    if (sq_y < 0 or sq_y >= input_len):
                        continue
                    if (sq_x < 0 or sq_x >= line_len):
                        continue

                    if input[sq_y][sq_x] == '.':
                        continue
                    
                    # rotated 45deg is P1.x + x - y, P1.y + x + y
                    var rot_y = line_idx + offset_x + offset_y
                    var rot_x = c_idx + offset_x - offset_y
                    if (rot_y < 0 or rot_y >= input_len): 
                        continue
                    if (rot_x < 0 or rot_x >= line_len): 
                        continue

                    if input[rot_y][rot_x] == '.':
                        continue;

                    # echo "got a square!"

                    squares += 1
    
    return squares

proc run*() =
    let input = readFile("inputs/day03.txt").strip().splitLines()

    benchmark("Part 1", part1(input), 100)
    benchmark("Part 2", part2(input), 100)
