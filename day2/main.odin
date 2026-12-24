package main

import "core:fmt"
INPUT :: #load("input.txt")

main :: proc() {
    fmt.println(solve_part_one(INPUT))
    fmt.println(solve_part_two(INPUT))
}

solve_part_one :: proc(input: []u8) -> int {
    color_map := make(map[u8]int)
    defer delete(color_map)
    color_map['r'] = 0
    color_map['o'] = 1
    color_map['y'] = 2
    color_map['g'] = 3
    color_map['b'] = 4
    color_map['v'] = 5

    prev := 0
    distance := 0
    for color in INPUT {
        next, ok := color_map[color]
        if !ok {
            continue
        }

        diff := next - prev
        if diff <= 0 {
            diff += 6
        }
        distance += diff
        prev = next
    }
    return distance
}

solve_part_two :: proc(input: []u8) -> int {
    color_counts := make(map[u8]int)
    defer delete(color_counts)

    for color in input {
        color_counts[color] += 1
    }
    priority := [6]u8{'o','y','g','b','v','r'}
    curr := 5
    distance := 0
    #reverse for color, i in priority {
        count, ok := color_counts[color]
        if !ok {
            continue
        }

        distance += count * 6
        distance -= curr - i
        curr = i
    }
    
    return distance
}