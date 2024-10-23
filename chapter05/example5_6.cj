main() {
    var str1 : String = #"\r\n\u{0101}"# // 原始字符串
    print(str1)
    var str2 : String = #"
换行符：\n 
空字符：\0
"# // 多行原始字符串，注意不要随意缩进
    print(str2)
}
