class Test<T> where T <: ToString {
    var value : T // T类型的成员变量value
    init(value : T) { // 构造函数
        this.value = value 
    }
    func printValue() { // 输出value值
        println("The value is " + value.toString())
    }
}

main() {
    let test = Test<Int64>(20)
    test.printValue()
}
