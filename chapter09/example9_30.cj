import std.format.*
main() {
    var value: UInt8 = !0B10011010 // 按位取反运算
    println(value.format("08b")) // 输出二进制结果(显示8位结果)
}
