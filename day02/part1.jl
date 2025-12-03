lines = readlines("C:/tmp/aoc/2025/day02/input.txt")
lines = split.(split(lines[1], ','), '-')

function check_range(line)
    checkval = parse(Int, "1" * "0"^floor(Int, length(line[2]) / 2 - 1) * "1")
    rng = range(parse(Int, line[1]), parse(Int, line[2]))
    sum(rng[(mod.(rng, checkval).==0).&(div.(rng, checkval).<checkval-1).&(mod.(length.(digits.(rng)), 2).==0)])
end

println(sum(check_range.(lines)))