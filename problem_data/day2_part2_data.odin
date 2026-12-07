package problem_data

// note : these colors are set up in the order ROYGBV
Color :: enum
{
    ERROR = -1337,
    RED = 0,
    ORANGE = 1,
    YELLOW = 2,
    GREEN = 3,
    BLUE = 4,
    VIOLET = 5,
}


COLOR_TO_RUNE :: #sparse[Color]rune{
    .ERROR = ' ',
    .RED = 'r',
    .ORANGE = 'o',
    .YELLOW = 'y',
    .GREEN = 'g',
    .BLUE = 'b',
    .VIOLET = 'v'
}

rune_to_color :: proc(input : rune) -> Color{
    result: Color = .ERROR;

    return result;
}

how_many_step_until_next_color :: proc(current_color, next_color :Color ) -> int{
    if current_color == next_color { return 6;}
    result : int = 0;

    if current_color > next_color{
        result = (cast(int)Color.VIOLET - cast(int)current_color ) + cast(int) next_color + 1;
        return result;
    }

    biggest_color := max(current_color, next_color);
    smallest_color := min(current_color, next_color);

    result = cast(int)biggest_color - cast(int)smallest_color;

    return result;
}
