function main()
    lines = readlines("C:/tmp/aoc/2025/day07/input.txt")
    tiles =  map(x -> [i for i in x], lines)
    splitter = findall.(p -> p == '^', tiles)
    beams = Dict(i => 0 for i in 1:length(tiles[1]))
    beams[findall(p -> p == 'S', tiles[1])[1]] = 1
    for row in splitter
        if length(row) > 0
            hits = filter(x -> x ∈ row, keys(filter(((k,v),) -> v > 0, beams)))
            for i in hits
                cur = beams[i]
                beams[i] = 0
                beams[i-1] += cur
                beams[i+1] += cur
            end
        end
    end
    println(sum(values(beams)))
end

@time main()