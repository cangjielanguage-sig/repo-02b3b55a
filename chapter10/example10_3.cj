// 定义test函数，函数类型:(Float32) -> Unit
func test(value : Float32)  {
    println("${value}")
}

// 将(Float32) -> Unit)函数类型作为返回值类型
func getTestFunction() : (Float32) -> Unit{
    return test
}

main() {
    // 通过function变量调用函数
    let function = getTestFunction()
    function(5.0)
}
