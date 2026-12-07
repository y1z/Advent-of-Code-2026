package problem_data

Day1Part1Data :: struct {
	number:i64 ,
	count:u64
}

make_day1_part1_data :: proc(number: i64 ) -> Day1Part1Data{
	result :Day1Part1Data;
	result.number = number;
	result.count = 1;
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