function is_fresh(ingredient, ranges)
    for rng in ranges
        if ingredient ∈ rng
            return true
        end
    end
    return false 
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day05/input.txt")
    splitat = findfirst(x -> x == "", lines)
    ranges = map(l -> range(parse.(Int, split(l, '-'))...), lines[1:splitat-1])
    ingredients = parse.(Int, lines[splitat+1:end])
    res = sum(map(i -> is_fresh(i, ranges), ingredients))
    println(res)
end

@time main()