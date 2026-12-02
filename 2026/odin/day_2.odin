package year_2026

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strings"

day_2 :: proc() {
	context.allocator = context.temp_allocator
	day_2_puzzle_1("./day_2_input.txt")
	day_2_puzzle_2("./day_2_input.txt")
}

day_2_puzzle_1 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}
	input := strings.trim(string(data), "\r\n")

	pattern := "roygbv"

	current := 0
	result := 0
	for i in 0 ..< len(input) {
		current = (current + 1) % len(pattern)
		result += 1
		next_color := input[i]
		for pattern[current] != next_color {
			result += 1
			current = (current + 1) % len(pattern)
		}
	}
	fmt.printfln("result: %v", result)
}

Instruction :: struct {
	color: u8,
	count: int,
}

day_2_puzzle_2 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}

	pattern := "roygbv"
	instructions := [6]Instruction{}
	for i in 0 ..< len(data) - 1 {
		for _, j in pattern {
			if data[i] == pattern[j] {
				instructions[j].count += 1
				instructions[j].color = pattern[j]
			}
		}
	}

	fmt.printfln("%v", instructions)


	count_steps := proc(instructions: []Instruction) -> int {
		result := 0
		current := 0
		pattern := "roygbv"
		for i in 0 ..< len(instructions) {
			current = (current + 1) % len(pattern)
			result += 1
			for pattern[current] != instructions[i].color {
				result += 1
				current = (current + 1) % len(pattern)
			}
			result += 6 * (instructions[i].count - 1)
		}
		return result
	}

	result := 0

	{
		slice.sort_by_cmp(instructions[:], proc(a, b: Instruction) -> slice.Ordering {
			if a.color < b.color {
				return .Less
			}
			return .Greater
		})
		filtered_instructions := slice.filter(instructions[:], proc(i: Instruction) -> bool {
			return i.count > 0
		})

		for {
			i := len(filtered_instructions) - 2
			for i >= 0 && filtered_instructions[i].color >= filtered_instructions[i + 1].color {
				i -= 1
			}

			if i == -1 {
				break
			}

			j := len(filtered_instructions) - 1
			for filtered_instructions[j].color <= filtered_instructions[i].color {
				j -= 1
			}

			filtered_instructions[i], filtered_instructions[j] =
				filtered_instructions[j], filtered_instructions[i]
			slice.reverse(filtered_instructions[i + 1:])
			local_result := count_steps(filtered_instructions)
			result = max(result, local_result)
		}

	}

	fmt.printfln("result: %v", result)
}
