
// 仓颉0.53.4版本不支持
import std.io.*

main() {
    var strStream = StringStream("仓颉编程语言。")
    // 插入字符
    strStream.insert(2, '是')
    println(strStream.toString())
    // 插入字符数组
    strStream.insert(3, Array<Char>(['一', '门']))
    println(strStream.toString())
    // 插入字符串
    strStream.insert(5, "静态")
    println(strStream.toString())
}
