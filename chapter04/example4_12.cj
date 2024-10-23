// 除法函数，计算a/b。当被除数为0.0时，无值
func divide(a : Float64, b : Float64) : Option<Float64> {
    if (b == 0.0) {
        return None
    }
    return Some(a / b)
}

main() {
    var value = divide(32.0, 0.0) // 32 除以 0
    match (value) {
        case Some(v) => 
            print("${v}\n") // 有值，打印出具体的值
        case None => 
            print("无值\n") // 无值
    }
}
