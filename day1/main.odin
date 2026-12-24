package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:testing"

INPUT :: #load("input.txt", string)
EXAMPLE :: """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

main :: proc() {
    fmt.println("Part one:", solve_part_one(INPUT))
    fmt.println("Part two:", solve_part_two(INPUT))
}

solve_part_one :: proc(input: string) -> int {
    it := input
    id_counts: [1000]int
    for line in strings.split_lines_iterator(&it) {
        num, ok := strconv.parse_int(line)
        if !ok {
            panic("Failed to convert input to int")
        }
        id_counts[num] += 1
    }

    //part 1
    max1, max2, max3 := 0, 0, 0
    for count, id in id_counts {
        if count > id_counts[max1] {
            max3 = max2
            max2 = max1
            max1 = id
        } else if count > id_counts[max2] {
            max3 = max2
            max2 = id
        } else if count > id_counts[max3] {
            max3 = id
        }
    }

    return max1 * max2 * max3
}

solve_part_two :: proc(input: string) -> int {
    it := input
    id_counts: [1000]int
    for line in strings.split_lines_iterator(&it) {
        num, ok := strconv.parse_int(line)
        if !ok {
            panic("Failed to convert input to int")
        }
        id_counts[num] += 1
    }
    
    min1, min2, min3 := 0, 0, 0
    for count, id in id_counts {
        if count == 0 {
            continue
        }
        if count < id_counts[min1] || min1 == 0 {
            min3 = min2
            min2 = min1
            min1 = id
        } else if count < id_counts[min2] || min2 == 0 {
            min3 = min2
            min2 = id
        } else if count < id_counts[min3] || min3 == 0 {
            min3 = id
        }
    }

    return min1 * min2 * min3
}

@(test)
part_one_test :: proc(t: ^testing.T) {
    result1 := solve_part_one(EXAMPLE)
    testing.expect_value(t, result1, 186276)
    result2 := solve_part_two(EXAMPLE)
    testing.expect_value(t, result2, 193050)
}