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

function main()
    lines = readlines("C:/tmp/aoc/2025/day04/input.txt")
    tiles = permutedims(reduce(hcat, [[i for i in line] for line in lines]))
    removed = 0
    boxes = findall(p -> p == '@', tiles)
    box_sur = Dict(x => filter(y -> y ∈ boxes, get_sur(x)) for x in boxes)

    res = keys(filter(((k, v),) -> length(v) < 4, box_sur))
    while length(res) > 0
        box_sur = filter(((k, v),) -> length(v) >= 4, box_sur)
        removed += length(res)
        println(removed)
        for (k, v) in box_sur
            box_sur[k] = setdiff(v, res)
        end
        res = keys(filter(((k, v),) -> length(v) < 4, box_sur))
    end
    println(removed)
end

@time main()