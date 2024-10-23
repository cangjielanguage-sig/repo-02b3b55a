// 定义test函数，函数类型:(Float32) -> Unit
func test(value : Float32)  {
    println("${value}")
}

// 将(Float32) -> Unit)函数类型作为process函数的形参类型
func process(function : (Float32) -> Unit) {
    // 通过function形参调用函数
    function(3.0)
}

main() {
    // 将test函数作为实参传递给process函数
    process(test)
}
