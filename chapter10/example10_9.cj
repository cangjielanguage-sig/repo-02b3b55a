// value值加1
func increasement(value : Int64) : Int64 {
    value + 1
}

// value的绝对值
func abs(value : Int64) : Int64 {
    if (value < 0) { -value } else {value}
}

// value的平方
func power(value : Int64) {
    value * value
}

main() {
    // 计算 (|-2| + 1) ^ 2
    let res = power(increasement(abs(-2)))
    println("运算结果 : ${res}")
}
