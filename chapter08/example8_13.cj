import std.collection.*

main() {
    // 定义字符串str
    var str = "今日到账人民币1,000,000,000元."
    let strarr = str.toRuneArray() // 将字符串转为数组
    var strbuf = ArrayList<Rune>(strarr) // 将数组转为缓冲区
    strbuf.removeIf({ chr => chr == r','}) // 删除所有的逗号字符
    str = String(strbuf) // 将缓冲区转换为String类型
    println(str) // 输出修改后的字符串结果
}
