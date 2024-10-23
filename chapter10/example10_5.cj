// 将(Float32) -> Unit)函数类型作为形参类型
func test(f : (Float32) -> Unit) {
    f(5.0)
}

main() {
    // 由于test函数形参定义了函数的类型
    // 所以Lambda表达式中的value无需声明类型
    test({ value => println("${value}")})
}
