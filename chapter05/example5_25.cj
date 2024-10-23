import std.unicode.*
main() {
    var str1 : String = " \u{2006}" //  str1包含一个空格和1个0x2006 Unicode空白字符
    println("str1 is empty ? ${str1.isEmpty()}")
    println("str1 is ASCII blank ? ${str1.isAsciiBlank()}")
    println("str1 is blank ? ${str1.isBlank()}")
    var str2 : String = " " //  str2仅包含一个空格（ASCII 空白字符）
    println("str2 is empty ? ${str2.isEmpty()}")
    println("str2 is ASCII blank ? ${str2.isAsciiBlank()}")
    println("str2 is blank ? ${str2.isBlank()}")
    var str3 : String = "" // str3为空字符串
    println("str3 is empty ? ${str3.isEmpty()}")
    println("str3 is ASCII blank ? ${str3.isAsciiBlank()}")
    println("str3 is blank ? ${str3.isBlank()}")
}
