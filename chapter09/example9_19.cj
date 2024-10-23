
// 仓颉0.53.4版本不支持
import std.io.*

main() {
    // 创建长度为0的字符流
    let strStream = StringStream("")

    // 追加字符
    strStream.appends('a')
    // 追加字符数组
    strStream.appends(Array<Char>(['b', 'c']))
    // 追加字符数组（指定位置和长度）
    let arr = "11defghijk222".toCharArray();
    strStream.appends(arr, 2, 8) // 追加字符从下标为2的字符开始，到第8个字符
    // 追加字符串
    strStream.appends("lm")
    // 追加字符流
    strStream.appends(StringStream("nopq"))
    // 输出结果
    println(strStream.toString())
}
