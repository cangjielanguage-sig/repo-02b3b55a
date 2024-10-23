func add(v1 : Int64) {
    return { v2 : Int64 => v1 + v2 }
}

main() {
    // 计算 3 + 6
    let res = add(3)(6)
    println("3 + 6运算结果 : ${res}")
}
