import std.format.*
main() {
    var intValue : Int64 = 54321 // 整型
    println(intValue.format("20b"))   // 输出二进制，不带进制标识
    println(intValue.format("#20b"))  // 输出二进制，带进制标识
    println(intValue.format("20o"))  // 输出八进制，不带进制标识
    println(intValue.format("#20o"))  // 输出八进制，带进制标识
    println(intValue.format("20"))  // 输出十进制，不带进制标识
    println(intValue.format("20x"))  // 输出十六进制，不带进制标识
    println(intValue.format("#20x"))  // 输出十六进制，带进制标识
    println(intValue.format("20X"))   // 输出十六进制，不带进制标识（且字母大写）
    println(intValue.format("#20X"))   // 输出十六进制，带进制标识（且字母大写）
}
