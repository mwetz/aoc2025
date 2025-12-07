function main()
    lines = readlines("C:/tmp/aoc/2025/day06/input.txt")
    numbers = map(x->parse.(Int, split(x, ' ', keepempty=false)), lines[1:end-1])
    numbers = transpose(reduce(hcat, numbers))
    operands = split(lines[end], ' ', keepempty=false)
    total = 0
    for (i, o) in enumerate(operands)
        if o == "+"
            total += sum(numbers[:,i])
        else
            total += prod(numbers[:,i])
        end
    end
    return total
end

@time main()