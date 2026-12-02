import ../benchmark
import std/[os, strutils]
import std/tables
import std/algorithm


proc part1(input: seq[string]): int =
    var frequencies = toCountTable(input)
    frequencies.sort()
    
    var p1 = 1
    var idx = 0

    for key in frequencies.keys:
        p1 *= parseInt(key)
        idx += 1
        if idx == 3:
            break

    return p1

proc part2(input: seq[string]): int =
    var frequencies = toCountTable(input)
    frequencies.sort(SortOrder.Ascending)
    
    var p2 = 1
    var idx = 0

    for key in frequencies.keys:
        p2 *= parseInt(key)
        idx += 1
        if idx == 3:
            break
    
    return p2

proc run*() =
    let input = readFile("inputs/day01.txt").strip().splitLines()

    benchmark("Part 1", part1(input))
    benchmark("Part 2", part2(input))
