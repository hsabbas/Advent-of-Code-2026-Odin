package main

import "core:testing"

button :: struct{
    num1, num2: int,
    press: proc(screen_num, button_num1, button_num2: int) -> int,
}

press_number :: proc(screen_num, button_num1, button_num2: int) -> int {
    if screen_num == 0 {
        return button_num1
    }
    return screen_num * 10 + button_num1
}

press_multiply :: proc(screen_num, button_num1, button_num2: int) -> int {
    return screen_num * button_num1
}

press_divide :: proc(screen_num, button_num1, button_num2: int) -> int {
    return screen_num / button_num1
}

press_replace :: proc(screen_num, button_num1, button_num2: int) -> int {
    if screen_num < 10 {
        if screen_num == button_num1 {
            return button_num2
        }
        return screen_num
    }
    
    curr_digit := 1
    for screen_num / curr_digit > 0 {
        curr_digit *= 10
    }
    curr_digit /= 10

    num := screen_num
    result := 0
    for curr_digit > 1 {
        digit := num / curr_digit
        if digit == button_num1 {
            result += button_num2 * curr_digit
        } else {
            result += digit * curr_digit
        }
        num %= curr_digit
        curr_digit /= 10
    }

    if num == button_num1 {
        result += button_num2
    } else {
        result += num
    }

    return result
}

press_octal :: proc(screen_num, button_num1, button_num2: int) -> int {
    if screen_num < 8 {
        return screen_num
    }

    num := screen_num
    div := 8
    for num / div > 0 {
        div *= 8
    }
    div /= 8

    result := (num / div)
    num %= div
    result *= 10
    div /= 8
    for div >= 8 {
        result += (num / div)
        num %= div
        result *= 10
        div /= 8
    }
    result += num % 8
    
    return result
}

press_bksp :: proc(screen_num, button_num1, button_num2: int) -> int {
    return screen_num / 10
}

@(test)
press_replace_test :: proc(t: ^testing.T) {
    testing.expect_value(t, press_replace(101, 1, 8), 808)
    testing.expect_value(t, press_replace(0, 0, 8), 8)
}

@(test)
press_octal_test :: proc(t: ^testing.T) {
    testing.expect_value(t, press_octal(123, 0, 0), 173)
    testing.expect_value(t, press_octal(173, 0, 0), 255)
    testing.expect_value(t, press_octal(6, 0, 0), 6)
}

@(test)
press_bksp_test :: proc(t: ^testing.T) {
    testing.expect_value(t, press_bksp(26, 0, 0), 2)
    testing.expect_value(t, press_bksp(5, 0, 0), 0)
    testing.expect_value(t, press_bksp(0, 0, 0), 0)
}