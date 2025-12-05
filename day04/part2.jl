function in_bounds(pos, size)
    return pos[1] ≥ 1 && pos[1] ≤ size[1] && pos[2] ≥ 1 && pos[2] ≤ size[2]
end

function get_sur(pos)
    unique(pos .+ [
        CartesianIndex(-1, -1),
        CartesianIndex(-1, 0),
        CartesianIndex(-1, 1),
        CartesianIndex(0, 1),
        CartesianIndex(1, 1),
        CartesianIndex(1, 0),
        CartesianIndex(1, -1),
        CartesianIndex(0, -1),
    ])
end

function count_sur(pos, boxes, tilessize)
    sur = filter(p -> in_bounds(p, tilessize), get_sur(pos))
    return length(intersect(sur, boxes)) < 4
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day04/input.txt")
    tiles = permutedims(reduce(hcat, [[i for i in line] for line in lines]))
    removed = 0
    boxes = findall(p -> p == '@', tiles)

    res = filter(p -> count_surrounding(p, boxes, size(tiles)), boxes)
    while length(res) > 0
        removed += length(res)
        setdiff!(boxes, res)
        check = intersect(unique(reduce(vcat, map(p -> get_sur(p), res))), boxes)
        res = filter(p -> count_surrounding(p, boxes, size(tiles)), check)
    end
    println(removed)
end

@time main()
