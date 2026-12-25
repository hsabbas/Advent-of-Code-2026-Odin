package main

import "core:strconv"
import "core:fmt"

INPUT :: #load("input.txt", string)
EXAMPLE :: "[9] [*9] [/2] [1->9] [oct] [bksp]"

main :: proc() {
    fmt.println(solve_part_one(INPUT))
    fmt.println(solve_part_two(INPUT))
}

solve_part_one :: proc(input: string) -> int {
    buttons: [dynamic]button
    for i := 0; i < len(input); i += 1 {
        if input[i] == '[' {
            i += 1
            start := i
            for input[i] != ']' {
                i += 1
            }
            end := i
            append(&buttons, create_button(input[start:end]))
        }
    }

    possible_values := make(map[int]bool)
    defer delete(possible_values)

    for i := 0; i < len(buttons); i += 1 {
        num1 := buttons[i].press(0, buttons[i].num1, buttons[i].num2)
        for j := 0; j < len(buttons); j += 1 {
            num2 := buttons[j].press(num1, buttons[j].num1, buttons[j].num2)
            for k := 0; k < len(buttons); k += 1 {
                final_num := buttons[k].press(num2, buttons[k].num1, buttons[k].num2)
                possible_values[final_num] = true
            }
        }
    }

    sum := 0
    for key in possible_values {
        sum += key
    }

    return sum
}

solve_part_two :: proc(input: string) -> int {
    buttons: [dynamic]button
    for i := 0; i < len(input); i += 1 {
        if input[i] == '[' {
            i += 1
            start := i
            for input[i] != ']' {
                i += 1
            }
            end := i
            append(&buttons, create_button(input[start:end]))
        }
    }

    possible_values := make(map[int]bool)
    defer delete(possible_values)

    press_all_buttons(&possible_values, 0, buttons)

    sum := 0
    for key in possible_values {
        sum += key
    }

    return sum
}

press_all_buttons :: proc(possible_values: ^map[int]bool, screen_num: int, buttons: [dynamic]button) {
    if ok := screen_num in possible_values; ok || screen_num > 9999 {
        return
    }

    possible_values[screen_num] = true
    for btn in buttons {
        press_all_buttons(possible_values, btn.press(screen_num, btn.num1, btn.num2), buttons)
    }
}

create_button :: proc(button_str: string) -> button {
    if len(button_str) == 1 {
        num1, ok := strconv.parse_int(button_str)
        return button{
            num1,
            0,
            press_number
        }
    }
    switch button_str[0] {
        case '*':
            num1, ok := strconv.parse_int(button_str[1:])
            return button{
                num1,
                0,
                press_multiply,
            }
        case '/':
            num1, ok := strconv.parse_int(button_str[1:])
            return button{
                num1,
                0,
                press_divide,
            }
        case '0'..='9':
            num1, ok := strconv.parse_int(button_str[0:1])
            num2, ok2 := strconv.parse_int(button_str[3:])
            return button{
                num1,
                num2,
                press_replace
            }
        case 'o':
            return button{
                0,
                0,
                press_octal
            }
        case:
            return button{
                0,
                0,
                press_bksp
            }
    }
}