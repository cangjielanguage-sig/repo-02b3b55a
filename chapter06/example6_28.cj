class Dog { // 狗Dog类
    // 狗吠函数
    func bark() {
        println("汪汪汪!")
    }
}

extend Dog { // 通过扩展为狗Dog类新增功能
    // 移动函数
    func move() {
        println("Dog Move!")
    }
}

main() {
    // 创建狗的实例
    let dog = Dog()
    dog.bark() // 狗吠
    dog.move() // 狗移动
}
