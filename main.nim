import std/[os, strutils]
import days/[day01, day02, day03]

let days = [
    day01.run,
    day02.run,
    day03.run
]

proc main() =
    if paramCount() != 1:
        quit("Usage: aoc <day>", QuitFailure)

    var day: int

    try:
        day = parseInt(paramStr(1))
    except ValueError:
        quit("Invalid day number", QuitFailure)

    if day < 1 or day > days.len:
        quit("Day not implemented", QuitFailure)

    echo "=== Day ", day, " ==="
    days[day - 1]()

when isMainModule:
    main()