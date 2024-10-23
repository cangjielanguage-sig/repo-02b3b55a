import std.console.*

main() {
    print("请输入字符串：")
    let oStr = Console.stdIn.readln() // 用户可以输入一行字符串
    let str = oStr.getOrThrow() // 获取字符串本身
    print("输入的字符串为：" + str) 
}
