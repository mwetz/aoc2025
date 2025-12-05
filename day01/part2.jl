function count_zeros(lines)
    pos::Int64 = 50
    count::Int64 = 0
    rot::Int64 = 0
    for i in lines
        if startswith(i, 'L')
            rot = parse(Int64, lstrip(i, 'L'))
        else
            rot = parse(Int64, lstrip(i, 'R'))
        end

        # Count full rotations
        passes = floor((rot) / 100, digits=0)
        count += passes
        rot = rot - passes * 100

        if startswith(i, 'L')
            rot = -rot
        else
            rot = rot
        end

        new_pos = pos + rot
        new_pos_mod = (new_pos + 10000) % 100

        # Click on backward pass
        if new_pos <= 0 && pos > 0
            count += 1
        end

        # Click on forward pass
        if new_pos >= 100 && pos < 100
            count += 1
        end

        pos = new_pos_mod
    end
    return count
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day01/input.txt")
    println(count_zeros(lines))
end

@time main()