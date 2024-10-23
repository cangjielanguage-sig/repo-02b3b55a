func test() {
    let base = 10 // 局部变量base
    { value : Int64 => value + base } // test函数返回Lambda表达式
}

main() {
    // function为一个闭包，即捕获了base变量的Lambda表达式。
    let function = test()
    // 调用Lambda表达式，其中捕获的base变量为10，value实参为5，所以返回结果15
    let res = function(5)
    // 输出结果
    println("res: ${res}")
}
