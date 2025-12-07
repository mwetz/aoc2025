function main()
    lines = readlines("C:/tmp/aoc/2025/day07/input.txt")
    tiles =  map(x -> [i for i in x], lines)
    total = 0
    beams = findall(p -> p == 'S', tiles[1])
    splitter = findall.(p -> p == '^', tiles)
    for row in splitter
        hits = intersect(beams, row)
        total += length(hits)
        setdiff!(beams, hits)
        unique!(union!(beams, union(hits .- 1, hits .+ 1)))
    end
    println(total)
end

@time main()