function check_val(rng, digits)
    active::Vector{Int} = [2, 3, 4, 5, 6, 7, 8, 9, 10, 4, 6, 8, 10, 6, 9, 8, 10]
    checkval::Vector{Int} = [11, 111, 1111, 11111, 111111, 1111111, 11111111, 111111111, 1111111111, 0101, 010101, 01010101, 0101010101, 001001, 001001001, 00010001, 0000100001]
    mask = active .== digits
    return any((mod.(rng, transpose(checkval[mask])) .== 0), dims=2)
end

function check_range(line)
    total::Int = 0
    s::Int = parse(Int, line[1])
    e::Int = parse(Int, line[2])
    rng = range(s, e)
    ls::Int = length(digits(s))
    le::Int = length(digits(e))
    if ls == le
        return sum(rng[vec(check_val(rng, ls))])
    else
        for d in range(ls, le)
            sub = filter(x -> length(digits(x)) == d, rng)
            total += sum(sub[vec(check_val(sub, d))])
        end
        return total
    end
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day02/input.txt")
    lines = split.(split(lines[1], ','), '-')
    res = check_range.(lines)
    println(sum(res))
end

@time main()