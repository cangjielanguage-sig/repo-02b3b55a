// test函数不执行任何操作，且不指定返回值
func test() {
}

main() {
    var res = test() // 获取test函数的返回值
    if (res == ()) { // 判断res变量是否为()
        println("test函数的返回值为()")
    }
}
