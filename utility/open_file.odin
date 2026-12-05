package utility

import "core:os"
import "core:strings"

/** caller must call delete on the resulting string*/
@(require_results)
util_read_entire_file :: proc(file_path: string) -> (string, os.Error){
    data, err := os.read_entire_file(file_path, context.allocator);
    if err != nil{
        return "" , err 
    }
    result :string = string(data);
    return result,nil 
}

/** caller must call delete on the resulting [dynamic]string*/
@(require_results)
line_by_line :: proc(file_path: string) -> ([dynamic]string , os.Error) {
   data,err := util_read_entire_file(file_path);

   result : [dynamic]string;
   if err != nil{
    return result,err
   }
  defer delete(data);

   for line in strings.split_lines_iterator(&data) {
        append(&result,line);
   }

   return result,err;
}