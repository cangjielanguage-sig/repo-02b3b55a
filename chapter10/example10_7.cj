func test1() {
    func test2() {
        func test3() {
            func test4() {
                println("嵌套函数!")
            }
            test4()
        }
        test3()
    }
    test2()
}

main() {
    test1()
}
