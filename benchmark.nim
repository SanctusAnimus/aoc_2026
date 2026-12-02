import std/[monotimes, strutils]

template benchmark*(name: string, body: untyped, runs: int = 1000) =
    block:
        let iterations = runs
        assert iterations > 0

        var minNs = high(int64)
        var maxNs = 0'i64
        var totalNs = 0'i64

        var result: typeof(body)

        for i in 0 ..< iterations:
            let startedAt = getMonoTime().ticks
            result = body
            let elapsed = getMonoTime().ticks - startedAt

            minNs = min(minNs, elapsed)
            maxNs = max(maxNs, elapsed)
            totalNs += elapsed

        let minMs = minNs.float64 * 1e-6
        let maxMs = maxNs.float64 * 1e-6
        let avgMs = totalNs.float64 / iterations.float64 * 1e-6

        echo name, ": ", result
        echo "  Min:  ", formatFloat(minMs, ffDecimal, 6), " ms"
        echo "  Max:  ", formatFloat(maxMs, ffDecimal, 6), " ms"
        echo "  Avg:  ", formatFloat(avgMs, ffDecimal, 6), " ms"
        echo "  Runs: ", iterations
        echo ""