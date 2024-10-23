struct Test<T> {
    var value : T // T类型的成员变量value
    init(value : T) { // 构造函数
        this.value = value 
    }
    func getValue() : T { // 返回T类型的value值
        return value
    }
}

main() {
    let test = Test<Int64>(20)
    println("the value is ${test.getValue()}")
}
