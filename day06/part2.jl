function main()
    lines = readlines("C:/tmp/aoc/2025/day06/input.txt")
    numbers = permutedims(reduce(hcat, map(x -> [i for i in x], lines[1:end-1])))
    a = permutedims(Vector{Char}(undef, size(numbers)[2]))
    a .= ' '
    numbers = map(x -> parse.(Int, x), split.(split(prod(vcat(numbers, a)), "     ", keepempty=false), " ", keepempty=false))

    operands = split(lines[end], ' ', keepempty=false)
    total = 0
    for (i, o) in enumerate(operands)
        if o == "+"
            total += sum(numbers[i])
        else
            total += prod(numbers[i])
        end
    end
    return total
end

@time main()
