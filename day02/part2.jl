lines = readlines("C:/tmp/aoc/2025/day02/input.txt")
lines = split.(split(lines[1], ','), '-')

function check_range(line)
    checkval = [11, 111, 1111, 11111, 111111, 1111111, 11111111, 111111111, 1111111111, 101, 10101, 1010101, 101010101, 1001, 1001001, 1001001001, 10001, 100010001, 100001]
    mindiv = [1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 10, 10, 10, 100, 100, 100, 1000, 1000, 10000]
    maxdiv = [9, 9, 9, 9, 9, 9, 9, 9, 9, 99, 99, 99, 99, 999, 999, 999, 9999, 9999, 99999]
    rng = range(parse(Int, line[1]), parse(Int, line[2]))
    filtered = rng[vec(any((mod.(rng, transpose(checkval)) .== 0) .& (div.(rng, transpose(checkval)) .<= transpose(maxdiv)) .& (div.(rng, transpose(checkval)) .>= transpose(mindiv)), dims=2))]
    sum(filtered)
end

println(sum(check_range.(lines)))