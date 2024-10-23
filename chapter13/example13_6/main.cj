

// 传入并调用callback类型的函数
foreign func setCallback(cb: CFunc<(Int32)->Unit>) : Unit

// 通过宏@c创建CFunc类型的函数
@c
func test(value: Int32): Unit {
    println("Test : The value is ${value}.")
}

main() {
    // 将test函数传入到C语言环境中
    unsafe { setCallback(test) }
    // 将Lambda表达式传入到C语言环境中
    let function: CFunc<(Int32)->Unit> = { 
        value => 
            println("Lambda : The value is ${value}.") 
    }
    unsafe { setCallback(function) }
}
