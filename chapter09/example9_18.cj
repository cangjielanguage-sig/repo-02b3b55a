
// 仓颉0.53.4版本不支持
import std.io.*
main() {
    let strStream = StringStream("abcdefg") // 创建StringStream对象
    println("转换为字符串:" + strStream.toString())
    println("从下标2位置转换字符串:" + strStream.subString(2))
    println("从下标2到下标4位置转换为字符串:" + strStream.subString(2, 4))
    let arr = strStream.getChars()
    println("转换为字符数组:" + arr.toString())
}
