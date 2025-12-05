function check_joltage(line)
    vals = parse.(Int, [i for i in line])
    first::Int = 0
    second::Int = 0
    for (i, j) in enumerate(vals)
        if j >= first && i < length(vals)
            if j == first
                second = maximum(vcat([second], vals[i+1:end]))
            else
                second = maximum(vals[i+1:end])
            end
            first = j
        end
    end
    jolt = first * 10 + second
    return jolt
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day03/input.txt")
    println(sum(check_joltage.(lines)))
end

@time main()