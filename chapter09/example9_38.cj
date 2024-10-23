// 仓颉0.53.4版本不支持
import std.io.*
main() {
    let oStr = Console.readAll() // 读取所有文本数据
    let str = oStr.getOrThrow() // 解构出文本的字符串
    print(str)
}
