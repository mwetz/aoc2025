function get_total_valid(ranges)
    total = 0
    while length(ranges) > 0
        s = minimum(map(x -> x[1], ranges))
        e = s
        active = filter(x -> x[1] == s, ranges)
        ranges = setdiff(ranges, active)
        while length(active) > 0
            e_new = maximum(map(x -> x[2], active))
            if e_new > e
                e = e_new
            end
            active = filter(x -> x[1] <= e, ranges)
            ranges = setdiff(ranges, active)
        end
        println(s, e)
        total += e - s + 1
    end
    return total
end

function main()
    lines = readlines("C:/tmp/aoc/2025/day05/input.txt")
    splitat = findfirst(x -> x == "", lines)
    ranges = map(l -> parse.(Int, split(l, '-')), lines[1:splitat-1])
    res = get_total_valid(ranges)
    println(res)
end

@time main()
# 338908720231062 too low
# 352681648086146