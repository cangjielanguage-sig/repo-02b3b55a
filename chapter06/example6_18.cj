// 父类：动物Animal类
open class Animal {
    // 3个不同可见修饰符修饰的变量
    public let a = 1001
    protected let b = 1002
    private let c = 1003

    // 3个不同可见修饰符修饰的函数
    public func test1() {
        println("test1")
    }

    protected func test2() {
        println("test2")
    }

    private func test3() {
        println("test3")
    }

    // 类内部测试函数
    func animalTest() {
        println("a : ${a}")
        println("b : ${b}") 
        println("c : ${c}")
        test1()
        test2()
        test3()
    }
}

// 子类：狗Dog类
class Dog <: Animal { 
    
    // 子类内部测试函数
    func dogTest() {
        println("a : ${a}")
        println("b : ${b}") 
        // println("c : ${c}") // 无法访问c变量，会报错
        test1()
        test2()
        // test3() // 无法调用test3()，会报错
    }
}

main() {
    let animal = Animal()
    // 类外部访问测试
    println("a : ${animal.a}")
    // println("b : ${animal.b}") // 无法访问b变量，会报错
    // println("c : ${animal.c}") // 无法访问c变量，会报错
    animal.test1()
    // animal.test2() // 无法调用test2()，会报错
    // animal.test3() // 无法调用test3()，会报错
    
    // 类内部访问测试
    animal.animalTest()

    // 子类内部访问测试
    let dog = Dog()
    dog.dogTest()
}

