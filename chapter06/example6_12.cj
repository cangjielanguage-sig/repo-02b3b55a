// 动物Animal类
open class Animal { 
    public open func move() {
        println("动物移动!")
    }
}

// 哺乳动物Mammal类
open class Mammal <: Animal {
    public override open func move() {
        println("哺乳动物移动!")
    }
}

// 狗Dog类
class Dog <: Mammal { 
    public override func move() {
        println("狗移动!")
    }
}

main() {
    let animal = Animal() // Animal实例
    animal.move() // 调用Animal定义的move函数
    let mammal = Mammal() // Mammal实例
    mammal.move() // 调用Mammal重写的move函数
    let dog = Dog() // Dog实例
    dog.move() // 调用Dog重写的move函数

}
