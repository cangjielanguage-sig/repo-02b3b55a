extend Int64 {
    // 加法函数
    func add(value : Int64) {
        this + value
    }

    // 减法函数
    func subtract(value : Int64) {
        this - value
    }

    // 乘法函数
    func multiply(value : Int64) {
        this * value
    }

    // 除法函数
    func divide(value : Int64) {
        this / value
    }
}

main() {
    // 计算 (4 * 2 + 6) / 2
    let res = 4.multiply(2).add(6).divide(2)
    println("计算结果 : ${res}")
}
