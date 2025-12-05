function in_bounds(pos, tilessize)
    return pos[1] ≥ 1 && pos[1] ≤ tilessize[1] && pos[2] ≥ 1 && pos[2] ≤ tilessize[2]
end

function count_surrounding(pos, tiles)
    sur = pos .+ [
        CartesianIndex(-1, -1),
        CartesianIndex(-1, 0),
        CartesianIndex(-1, 1),
        CartesianIndex(0, 1),
        CartesianIndex(1, 1),
        CartesianIndex(1, 0),
        CartesianIndex(1, -1),
        CartesianIndex(0, -1),
    ]
    sur = filter(sur -> in_bounds(sur, size(tiles)), sur)
    return sum(tiles[sur] .== '@') < 4
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day04/input.txt")
    tiles = permutedims(reduce(hcat, [[i for i in line] for line in lines]))
    allpos = findall(p -> p == '@', tiles)
    res = filter(p -> count_surrounding(p, tiles), allpos)
    println(length(res))
end

@time main()