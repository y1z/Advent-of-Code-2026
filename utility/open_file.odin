package utility

import "core:fmt"
import "core:os"
import "core:strings"

/** caller must call delete on the resulting string*/
@(require_results)
util_read_entire_file :: proc(file_path: string) -> (string, os.Error){
    data, err := os.read_entire_file(file_path, context.allocator);
    fmt.println("after read_entire_file");
    if err != nil{
        fmt.println("ERROR:");
        fmt.printfln("[%v]",err);
        return "" , err 
    }

    fmt.println("no error");
    result :string = string(data);
    return result,nil 
}

/** caller must call delete on the resulting [dynamic]string*/
@(require_results)
line_by_line :: proc(file_path: string) -> ([dynamic]string , os.Error) {

   result : [dynamic]string;
    init_data, err := os.read_entire_file(file_path, context.allocator);
    defer delete(init_data);
    fmt.println("after read_entire_file");
    if err != nil{
        fmt.println("ERROR:");
        fmt.printfln("[%v]",err);
        return result , err 
    }

   if err != nil{
    fmt.println("ERROR:");
    fmt.printfln("[%v]",err);
    return result,err;
   }

   string_it := string(init_data);

   for line in strings.split_lines_iterator(&string_it) {
        append(&result,line);
   }

   return result,err;
}