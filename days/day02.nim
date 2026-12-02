import ../benchmark
import std/[os, strutils]
import std/tables
import std/algorithm

proc toOffset(c: char): int=
    case c:
    of 'r':
        return 0
    of 'o':
        return 1
    of 'y':
        return 2
    of 'g':
        return 3
    of 'b':
        return 4
    of 'v':
        return 5
    else:
        discard

proc part1(input: string): int =
    var current = 'r';
    var currentOffset = 0;
    var steps = 0

    for c in input:
        if c == current:
            steps += 6
            continue

        var offset: int = toOffset(c)

        if offset > currentOffset:
            # simply move to new offset within cycle
            steps += offset - currentOffset
        else:
            # finish full cycle, then move to new offset
            steps += 6 - currentOffset + offset

        current = c
        currentOffset = offset

    return steps

proc part2(input: string): int =
    # extract all Rs and put them first
    # then V -> B -> G -> Y -> O, reverse of the usual order because that's the furthest it is from starting R
    var frequencies = toCountTable(input)

    var chars = @['r', 'v', 'b', 'g', 'y', 'o']

    # fancy ahh way of preallocating a string, and putting chars into it
    var totalLen: int = 0
    for c in chars:
        totalLen += frequencies[c]

    var result = newString(totalLen)
    var pos = 0

    for c in chars:
        let n = frequencies[c]

        for i in 0 ..< n:
            result[pos] = c
            inc pos

    return part1(result)

proc run*() =
    let input = readFile("inputs/day02.txt").strip()

    benchmark("Part 1", part1(input))
    benchmark("Part 2", part2(input))
