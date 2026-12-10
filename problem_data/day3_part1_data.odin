package problem_data

TEST_CASE_0 :string :   "#...#\n" +
                        ".....\n" +
                        ".....\n" +
                        ".....\n" +
                        "#...#"

TEST_CASE_1 :string :   ".#..#\n" +
                        ".....\n" +
                        ".....\n" +
                        ".#..#\n" +
                        "....."

 TEST_CASE_2 :string :  ".....\n" +
                        ".....\n" +
                        ".##..\n" + 
                        ".##..\n" +
                        "....."

TEST_CASE_3 :string : 
"#.###\n" +
".##.#\n" +
"##.##\n" +
".#.#.\n" +
".##.#" 


/*These ones have 2 squares*/
TEST_CASE_4 :string : 
"#..#\n" +
".##.\n" +
".##.\n" +
"#..#" 


TEST_CASE_5 :string : 
"#...#\n" +
".....\n" +
"..#.#\n" +
".....\n" +
"#.#.#" 


TEST_CASE_6 :string : 
"#...#..\n" +
".......\n" +
"..#...#\n" +
".......\n" +
"#...#..\n" +
".......\n" +
"..#...#" 


TEST_CASE_7 :string : 
".##..\n" +
".##.#\n" +
".....\n" +
"#.##.\n" +
"..##." 

/*This one contains 5 squares*/
TEST_CASE_8 :string : 
"#.#.#\n" +
".....\n" +
"#.#.#\n" +
".....\n" +
"#.#.#" 

/*This one contains 30 squares*/
TEST_CASE_9 :string : 
"#####\n" +
"#####\n" +
"#####\n" +
"#####\n" +
"#####" 

ANSWERS_FOR_TEST_CASES :: [?]int {
    1,1,1,1,
    2,2,2,2,
    5,30,
}


GridNodeType :: enum u8 {
    empty = 0,
    tree = 1,
}