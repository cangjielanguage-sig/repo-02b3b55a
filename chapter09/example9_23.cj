
// 仓颉0.53.4版本不支持
import std.io.*

main() {
    var strStream = StringStream("枯眼望遥山隔水，往来曾见几心知")
    strStream.reverse() // 反转字符流
    println(strStream.toString())
    strStream.setCharAt(11, '远') // 替换字符
    println(strStream.toString())
    strStream.replace("讯音无雁寄回迟", 0, 7) // 替换字符串
    println(strStream.toString())
}
