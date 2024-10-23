import std.unicode.*
main() {
    var str = "  dongyu1009 " // 左侧2个空格，右侧1个空格
    println(str.trim())  // 输出结果为"dongyu1009"
    println(str.trimAscii())  // 输出结果为"dongyu1009"
    println(str.trimLeft())  // 输出结果为"dongyu1009 "
    println(str.trimAsciiLeft())  // 输出结果为"dongyu1009 "
    println(str.trimRight()) // 输出结果为"  dongyu1009"
    println(str.trimAsciiRight()) // 输出结果为"  dongyu1009"
    println(str.trim().trimLeft("dong")) // 输出结果为"yu1009"
    println(str.trim().trimRight("1009")) // 输出结果为"dongyu"
}
