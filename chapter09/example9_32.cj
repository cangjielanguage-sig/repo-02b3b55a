import std.format.*
main() {
    var value: UInt8 = 0B10011010 >> 2 // 右移2位
    println(value.format("08b")) // 输出二进制结果(显示8位结果)
}
