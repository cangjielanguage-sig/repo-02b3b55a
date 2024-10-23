
// 仓颉0.53.4版本不支持
import std.io.*

main() {
    var strStream = StringStream("仓颉语言是一静态编程语言。")
    // 删除某个字符
    strStream.deleteCharAt(5)
    println(strStream.toString())
    // 插入字符数组
    strStream.delete(6, 2)
    println(strStream.toString())
}
