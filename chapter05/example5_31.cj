import std.format.*
main() {
    var fltValue : Float64 = 20.4 // 浮点型
    println(fltValue.format("8.3")) // 最小字符串长度为8，小数保留位数为3
}
