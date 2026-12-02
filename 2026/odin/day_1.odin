package year_2026

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

day_1 :: proc() {
	context.allocator = context.temp_allocator
	day_puzzle_1("./day_1_input.txt")
	day_puzzle_2("./day_1_input.txt")
}

day_puzzle_1 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}
	str := string(data)

	ids := [10000]int{}

	for line in strings.split_lines_iterator(&str) {
		line := line
		v, ok := strconv.parse_int(line, 10)
		if !ok {
			panic("error while parsing int")
		}
		ids[v] += 1
	}

	Frequency :: struct {
		count, id: int,
	}

	freq := [10000]Frequency{}
	for count, i in ids {
		freq[i] = {count, i}
	}

	slice.sort_by_cmp(freq[:], proc(a, b: Frequency) -> slice.Ordering {
		if a.count < b.count {
			return .Less
		} else if a.count == b.count {
			return .Equal
		}
		return .Greater
	})


	result := freq[9999].id * freq[9998].id * freq[9997].id
	fmt.printfln("%v", result)
}


day_puzzle_2 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}
	str := string(data)

	ids := [10000]int{}

	for line in strings.split_lines_iterator(&str) {
		line := line
		v, ok := strconv.parse_int(line, 10)
		if !ok {
			panic("error while parsing int")
		}
		ids[v] += 1
	}

	Frequency :: struct {
		count, id: int,
	}

	freq := [10000]Frequency{}
	for count, i in ids {
		freq[i] = {count, i}
	}

	slice.sort_by_cmp(freq[:], proc(a, b: Frequency) -> slice.Ordering {
		if a.count < b.count {
			return .Less
		} else if a.count == b.count {
			return .Equal
		}
		return .Greater
	})


	result := 1
	count := 0

	for f in freq {
		if f.count == 0 {
			continue
		}
		result *= f.id
		count += 1
		if count == 3 {
			break
		}
	}
	fmt.printfln("%v", result)
}
