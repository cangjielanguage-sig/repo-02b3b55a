main() {
    var res = compute(2,1) // 传递参数a为2，参数b为1
    print("相加结果:${res[0]}\n")
    print("相减结果:${res[1]}\n")
}

// 计算参数a和参数b相加和相减的结果
func compute(a : Int64, b : Int64) : (Int64, Int64) {
    var sum = a + b // 相加结果
    var subtraction = a - b // 相减结果
    return (sum, subtraction) // 将相加和相减结果组合为元组并返回
}
