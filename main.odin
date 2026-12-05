package main
import "core:fmt"
import "core:sort"
import "core:os"
import "core:strconv"
import "core:mem"
import "core:slice"
import util "utility"

Day1Part1Data :: struct {
	number:i64 ,
	count:u64
}

make_day1_part1_data :: proc(number: i64 ) -> Day1Part1Data{
	result :Day1Part1Data;
	result.number = number;
	result.count = 0;
	return result;
}

find_already_existant_data :: proc(data:[]Day1Part1Data,number:i64) -> (i64,bool){
	index : i64 = 0
	for i in data {
		if i.number == number{
			return index,true
		}
		index += 1;
	}
	

	return -1,false;
}

less_day1_part1_data :: proc(lhs,rhs :Day1Part1Data) -> bool{
	return lhs.count < rhs.count
}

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

	fmt.println("starting line_by_line");
	lines , err := util.line_by_line("advent_of_code_day_1_1.txt");
	fmt.println("ending line_by_line");
	defer delete(lines)
	problem_data :[dynamic] Day1Part1Data
	defer delete(problem_data)
	reserve(&problem_data,32);

	for l in lines{
		n,_ := strconv.parse_i64(l);
		index,was_found:= find_already_existant_data(problem_data[:],n);
		if !was_found{
			append(&problem_data, make_day1_part1_data(n))
		}
		else{
			problem_data[index].count += 1;
		}
	}

	fmt.println("")
	slice.reverse_sort_by(problem_data[:],less_day1_part1_data)
	fmt.println("The answer is ")

	answer : i64 = 1;
	for i := 0; i < 3; i += 1{
		answer *= problem_data[i].number
	}

	fmt.println(answer)

}
