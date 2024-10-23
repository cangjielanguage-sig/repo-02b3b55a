// 组合两个柯里化函数
func composition<T1, T2, T3>(f: (T1)->T2, g: (T2)->T3): (T1)->T3 {
    return {x: T1 => g(f(x))}
}

// value值加1
func increasement(value : Int64) : Int64 {
    value + 1
}

// value的绝对值
func abs(value : Int64) : Int64 {
    if (value < 0) { -value } else {value}
}

// 通过composition函数将abs和increasement 函数组合为新的函数
func absAndIncreasement(value: Int64) {
    return composition<Int64, Int64, Int64>(abs, increasement)(value)
}
main() {
    // 计算 | -3 | + 1
    let res = absAndIncreasement(-3)
    println("运算结果 : ${res}")
}
