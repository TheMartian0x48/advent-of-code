package year_2026

import "core:fmt"
import "core:os"
import "core:strings"


day_3 :: proc() {
	context.allocator = context.temp_allocator
	day_3_puzzle_1("./day_3_input.txt")
	day_3_puzzle_2("./day_3_input.txt")
}

day_3_puzzle_1 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}
	input := string(data)
	grid := [dynamic]string{}
	for line in strings.split_lines_iterator(&input) {
		append(&grid, line)
	}

	rows := len(grid)
	cols := len(grid[0])

	result := 0

	max_square_size := min(rows, cols)
	corner := [3]struct {
		r, c: int,
	}{}
	for r in 0 ..< rows {
		for c in 0 ..< cols {
			if grid[r][c] != '#' {
				continue
			}

			for s in 1 ..< max_square_size {
				is_square := true
				corner[0] = {r, c + s}
				corner[1] = {r + s, c + s}
				corner[2] = {r + s, c}
				for i in 0 ..< 3 {
					is_square =
						is_square &&
						corner[i].r < rows &&
						corner[i].r >= 0 &&
						corner[i].c < cols &&
						corner[i].c >= 0 &&
						grid[corner[i].r][corner[i].c] == '#'
				}
				if is_square {
					result += 1
				}
			}
		}
	}

	fmt.printfln("result: %v", result)
}


day_3_puzzle_2 :: proc(input_file: string) {
	data, err := os.read_entire_file(input_file, context.temp_allocator)
	if err != nil {
		panic("error while reading file")
	}
	input := string(data)
	grid := [dynamic]string{}
	for line in strings.split_lines_iterator(&input) {
		append(&grid, line)
	}

	rows := len(grid)
	cols := len(grid[0])

	result := 0

	max_square_size := min(rows, cols)
	corner := [3]struct {
		r, c: int,
	}{}
	for r in 0 ..< rows {
		for c in 0 ..< cols {
			if grid[r][c] != '#' {
				continue
			}
			for size in 1 ..< max_square_size {
				// clockwise rotation: trick is to cal corner from previous corner, dx + dy = size
				rotation := 0
				for {
					if rotation >= size {
						break
					}
					corner[0] = {r + rotation, c + (size - rotation)}
					corner[1] = {corner[0].r + (size - rotation), corner[0].c - rotation}
					corner[2] = {corner[1].r - rotation, corner[1].c - (size - rotation)}
					is_square := true
					for i in 0 ..< 3 {
						is_square =
							is_square &&
							corner[i].r < rows &&
							corner[i].r >= 0 &&
							corner[i].c < cols &&
							corner[i].c >= 0 &&
							grid[corner[i].r][corner[i].c] == '#'
					}
					if is_square {
						result += 1
					}
					rotation += 1
				}
			}
		}
	}

	fmt.printfln("result: %v", result)
}
