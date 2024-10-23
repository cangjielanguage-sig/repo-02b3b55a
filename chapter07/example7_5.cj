struct Test {

    private var foo1 = 100 // 内部可见成员变量
    private static var foo2 = 200 // 内部可见静态成员变量
    public var foo3 = 300 // 外部可见成员变量
    public static var foo4 = 400 // 外部可见静态成员变量

    // 内部可见成员函数
    private func test1() {
        println("This is a private func!")
    }

    // 内部可见静态成员函数
    private static func test2() {
        println("This is a private static func!")
    }

    // 外部可见成员函数
    public func test3() {
        test1() // 调用内部可见成员函数
        println("foo1 : ${foo1}") // 访问内部可见成员变量
        println("This is a public func!")
    }

    // 外部可见静态成员函数
    public static func test4() {
        test2() // 调用内部可见静态成员函数
        println("foo2 : ${foo2}") // 访问内部可见静态成员变量
        println("This is a public static func!")
    }
}

main() {
    var test = Test() 
    println("foo3 : ${test.foo3}") // 访问外部可见成员变量
    println("foo4 : ${Test.foo4}") // 访问外部可见静态成员变量
    test.test3() // 调用外部可见成员函数
    Test.test4() // 调用外部可见静态成员函数
}
