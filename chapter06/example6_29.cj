extend Int64 {
    // 平方函数
    func square() {
        this * this
    }
}

main() {
    let value : Int64 = 8 // Int64整型变量value值为8
    let sq = value.square() // 计算value的平方并赋值给sq变量。
    println("value的平方 : ${sq}")
}
