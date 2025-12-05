function count_zeros(lines)
    pos = 50
    count = 0
    for i in lines
        if startswith(i, 'L')
            pos = pos - parse(Int64, lstrip(i, 'L'))
        else
            pos = pos + parse(Int64, lstrip(i, 'R'))
        end
        pos = (pos + 1000) % 100
        if pos == 0
            count += 1
        end
    end
    return count
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day01/input.txt")
    println(count_zeros(lines))
end

@time main()