import std.unicode.*
main() {
    var str = "China is the BEST in the world. 德语字母:äö 希腊字母:αβγ"
    println(str.toLower())  // 转小写
    println(str.toAsciiLower())  // 转小写（仅ASCII）
    println(str.toUpper())  // 转大写
    println(str.toAsciiUpper())  // 转大写（仅ASCII）
    println(str.toAsciiTitle()) // 转标题格式（仅ASCII）
}
