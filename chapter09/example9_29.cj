import std.format.*
main() {
    var value: Int64 = 0B10011010 ^ 0B11101001 // 按位异或运算
    println(value.format("08b")) // 输出二进制结果(显示8位结果)
}
