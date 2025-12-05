function check_joltage(line)
    vals = parse.(Int, [i for i in line])
    act = Vector{Int}(undef, 12)
    act .= 0
    left = 1
    for (i, j) in enumerate(act)
        sub = vals[left:end-(length(act)-i)]
        max = maximum(sub)
        left += findfirst(x -> x == max, sub)
        act[i] = max
    end
    pot = map(x -> 10^(x - 1), reverse([i for (i, j) in enumerate(act)]))
    return sum(act .* pot)
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day03/input.txt")    
    println(sum(check_joltage.(lines)))
end

@time main()