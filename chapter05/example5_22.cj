main() {
    var str = "dongyu" 
    // 字符串长度为20,原字符串靠左，右侧使用空格填充。
    println(str.padLeft(20)) 
    // 字符串长度为20,原字符串靠右，左侧使用空格填充。
    println(str.padRight(20)) 
    // 字符串长度为20,原字符串靠左，右侧使用✬填充。
    println(str.padLeft(20, padding : '✬')) 
    // 字符串长度为20,原字符串靠右，左侧使用✬填充。
    println(str.padRight(20, padding : '✬')) 
}
