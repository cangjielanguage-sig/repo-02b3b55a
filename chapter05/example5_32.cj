import std.format.*
main() {
    var fltValue : Float64 = 20.2 // 浮点型
    println(fltValue.format("20"))  // 右对齐，正数无+号，用空格补齐空位
    println(fltValue.format("-20"))  // 左对齐，正数无+号，用空格补齐空位
    println(fltValue.format("+20"))  // 右对齐，正数有+号，用空格补齐空位
    println(fltValue.format("020"))  // 右对齐，正数无+号，用0补齐空位
}
