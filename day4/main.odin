package main

import "core:unicode/utf8"
import "core:strings"
import "core:fmt"

INPUT :: #load("input.txt", string)

EXAMPLE :: """
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
"""

EXAMPLE2 :: """
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
"""

main :: proc() {
    fmt.println(solve_part_one(INPUT))
    fmt.println(solve_part_two(INPUT))
}

solve_part_one :: proc(input: string) -> int {
    total := 0

    it := input
    for line in strings.split_lines_iterator(&it) {
        start, end := 0, len(line) - 1
        for start < len(line) && line[start] == '?' {
            start += 1
        }

        for end >= 0 && line[end] == '?' {
            end -= 1
        }

        if start >= end {
            total += 1
            continue
        }

        barcode := line[start:end+1]
        total += find_smallest_instruction(barcode)
    }

    return total
}

solve_part_two :: proc(input: string) -> int {
    barcode_builder := strings.builder_make()
    defer strings.builder_destroy(&barcode_builder)
    
    it := input
    for line in strings.split_lines_iterator(&it) {
        strings.write_string(&barcode_builder, line)
    }

    barcode := strings.to_string(barcode_builder)
    return find_smallest_instruction(barcode)
}

find_smallest_instruction :: proc(barcode: string) -> int {
    for size := 1; size <= len(barcode); size += 1 {
        instr := utf8.string_to_runes(barcode[0:size])
        valid := true
        for c, i in barcode {
            instr_i := i % len(instr)
            if instr[instr_i] == '?' {
                instr[instr_i] = c
                continue
            }
            if instr[instr_i] != c && c != '?' {
                valid = false
                break
            }
        }

        if valid {
            return size
        }
    }
    return -1
}