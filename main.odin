package main
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:mem"
import "core:slice"
import "core:strings"
import util "utility"
import pd "problem_data"

main :: proc(){

		when ODIN_DEBUG {
		track: mem.Tracking_Allocator
		mem.tracking_allocator_init(&track, context.allocator)
		context.allocator = mem.tracking_allocator(&track)

		defer {
			if len(track.allocation_map) > 0 {
				fmt.eprintf("=== %v allocations not freed: ===\n", len(track.allocation_map))
				for _, entry in track.allocation_map {
					fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
				}
			}
			mem.tracking_allocator_destroy(&track)
		}
	}
	day3_part1_solution()
}


day1_part1_solution :: proc(){
	fmt.println("starting line_by_line");
	lines , err := util.line_by_line("advent_of_code_day_1_1.txt");
	fmt.println("ending line_by_line");
	defer delete(lines)
	problem_data :[dynamic] pd.Day1Part1Data
	defer delete(problem_data)
	tmp_i64 : i64 = 0;
	for l in lines{
		n,ok := strconv.parse_i64(l );
		if !ok { 
			fmt.eprintln("ERROR: could not parse the i64");
			fmt.eprintf("VALUE THAT COULD NOT BE PARSED %v\n",l);;
			continue; 
		}
		index,was_found:= pd.find_already_existant_data(problem_data[:],n);
		if !was_found{
			append(&problem_data, pd.make_day1_part1_data(n))
		}
		else{
			problem_data[index].count += 1;
		}
	}

	fmt.println("");
	slice.reverse_sort_by(problem_data[:],pd.less_day1_part1_data);

	fmt.println("ENDING");
	answer : i64 = 1;
	for i := 0; i < 3; i += 1{
		answer *= problem_data[i].number
	}

	fmt.println(answer)

}


day2_part1_solution :: proc(){
	day2_part1_data := #load("advent_of_code_day_2_1.txt",string)
	day2_part1_test1 := #load("tests/advent_of_code_day_2_test_1.txt",string)
	day2_part1_test2 := #load("tests/advent_of_code_day_2_test_2.txt",string)
	day2_part1_test3 := #load("tests/advent_of_code_day_2_test_3.txt",string)

	data_in_use:string 

	data_in_use = day2_part1_test1;


	starting_color : pd.Color = pd.Color.RED;
	current_color : pd.Color = starting_color;
	step_count : int = 0;
	iteration_count : int = 0;
	for command in data_in_use{
		next_color : pd.Color = pd.Color.RED
		switch command{
			case 'r': next_color = .RED;
			case 'o': next_color = .ORANGE;
			case 'y': next_color = .YELLOW;
			case 'g': next_color = .GREEN;
			case 'b': next_color = .BLUE; 
			case 'v': next_color = .VIOLET;
			case : fmt.eprintfln("ERROR: UNHANDLED CASE [%v]",command);
		}

		temp_debug :=  pd.how_many_step_until_next_color(current_color,next_color);
		step_count +=temp_debug;
		fmt.println("")
		fmt.println("Tick data")
		fmt.printfln("Step for this tick %v",temp_debug);
		fmt.printfln("Step count total %v",step_count);
		fmt.printfln("Current color %v",current_color);
		fmt.printfln("next color %v",next_color);
		current_color = next_color;
		iteration_count +=1;
	}

	fmt.println("Iteration Count")
	fmt.println(iteration_count)
	fmt.println("")
	fmt.println("Data that was used ")
	fmt.println(data_in_use)
	fmt.println("====Result====")
	fmt.println(step_count)


}



day3_part1_solution :: proc(){
	raw_data := pd.TEST_CASE_0

	internal_data_representation : [dynamic]u8
	defer delete(internal_data_representation);
	reserve(&internal_data_representation, len(raw_data));
	grid_size_x := 0;
	grid_size_y := 0;
	outer: for line in strings.split_lines_iterator(&raw_data){
		if grid_size_y < 1 {
			grid_size_x = len(line)
		}
		else {
			if grid_size_x != len(line) {fmt.eprintln("ERR: DATA ERROR")}
		}
		process_line: for character in line{
			if character == '.' {append(&internal_data_representation, cast(u8)pd.GridNodeType.empty );}
			if character == '#' {append(&internal_data_representation, cast(u8)pd.GridNodeType.tree);}
		}

		grid_size_y +=1;
	}
	result := find_squares(grid_size_x, grid_size_y, internal_data_representation[:]);
}

find_squares :: proc(grid_size_x:int , grid_size_y:int,data : []u8) -> int {
	result :int = 0;
	data_len := len(data);
	og_grid_size_x := grid_size_x;
	grid_size_x := grid_size_x;
	grid_size_y := grid_size_y;
	outer: for i:=0; i < data_len; i +=1{
		if data[i] == cast(u8) pd.GridNodeType.tree{
			find_square: for try_at_size := grid_size_x; try_at_size >= 1; try_at_size -= 1{
				if can_make_square_of_size(grid_size_x, grid_size_y, try_at_size, i){
					result += 1;
				}
			}
		}


		grid_size_x  -= 1;
		if grid_size_x < 1{
			grid_size_x = og_grid_size_x;
			grid_size_y -= 1;
		}
	}

	return result;
}

can_make_square_of_size :: proc(grid_size_x:int, grid_size_y:int,size_of_sqaure:int,start_index:int) -> bool{
	result :bool = false;
	return result;
}




