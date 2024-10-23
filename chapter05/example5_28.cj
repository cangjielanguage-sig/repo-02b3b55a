import std.format.*
main() {
    var intValue : Int64 = 54321 // 整型
    println(intValue.format("20"))  // 右对齐，正数无+号，用空格补齐空位
    println(intValue.format("-20"))  // 左对齐，正数无+号，用空格补齐空位
    println(intValue.format("+20"))  // 右对齐，正数有+号，用空格补齐空位
    println(intValue.format("020"))  // 右对齐，正数无+号，用0补齐空位
}
