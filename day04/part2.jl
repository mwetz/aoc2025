function remove_boxes(tiles)
    return tiles .& (sum([
        circshift(tiles, (-1, -1)),
        circshift(tiles, (0, -1)),
        circshift(tiles, (1, -1)),
        circshift(tiles, (1, 0)),
        circshift(tiles, (1, 1)),
        circshift(tiles, (0, 1)),
        circshift(tiles, (-1, 1)),
        circshift(tiles, (-1, 0)),
    ]) .> 3)
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day04/input.txt")
    tiles_char = permutedims(reduce(hcat, [[i for i in line] for line in lines]))
    tiles = convert(Matrix{Int8}, map(x -> x == '@', tiles_char))
    
    # Pad matrix
    a = tiles[:, 1]
    a .= 0
    tiles = hcat(a, tiles, a)
    b = transpose(tiles[1, :])
    b .= 0
    tiles = vcat(b, tiles, b)

    init = sum(tiles)
    previous = 1
    current = 0
    while previous - current > 0
        previous = sum(tiles)
        tiles = remove_boxes(tiles)
        current = sum(tiles)
    end
    println(init - current)
end

@time main()
