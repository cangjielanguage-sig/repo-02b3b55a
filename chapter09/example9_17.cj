
// 仓颉0.53.4版本不支持
import std.io.*
main() {
    let strStream = StringStream("abcd") // 创建StringStream对象
    let length = strStream.length() // 获取长度
    var capacity = strStream.capacity() // 获取储备容量
    println("strStream长度:${length},储备容量:${capacity}")

    strStream.ensureCapacity(100) // 设置最小储备容量为100
    capacity = strStream.capacity() // 获取储 备容量
    println("strStream储备容量:${capacity}")
}
