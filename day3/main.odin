package main

import "core:strings"
import "core:fmt"
INPUT :: #load("input.txt", string)
EXAMPLE :: """
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
"""
main :: proc() {
    fmt.println(solve_part_one(INPUT))
}

solve_part_one :: proc(input: string) -> int{
    tree_map, err := strings.split_lines(strings.trim_right_space(input))
    if err != nil {
        panic("PANIC!")
    }
    squares := 0

    height, width := len(tree_map), len(tree_map[0])

    for row in 0..<height {
        for col in 0..<width {
            if tree_map[row][col] == '#' {
                for i := col + 1; i < width; i += 1 {
                    length := i - col
                    if row + length >= height {
                        break
                    }

                    if tree_map[row][i] != '#' {
                        continue
                    }

                    if tree_map[row + length][col] == '#' &&
                        tree_map[row + length][i] =='#' {
                        squares += 1
                    }
                }
            }
        }
    }

    return squares
}